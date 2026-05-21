//
//  AppContainer.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

@MainActor
final class AppContainer {
    private let httpClient: HTTPClient
    private let completionStore: CompletionStore
    private let taskRepository: TaskRepository
    
    private let fetchTasksUseCase: FetchTaskUseCase
    private let toggleCompletionUseCase: ToggleTaskCompletionUseCase

    init() {
        httpClient = DefaultHTTPClient()
        completionStore = UserDefaultCompletionStore()
        taskRepository = DefaultTaskRepository(
            httpClient: httpClient,
            completionStore: completionStore
        )
        fetchTasksUseCase = DefaultFetchTaskUseCase(repository: taskRepository)
        toggleCompletionUseCase = DefaultToggleTaskCompletionUseCase(repository: taskRepository)
    }
    
    func makeTaskListView() -> TaskListView {
            let viewModel = TaskListViewModel(
                fetchTasksUseCase: fetchTasksUseCase,
                toggleCompletionUseCase: toggleCompletionUseCase
            )
            return TaskListView(
                viewModel: viewModel,
                makeDetailView: { task in
                    self.makeTaskDetailView(for: task, listViewModel: viewModel)
                }
            )
        }
    
    private func makeTaskDetailView(
        for task: TaskItem,
        listViewModel: TaskListViewModel
    ) -> TaskDetailView {
        let viewModel = TaskDetailViewModel(
            task: task,
            onToggle: { listViewModel.toggle($0) }
        )
        return TaskDetailView(viewModel: viewModel)
    }
}
