//
//  TaskItem.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

struct TaskItem: Identifiable, Equatable, Hashable {
    let id: Int
    let title: String
    let isCompleted: Bool

    func togglingCompletion() -> TaskItem {
        TaskItem(
            id: id,
            title: title,
            isCompleted: !isCompleted
        )
    }
}
