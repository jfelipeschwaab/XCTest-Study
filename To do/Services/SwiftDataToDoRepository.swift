//
//  SwiftDataToDoRepository.swift
//  To do
//
//  Created by João Felipe Schwaab on 05/03/26.
//


import Foundation
import SwiftData

// MARK: - Repository
final class SwiftDataToDoRepository: ToDoRepositoryProtocol {
    private let context: ModelContext
    
    // Injeção de dependência do contexto do SwiftData
    init(context: ModelContext) {
        self.context = context
    }
    
    func fetchAll() throws -> [ToDoItem] {
        // Busca as tarefas ordenadas pela data de criação
        let descriptor = FetchDescriptor<ToDoItem>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
        return try context.fetch(descriptor)
    }
    
    func add(_ item: ToDoItem) throws {
        context.insert(item)
        try context.save()
    }
    
    func update(_ item: ToDoItem) throws {
        // No SwiftData, as alterações em objetos @Model são rastreadas automaticamente.
        // Chamar o save garante que a persistência ocorra imediatamente.
        try context.save()
    }
    
    func delete(_ item: ToDoItem) throws {
        context.delete(item)
        try context.save()
    }
}