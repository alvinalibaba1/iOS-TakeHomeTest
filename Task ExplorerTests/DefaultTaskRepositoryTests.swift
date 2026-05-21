//
//  DefaultTaskRepositoryTests.swift
//  Task ExplorerTests
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Testing
@testable import Task_Explorer

struct DefaultTaskRepositoryTests {

    private func makeSUT(
        httpResult: Result<[TaskDTO], Error> = .success([]),
        store: MockCompletionStore = MockCompletionStore()
    ) -> (sut: DefaultTaskRepository, store: MockCompletionStore) {
        let client = MockHTTPClient()
        client.result = httpResult
        let sut = DefaultTaskRepository(httpClient: client, completionStore: store)
        return (sut, store)
    }

    @Test
    func fetchTask_withNoLocalOverride_returnsAPIValues() async throws {
        let dtos = [TaskDTO(id: 1, title: "Task A", completed: false)]
        let (sut, _) = makeSUT(httpResult: .success(dtos))

        let tasks = try await sut.fetchTask()

        #expect(tasks == [TaskItem(id: 1, title: "Task A", isCompleted: false)])
    }

    @Test
    func fetchTask_withLocalOverride_overrideWinsOverAPIValue() async throws {
        let dtos = [TaskDTO(id: 1, title: "Task A", completed: false)]
        let store = MockCompletionStore()
        store.setCompletion(true, for: 1)
        let (sut, _) = makeSUT(httpResult: .success(dtos), store: store)

        let tasks = try await sut.fetchTask()

        #expect(tasks.first?.isCompleted == true)
    }

    @Test
    func fetchTask_whenClientThrows_propagatesError() async {
        let (sut, _) = makeSUT(httpResult: .failure(NetworkError.noConnection))

        await #expect(throws: NetworkError.noConnection) {
            _ = try await sut.fetchTask()
        }
    }

    @Test
    func setCompletion_writesToStore() {
        let (sut, store) = makeSUT()

        sut.setCompletion(true, for: 42)

        #expect(store.completionOverride(for: 42) == true)
    }
}
