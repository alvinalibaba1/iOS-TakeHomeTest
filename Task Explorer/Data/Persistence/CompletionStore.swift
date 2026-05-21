//
//  CompletionStore.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

protocol CompletionStore {
    func completionOverride(for taskID: Int) -> Bool?
    func setCompletion(_ isCompleted: Bool, for taskID: Int)
}

final class UserDefaultCompletionStore: CompletionStore {
    
    private let defaults: UserDefaults
    private let storageKey = "task_completion_overrides"
    
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }
    
    func completionOverride(for taskID: Int) -> Bool? {
        overrides()[String(taskID)]
    }
    
    func setCompletion(_ isCompleted: Bool, for taskID: Int) {
        var current = overrides()
        current[String(taskID)] = isCompleted
        defaults.set(current, forKey: storageKey)
    }
    
    private func overrides() -> [String: Bool] {
        defaults.dictionary(forKey: storageKey) as? [String: Bool] ??  [:]
    }
    
}
