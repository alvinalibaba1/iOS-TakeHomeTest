# Task Explorer

An iOS app that fetches a to-do list from a public API, shows task details, and lets you
mark tasks as complete. Built with **SwiftUI** and **Clean Architecture**.

---

## Features

- Fetch and display a list of tasks
- See each task's title and completion status
- Tap a task to open its detail screen
- Mark a task complete / incomplete — saved on the device and kept after an app restart
- Loading and error states, with pull-to-refresh and a retry button

---

## Setup

**You need:** Xcode 16+ and an iOS 17+ Simulator.

| Step | Action |
|------|--------|
| 1 | Open `Task Explorer.xcodeproj` |
| 2 | Press `Cmd + R` to run the app |
| 3 | Press `Cmd + U` to run the tests |

No third-party libraries are used — only Apple frameworks.

---

## Architecture

The app uses **Clean Architecture**: three layers, where each layer only depends on the
one below it. Layers communicate through **protocols**, so any part can be replaced or
tested on its own.

```
┌───────────────────────────────────────────────┐
│  Presentation   SwiftUI Views + ViewModels      │
├───────────────────────────────────────────────┤
│  Domain         Entities + Use Cases            │   ← pure Swift, no frameworks
├───────────────────────────────────────────────┤
│  Data           API client + local storage      │
└───────────────────────────────────────────────┘
```

**How a request flows through the app:**

```
View  →  ViewModel  →  Use Case  →  Repository  →  API + Local Store
```

**What each layer does:**

| Layer | Responsibility | Key files |
|-------|----------------|-----------|
| Presentation | Show the UI, handle user taps | `TaskListView`, `TaskListViewModel`, `TaskDetailView` |
| Domain | App entities and business rules | `TaskItem`, `FetchTaskUseCase`, `ToggleTaskCompletionUseCase` |
| Data | Networking and local storage | `DefaultHTTPClient`, `DefaultTaskRepository`, `UserDefaultCompletionStore` |

### The completion rule (important)

Task data comes from the API, but the **completed** flag can be changed by the user.
The repository **merges** the two:

- If you have toggled a task → **your choice wins**
- If you haven't → the API's value is used

This is why your changes survive an app restart, even though the API always returns the
same data.

### Project structure

```
Task Explorer/
├── Application/      App entry point
├── DI/              AppContainer — wires everything together
├── Domain/
│   ├── Entities/     TaskItem
│   ├── Repositories/ TaskRepository (protocol)
│   └── UseCases/     FetchTaskUseCase, ToggleTaskCompletionUseCase
├── Data/
│   ├── DTO/          TaskDTO (matches the API JSON)
│   ├── Network/      EndPoint, HTTPClient, NetworkError
│   ├── Persistence/  CompletionStore (UserDefaults)
│   └── Repositories/ DefaultTaskRepository
└── Presentation/
    ├── Common/       ErrorStateView
    ├── TaskList/     TaskListView, TaskListViewModel, TaskRowView
    └── TaskDetail/   TaskDetailView, TaskDetailViewModel

Task ExplorerTests/
├── Mocks & stubs    MockHTTPClient, MockCompletionStore, StubURLProtocol, ...
└── Tests            TaskListViewModelTests, DefaultTaskRepositoryTests,
                     DefaultHTTPClientTests
```

---

## Trade-offs and Assumptions

### Assumptions

- The API data is **public and non-sensitive** — no login or encryption needed
  (HTTPS already covers data in transit).
- `userId` from the API is **ignored** — the app does not use it.
- The list is small (~200 items), so there is **no pagination or search**.

### Trade-offs

| Decision | Why | Cost |
|----------|-----|------|
| `UserDefaults` for storage | Only stores small completion flags — simple and enough | Not suited for large or relational data |
| `URLSession`, no libraries | Keeps the project dependency-free | A little more boilerplate |
| Clean Architecture | Every layer is testable and swappable | More files than a tiny app strictly needs |
| List ViewModel owns the data | One source of truth; the detail screen reports changes back to it | Slightly more wiring |

---

## Testing

**12 unit tests**, all using mocked data — no real network calls.

| Test suite | What it checks |
|------------|----------------|
| `TaskListViewModelTests` | ViewModel states: loading, loaded, empty, error, and toggle |
| `DefaultTaskRepositoryTests` | The completion-merge business logic |
| `DefaultHTTPClientTests` | Networking: JSON decoding, HTTP errors, and bad data |

Run them with `Cmd + U`.

---

## AI Usage Report

### What AI tools were used?

**Claude Code** — Anthropic's CLI coding assistant — used interactively throughout
development.

### What tasks were assisted by AI?

- Designing the Clean Architecture layering and folder structure
- Recommending the networking approach (`URLSession`) and storage approach (`UserDefaults`)
- Writing the code for each layer, with an explanation of every part
- Designing the unit tests and the mock objects
- Diagnosing build and configuration errors
- Writing this README

### What decisions were made manually?

- **All code was typed by hand** by the developer after reviewing each AI suggestion
- Dropping `userId` from the model
- Creating and configuring the Xcode project and the test target
- Choosing to keep the networking-layer test

### Any limitations or corrections applied?

- AI first used the wrong module name (`TaskExplorer` instead of `Task_Explorer`) — fixed
- AI missed that modern Xcode's synced folders decide test-target membership — test
  files were moved into the correct folder
- A logic bug (the toggle did not actually flip the value) and several name mismatches
  were found during review and fixed
- One test failed because parallel test runs shared state — fixed by marking that
  suite as serialized
- All AI-generated code was reviewed against the requirements before being committed
