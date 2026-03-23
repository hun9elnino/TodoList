//
//  TaskViewModel.swift
//  todoListpro
//
//  Created by hun9elnino on 23/3/26.
//
import SwiftUI
import Combine
import Foundation


// MARK: - Filter
enum Filter: String, CaseIterable {
    case all       = "Tất cả"
    case active    = "Đang làm"
    case completed = "Hoàn thành"
}

// MARK: - TaskViewModel
final class TaskViewModel: ObservableObject {

    @Published var tasks: [Task] = [] {
        didSet { saveTasks() }
    }
    @Published var selectedFilter: Filter = .all

    init() { loadTasks() }

    // MARK: - Computed Properties
    var filteredTasks: [Task] {
        switch selectedFilter {
        case .all:       return tasks
        case .active:    return tasks.filter { !$0.isCompleted }
        case .completed: return tasks.filter { $0.isCompleted }
        }
    }

    var totalCount: Int     { tasks.count }
    var completedCount: Int { tasks.filter { $0.isCompleted }.count }
    var activeCount: Int    { tasks.filter { !$0.isCompleted }.count }

    // MARK: - Functions
    func addTask(_ title: String,
                 priority: Priority = .medium) {
        guard !title.trimmingCharacters(
            in: .whitespaces).isEmpty else { return }
        tasks.append(Task(title: title,
                         priority: priority))
    }

    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
    }

    func toggleTask(_ task: Task) {
        guard let index = tasks.firstIndex(
            where: { $0.id == task.id }
        ) else { return }
        tasks[index].isCompleted.toggle()
    }

    func updateTask(_ task: Task,
                    newTitle: String,
                    newPriority: Priority) {
        guard let index = tasks.firstIndex(
            where: { $0.id == task.id }
        ) else { return }
        tasks[index].title    = newTitle
        tasks[index].priority = newPriority
    }

    // MARK: - UserDefaults
    private func saveTasks() {
        guard let encoded = try? JSONEncoder()
            .encode(tasks) else { return }
        UserDefaults.standard.set(
            encoded, forKey: "tasks")
    }

    private func loadTasks() {
        guard
            let data = UserDefaults.standard
                .data(forKey: "tasks"),
            let decoded = try? JSONDecoder()
                .decode([Task].self, from: data)
        else { return }
        tasks = decoded
    }
}
