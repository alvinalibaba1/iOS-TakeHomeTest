//
//  Task_ExplorerApp.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import SwiftUI

@main
struct TaskExplorerApp: App {
    
    @State private var container = AppContainer()
    
    var body: some Scene {
        WindowGroup {
            container.makeTaskListView()
        }
    }
}
