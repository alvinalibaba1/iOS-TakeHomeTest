//
//  TaskRepository.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

protocol TaskRepository {
    func fetchTask() async throws -> [TaskItem]
    func setCompletion(_ isCompleted: Bool, for taskID: Int)
}


