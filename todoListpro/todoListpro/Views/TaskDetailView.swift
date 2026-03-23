//
//  TaskDetailView.swift
//  todoListpro
//
//  Created by hun9elnino on 23/3/26.
//

import SwiftUI
import Combine

// MARK: - TaskDetailView
struct TaskDetailView: View {
    let task: Task
    @ObservedObject var viewModel: TaskViewModel
    @Environment(\.dismiss) var dismiss

    @State private var isEditing      = false
    @State private var editedTitle    = ""
    @State private var editedPriority = Priority.medium

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // Status Icon
                VStack(spacing: 12) {
                    Image(systemName: task.isCompleted ?
                          "checkmark.circle.fill" : "circle")
                        .font(.system(size: 80))
                        .foregroundColor(
                            task.isCompleted ? .green : .gray)

                    Text(task.isCompleted ?
                         "Đã hoàn thành! 🎉" :
                         "Chưa hoàn thành")
                        .font(.headline)
                        .foregroundColor(
                            task.isCompleted ?
                            .green : .secondary)
                }
                .padding(.top, 20)

                // Info Card
                VStack(alignment: .leading, spacing: 16) {

                    infoRow(icon: "text.alignleft",
                            title: "Tên task",
                            value: task.title)
                    Divider()

                    infoRow(icon: "flag.fill",
                            title: "Mức độ ưu tiên",
                            value: "\(task.priority.icon) \(task.priority.rawValue)")
                    Divider()

                    infoRow(icon: "calendar",
                            title: "Ngày tạo",
                            value: task.createdAt.formatted(
                                date: .long,
                                time: .shortened))
                }
                .padding()
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)

                // Action Buttons
                VStack(spacing: 12) {

                    Button {
                        viewModel.toggleTask(task)
                    } label: {
                        HStack {
                            Image(systemName: task.isCompleted ?
                                  "arrow.uturn.left" : "checkmark")
                            Text(task.isCompleted ?
                                 "Đánh dấu chưa xong" :
                                 "Đánh dấu hoàn thành")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(task.isCompleted ?
                                    Color.orange : Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }

                    Button {
                        viewModel.deleteTask(task)
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "trash")
                            Text("Xóa task")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .foregroundColor(.red)
                        .cornerRadius(12)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Chi tiết")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarItems(trailing:
            Button("Sửa") {
                editedTitle    = task.title
                editedPriority = task.priority
                isEditing      = true
            }
        )
        .sheet(isPresented: $isEditing) {
            editSheet
        }
    }

    // MARK: - Subviews
    private func infoRow(
        icon: String,
        title: String,
        value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.body)
            }
            Spacer()
        }
    }

    private var editSheet: some View {
        NavigationView {
            VStack(spacing: 24) {

                VStack(alignment: .leading, spacing: 8) {
                    Text("Tên Task")
                        .font(.headline)
                    TextField("Nhập task...",
                              text: $editedTitle)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Mức độ ưu tiên")
                        .font(.headline)
                    Picker("Priority",
                           selection: $editedPriority) {
                        ForEach(Priority.allCases,
                                id: \.self) { p in
                            Text("\(p.icon) \(p.rawValue)")
                                .tag(p)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("✏️ Chỉnh sửa")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading:
                    Button("Hủy") {
                        isEditing = false
                    }
                    .foregroundColor(.red),
                trailing:
                    Button("Lưu") {
                        viewModel.updateTask(
                            task,
                            newTitle: editedTitle,
                            newPriority: editedPriority)
                        isEditing = false
                    }
                    .bold()
                    .disabled(editedTitle
                        .trimmingCharacters(
                            in: .whitespaces).isEmpty)
            )
        }
    }
}
