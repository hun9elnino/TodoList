//
//  TaskListView.swift
//  todoListpro
//
//  Created by hun9elnino on 23/3/26.
//

import SwiftUI
import Combine

// MARK: - TaskListView
struct TaskListView: View {
    @StateObject private var viewModel = TaskViewModel()
    @State private var showAddTask = false

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {

                // Stats
                HStack(spacing: 12) {
                    statCard("Tổng",
                             viewModel.totalCount, .blue)
                    statCard("Xong",
                             viewModel.completedCount, .green)
                    statCard("Còn lại",
                             viewModel.activeCount, .orange)
                }
                .padding()

                // Filter Bar
                ScrollView(.horizontal,
                           showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(Filter.allCases,
                                id: \.self) { filter in
                            Button {
                                withAnimation {
                                    viewModel.selectedFilter = filter
                                }
                            } label: {
                                Text(filter.rawValue)
                                    .font(.subheadline)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(
                                        viewModel.selectedFilter == filter ?
                                        Color.blue :
                                        Color.gray.opacity(0.1))
                                    .foregroundColor(
                                        viewModel.selectedFilter == filter ?
                                        .white : .secondary)
                                    .cornerRadius(20)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 8)

                // Task List
                if viewModel.filteredTasks.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "checklist")
                            .font(.system(size: 50))
                            .foregroundColor(.gray.opacity(0.5))
                        Text("Không có task nào!")
                            .foregroundColor(.secondary)
                        Text("Bấm + để thêm task mới")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(viewModel.filteredTasks) { task in
                            NavigationLink(destination:
                                TaskDetailView(
                                    task: task,
                                    viewModel: viewModel)) {
                                HStack {
                                    Image(systemName:
                                        task.isCompleted ?
                                        "checkmark.circle.fill" :
                                        "circle")
                                        .foregroundColor(
                                            task.isCompleted ?
                                            .green : .gray)
                                        .onTapGesture {
                                            viewModel.toggleTask(task)
                                        }

                                    VStack(alignment: .leading,
                                           spacing: 4) {
                                        Text(task.title)
                                            .strikethrough(
                                                task.isCompleted)
                                            .foregroundColor(
                                                task.isCompleted ?
                                                .secondary : .primary)

                                        Text(task.createdAt.formatted(
                                            date: .abbreviated,
                                            time: .omitted))
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }

                                    Spacer()

                                    Text(task.priority.icon)
                                }
                            }
                        }
                        .onDelete { offsets in
                            viewModel.deleteTask(at: offsets)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("📝 To-Do List")
            .navigationBarItems(
                trailing:
                    Button {
                        showAddTask = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
            )
            .sheet(isPresented: $showAddTask) {
                AddTaskView(
                    viewModel: viewModel,
                    isPresented: $showAddTask)
            }
        }
    }

    // MARK: - Helpers
    private func statCard(
        _ title: String,
        _ count: Int,
        _ color: Color) -> some View {
        VStack(spacing: 4) {
            Text("\(count)")
                .font(.title)
                .bold()
                .foregroundColor(color)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(color.opacity(0.1))
        .cornerRadius(12)
    }
}
