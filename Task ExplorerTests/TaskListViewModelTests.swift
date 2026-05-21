//
//  TaskListViewModelTests.swift.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//


import Testing
@testable import Task_Explorer

@MainActor
struct TaskListViewModelTests {

    private func makeSUT(
        fetchResult: Result<[TaskItem], Error> = .success([])
    ) -> (sut: TaskListViewModel, toggle: MockToggleTaskCompletionUseCase) {
        let fetch = MockFetchTasksUseCase()
        fetch.result = fetchResult
        let toggle = MockToggleTaskCompletionUseCase()
        let sut = TaskListViewModel(
            fetchTasksUseCase: fetch,
            toggleCompletionUseCase: toggle
        )
        return (sut, toggle)
    }

    @Test
    func initialStateIsLoading() {
        let (sut, _) = makeSUT()
        #expect(sut.state == .loading)
    }

    @Test
    func loadTasks_onSuccess_setsLoadedState() async {
        let tasks = [TaskItem(id: 1, title: "Task A", isCompleted: false)]
        let (sut, _) = makeSUT(fetchResult: .success(tasks))

        await sut.loadTasks()

        #expect(sut.state == .loaded(tasks))
    }

    @Test
    func loadTasks_onEmptyResult_setsEmptyState() async {
        let (sut, _) = makeSUT(fetchResult: .success([]))

        await sut.loadTasks()

        #expect(sut.state == .empty)
    }

    @Test
    func loadTasks_onFailure_setsFailedState() async {
        let (sut, _) = makeSUT(fetchResult: .failure(NetworkError.noConnection))

        await sut.loadTasks()

        #expect(sut.state == .failed(NetworkError.noConnection.errorDescription!))
    }

    @Test
    func toggle_inLoadedState_updatesTaskAndCallsUseCase() async {
        let task = TaskItem(id: 1, title: "Task A", isCompleted: false)
        let (sut, toggle) = makeSUT(fetchResult: .success([task]))
        await sut.loadTasks()

        sut.toggle(task)

        #expect(toggle.receivedTasks == [task])
        #expect(sut.state == .loaded([task.togglingCompletion()]))
    }
}
