//
//  To_doApp.swift
//  To do
//
//  Created by João Felipe Schwaab on 27/02/26.
//

import SwiftUI
import SwiftData

@main
struct To_doApp: App {
    let container: ModelContainer
    let viewModel: ToDoListViewModel
    
    init() {
            do {
                // 1. Inicializa o ModelContainer do SwiftData
                container = try ModelContainer(for: ToDoItem.self)
                
                // 2. Extrai o contexto (MainContext)
                let context = ModelContext(container)
                
                // 3. Inicializa o Repositório com o Contexto
                let repository = SwiftDataToDoRepository(context: context)
                
                // 4. Injeta o Repositório no ViewModel
                viewModel = ToDoListViewModel(repository: repository)
                
            } catch {
                fatalError("Falha ao inicializar o SwiftData: \(error.localizedDescription)")
            }
        }
    
    var body: some Scene {
        WindowGroup {
            ToDoListView(viewModel: viewModel)
        }
    }
}
