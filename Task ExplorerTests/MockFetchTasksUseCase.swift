//
//  MockFetchTasksUseCase.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation
@testable import Task_Explorer

final class MockFetchTasksUseCase: FetchTaskUseCase {
    var result: Result<[TaskItem], Error> = .success([])
    private(set) var executeCallCount = 0

    func execute() async throws -> [TaskItem] {
        executeCallCount += 1
        return try result.get()
    }
}

