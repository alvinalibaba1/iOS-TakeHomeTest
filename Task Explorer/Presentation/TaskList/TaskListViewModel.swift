//
//  TaskListViewModel.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation
import Observation

enum TaskListState: Equatable {
    case loading
    case loaded([TaskItem])
    case empty
    case failed(String)
}

@MainActor
@Observable

final class TaskListViewModel {
    private(set) var state: TaskListState = .loading
    
    private let fetchTasksUseCase: FetchTaskUseCase
    private let toggleCompletionUseCase: ToggleTaskCompletionUseCase
    
    init(fetchTasksUseCase: FetchTaskUseCase, toggleCompletionUseCase: ToggleTaskCompletionUseCase) {
        self.fetchTasksUseCase = fetchTasksUseCase
        self.toggleCompletionUseCase = toggleCompletionUseCase
    }
    
    func loadTasks() async {
        state = .loading
        
        do {
            let tasks = try await fetchTasksUseCase.execute()
            state = tasks.isEmpty ? .empty : .loaded(tasks)
        } catch {
            let message = (error as? LocalizedError)?.errorDescription ?? "Something went wrong. Please try again."
            state = .failed(message)
        }
    }
    
    @discardableResult
    func toggle(_ task: TaskItem) -> TaskItem {
        let updated = toggleCompletionUseCase.execute(task)
        if case .loaded(var tasks) = state,
           let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = updated
            state = .loaded(tasks)
        }
        return updated
    }
}
