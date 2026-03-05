//
//  ToDoListView.swift
//  To do
//
//  Created by João Felipe Schwaab on 05/03/26.
//


import SwiftUI

// MARK: - Main View
struct ToDoListView: View {
    @State private var viewModel: ToDoListViewModel
    @State private var showingAddSheet = false
    
    // Injetamos o ViewModel na View
    init(viewModel: ToDoListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.items) { item in
                    ToDoRowView(item: item, viewModel: viewModel)
                }
                .onDelete(perform: viewModel.delete)
            }
            .navigationTitle("Minhas Tarefas")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showingAddSheet.toggle() }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                CreateToDoView(viewModel: viewModel)
            }
            // Exibição simples de erros
            .alert("Erro", isPresented: Binding<Bool>(
                get: { viewModel.errorMessage != nil },
                set: { if !$0 { viewModel.errorMessage = nil } }
            )) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
}

// MARK: - Row View
struct ToDoRowView: View {
    let item: ToDoItem
    let viewModel: ToDoListViewModel
    @State private var showingEditSheet = false
    
    var body: some View {
        HStack {
            Button(action: { viewModel.toggleCompletion(for: item) }) {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(item.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading) {
                Text(item.title)
                    .font(.headline)
                    .strikethrough(item.isCompleted)
                    .foregroundColor(item.isCompleted ? .secondary : .primary)
                
                if !item.taskDescription.isEmpty {
                    Text(item.taskDescription)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            .padding(.leading, 8)
            
            Spacer()
        }
        .contentShape(Rectangle()) // Torna a linha inteira clicável para edição
        .onTapGesture {
            showingEditSheet.toggle()
        }
        .sheet(isPresented: $showingEditSheet) {
            EditToDoView(item: item, viewModel: viewModel)
        }
    }
}

// MARK: - Create View
struct CreateToDoView: View {
    @Environment(\.dismiss) private var dismiss
    let viewModel: ToDoListViewModel
    
    @State private var title: String = ""
    @State private var description: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Título", text: $title)
                TextField("Descrição", text: $description)
            }
            .navigationTitle("Nova Tarefa")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") {
                        viewModel.addToDo(title: title, description: description)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

// MARK: - Edit View
struct EditToDoView: View {
    @Environment(\.dismiss) private var dismiss
    let item: ToDoItem
    let viewModel: ToDoListViewModel
    
    @State private var title: String
    @State private var description: String
    
    init(item: ToDoItem, viewModel: ToDoListViewModel) {
        self.item = item
        self.viewModel = viewModel
        _title = State(initialValue: item.title)
        _description = State(initialValue: item.taskDescription)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Título", text: $title)
                TextField("Descrição", text: $description)
            }
            .navigationTitle("Editar Tarefa")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Atualizar") {
                        viewModel.updateToDo(item: item, newTitle: title, newDescription: description)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}