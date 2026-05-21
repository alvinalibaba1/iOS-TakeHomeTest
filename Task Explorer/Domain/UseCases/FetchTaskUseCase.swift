//
//  FetchTaskUseCase.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

protocol FetchTaskUseCase {
    func execute() async throws -> [TaskItem]
}

struct DefaultFetchTaskUseCase: FetchTaskUseCase {
    private let repository: TaskRepository
    
    init(repository: TaskRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [TaskItem] {
        try await repository.fetchTask()
    }
}
