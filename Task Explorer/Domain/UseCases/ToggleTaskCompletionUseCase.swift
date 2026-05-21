//
//  ToggleTaskCompletionUseCase.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

protocol ToggleTaskCompletionUseCase {
    func execute(_ task: TaskItem) -> TaskItem
}

struct DefaultToggleTaskCompletionUseCase: ToggleTaskCompletionUseCase {
    private let repository: TaskRepository
    
    init(repository: TaskRepository) {
        self.repository = repository
    }
    
    func execute(_ task: TaskItem) -> TaskItem {
        let toggled = task.togglingCompletion()
        repository.setCompletion(toggled.isCompleted, for: toggled.id)
        return toggled
    }
}
