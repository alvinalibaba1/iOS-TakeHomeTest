//
//  MockToggleTaskCompletionUseCase.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation
@testable import Task_Explorer

final class MockToggleTaskCompletionUseCase: ToggleTaskCompletionUseCase {
    private(set) var receivedTasks: [TaskItem] = []

    func execute(_ task: TaskItem) -> TaskItem {
        receivedTasks.append(task)
        return task.togglingCompletion()
    }
}
