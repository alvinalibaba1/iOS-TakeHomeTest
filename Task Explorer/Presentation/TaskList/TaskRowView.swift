//
//  File.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import SwiftUI

struct TaskRowView: View {
    let task: TaskItem
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title3)
                .foregroundStyle(task.isCompleted ? .green : .secondary)
                .contentTransition(.symbolEffect(.replace))
            
            Text(task.title)
                .font(.body)
                .strikethrough(task.isCompleted, color: .secondary)
                .foregroundStyle(task.isCompleted ? .secondary : .primary)
                .lineLimit(2)
        }
        .padding(.vertical)
    }
}
