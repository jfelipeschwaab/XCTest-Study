//
//  ToDoItem.swift
//  To do
//
//  Created by João Felipe Schwaab on 05/03/26.
//


import Foundation
import SwiftData

// MARK: - Model
@Model
final class ToDoItem {
    var id: UUID
    var title: String
    var taskDescription: String
    var isCompleted: Bool
    var createdAt: Date
    
    init(id: UUID = UUID(), title: String, taskDescription: String = "", isCompleted: Bool = false, createdAt: Date = Date()) {
        self.id = id
        self.title = title
        self.taskDescription = taskDescription
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
}

// MARK: - Protocol (Dependency Inversion)
protocol ToDoRepositoryProtocol {
    func fetchAll() throws -> [ToDoItem]
    func add(_ item: ToDoItem) throws
    func update(_ item: ToDoItem) throws
    func delete(_ item: ToDoItem) throws
}