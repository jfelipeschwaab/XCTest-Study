//
//  ToDoListViewModel.swift
//  To do
//
//  Created by João Felipe Schwaab on 05/03/26.
//


import Foundation
import Observation

// MARK: - ViewModel
@Observable
final class ToDoListViewModel {
    var items: [ToDoItem] = []
    var errorMessage: String?
    
    // O ViewModel depende de uma abstração, não de uma implementação concreta
    private let repository: ToDoRepositoryProtocol
    
    init(repository: ToDoRepositoryProtocol) {
        self.repository = repository
        loadItems()
    }
    
    func loadItems() {
        do {
            items = try repository.fetchAll()
        } catch {
            errorMessage = "Erro ao carregar tarefas: \(error.localizedDescription)"
        }
    }
    
    func addToDo(title: String, description: String) {
        let newItem = ToDoItem(title: title, taskDescription: description)
        do {
            try repository.add(newItem)
            loadItems() // Atualiza a UI após inserir
        } catch {
            errorMessage = "Erro ao adicionar tarefa."
        }
    }
    
    func toggleCompletion(for item: ToDoItem) {
        item.isCompleted.toggle()
        do {
            try repository.update(item)
            loadItems() // Opcional aqui, dependendo de como você quer refletir a ordem
        } catch {
            item.isCompleted.toggle() // Rollback em caso de erro
            errorMessage = "Erro ao atualizar tarefa."
        }
    }
    
    func updateToDo(item: ToDoItem, newTitle: String, newDescription: String) {
        item.title = newTitle
        item.taskDescription = newDescription
        do {
            try repository.update(item)
            loadItems()
        } catch {
            errorMessage = "Erro ao editar tarefa."
        }
    }
    
    func delete(at offsets: IndexSet) {
        offsets.forEach { index in
            let item = items[index]
            do {
                try repository.delete(item)
            } catch {
                errorMessage = "Erro ao deletar tarefa."
            }
        }
        loadItems() // Atualiza a UI após deletar
    }
}