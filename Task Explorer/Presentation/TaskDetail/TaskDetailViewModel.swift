//
//  TaskListDetailViewModel.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class TaskDetailViewModel {
    private (set) var task: TaskItem
    
    private let onToggle: (TaskItem) -> TaskItem
    
    init(task: TaskItem, onToggle: @escaping (TaskItem) -> TaskItem) {
        self.task = task
        self.onToggle = onToggle
    }
    
    func toggleCompletion() {
        task = onToggle(task)
    }
}
