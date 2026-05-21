//
//  TaskListDetailView.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import SwiftUI

struct TaskDetailView: View {
    
    @State private var viewModel: TaskDetailViewModel
    
    init(viewModel: TaskDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        VStack(spacing: 24) {
            statusBadge
            
            Text(viewModel.task.title)
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
            
            toggleButton
            
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .navigationTitle("Task #\(viewModel.task.id)")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var statusBadge: some View {
        VStack(spacing: 8) {
            Image(systemName: viewModel.task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 64))
                .foregroundStyle(viewModel.task.isCompleted ? .green : .secondary)
                .contentTransition(.symbolEffect(.replace))
            
            Text(viewModel.task.isCompleted ? "Completed" : "Not Completed")
                .font(.headline)
                .foregroundStyle(viewModel.task.isCompleted ? .green : .secondary)
        }
        .padding(.top, 32)
    }
    
    private var toggleButton: some View {
        Button {
            withAnimation(.snappy) {
                viewModel.toggleCompletion()
            }
        } label: {
            Label(
                viewModel.task.isCompleted ? "Mark as Incomplete" : "Mark as Complete",
                systemImage: viewModel.task.isCompleted ? "arrow.uturn.backward" : "checkmark"
            )
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
    }
}
