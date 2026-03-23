//
//  Task.swift
//  todoListpro
//
//  Created by hun9elnino on 23/3/26.
//
import SwiftUI
import Combine

// MARK: - Priority
enum Priority: String, CaseIterable, Codable {
    case high   = "Cao"
    case medium = "Trung bình"
    case low    = "Thấp"

    var icon: String {
        switch self {
        case .high:   return "🔴"
        case .medium: return "🟡"
        case .low:    return "🟢"
        }
    }

    var color: Color {
        switch self {
        case .high:   return .red
        case .medium: return .orange
        case .low:    return .green
        }
    }
}

// MARK: - Task
struct Task: Identifiable, Codable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    var priority: Priority
    let createdAt: Date

    init(title: String,
         priority: Priority = .medium) {
        self.id          = UUID()
        self.title       = title
        self.isCompleted = false
        self.priority    = priority
        self.createdAt   = Date()
    }
}
