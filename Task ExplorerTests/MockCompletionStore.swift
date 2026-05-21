//
//  MockCompletionStore.swift
//  Task ExplorerTests
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation
@testable import Task_Explorer

final class MockCompletionStore: CompletionStore {
    private(set) var storage: [Int: Bool] = [:]

    func completionOverride(for taskID: Int) -> Bool? {
        storage[taskID]
    }

    func setCompletion(_ isCompleted: Bool, for taskID: Int) {
        storage[taskID] = isCompleted
    }
}
