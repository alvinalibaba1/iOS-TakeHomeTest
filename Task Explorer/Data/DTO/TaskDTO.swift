//
//  TaskDTO.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

struct TaskDTO: Decodable {
    let id: Int
    let title: String
    let completed: Bool
}

extension TaskDTO {
    func toDomain() -> TaskItem {
        TaskItem(
            id: id,
            title: title,
            isCompleted: completed)
    }
}
