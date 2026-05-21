//
//  ContentView.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import SwiftUI

struct TaskListView: View {
    
    @State private var viewModel: TaskListViewModel
    private let makeDetailView: (TaskItem) -> TaskDetailView
    
    init(viewModel: TaskListViewModel, makeDetailView: @escaping (TaskItem) -> TaskDetailView) {
        _viewModel = State(initialValue: viewModel)
        self.makeDetailView = makeDetailView
    }
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Tasks")
                .navigationDestination(for: TaskItem.self) { task in
                    makeDetailView(task)
                }
        }
        .task {
            await viewModel.loadTasks()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading tasks...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .loaded(let tasks):
            List(tasks) { task in
                NavigationLink(value: task) {
                    TaskRowView(task: task)
                }
            }
            .listStyle(.plain)
            .refreshable {
                await viewModel.loadTasks()
            }
            .animation(.default, value: tasks)
            
        case .empty:
            ContentUnavailableView(
                "No Tasks",
                systemImage: "checklist",
                description: Text("There are no tasks to show right now.")
                )
            
        case .failed(let message):
            ErrorStateView(message: message) {
                Task { await viewModel.loadTasks() }
            }
        }
    }
}
