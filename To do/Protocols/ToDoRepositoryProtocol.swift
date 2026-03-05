//
//  ToDoRepositoryProtocol.swift
//  To do
//
//  Created by João Felipe Schwaab on 05/03/26.
//


// MARK: - Protocol (Dependency Inversion)
protocol ToDoRepositoryProtocol {
    func fetchAll() throws -> [ToDoItem]
    func add(_ item: ToDoItem) throws
    func update(_ item: ToDoItem) throws
    func delete(_ item: ToDoItem) throws
}