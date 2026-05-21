//
//  TaskRepositoryImpl.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

final class DefaultTaskRepository: TaskRepository {
    private let httpClient: HTTPClient
    private let completionStore: CompletionStore
    
    init(httpClient: HTTPClient, completionStore: CompletionStore) {
        self.httpClient = httpClient
        self.completionStore = completionStore
    }
    
    func fetchTask() async throws -> [TaskItem] {
        let dtos: [TaskDTO] = try await httpClient.request(.tasks)
        return dtos.map(applyingLocalCompletion)
    }
    
    func setCompletion(_ isCompleted: Bool, for taskID: Int) {
        completionStore.setCompletion(isCompleted, for: taskID)
    }
    
    private func applyingLocalCompletion(_ dto: TaskDTO) -> TaskItem {
        let task = dto.toDomain()
        guard let override = completionStore.completionOverride(for: task.id) else {
            return task
        }
        
        return TaskItem(id: task.id, title: task.title, isCompleted: override)
    }
}
