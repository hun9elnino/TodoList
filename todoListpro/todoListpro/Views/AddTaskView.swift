//
//  AddTaskView.swift
//  todoListpro
//
//  Created by hun9elnino on 23/3/26.
//

import SwiftUI
import Combine

// MARK: - AddTaskView
struct AddTaskView: View {
    @ObservedObject var viewModel: TaskViewModel
    @Binding var isPresented: Bool

    @State private var taskTitle = ""
    @State private var priority  = Priority.medium

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {

                // TextField
                VStack(alignment: .leading, spacing: 8) {
                    Text("Tên Task")
                        .font(.headline)
                    TextField("Nhập task...",
                              text: $taskTitle)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                }

                // Priority Picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("Mức độ ưu tiên")
                        .font(.headline)

                    HStack(spacing: 8) {
                        ForEach(Priority.allCases,
                                id: \.self) { p in
                            Button {
                                priority = p
                            } label: {
                                Text("\(p.icon) \(p.rawValue)")
                                    .font(.subheadline)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(
                                        priority == p ?
                                        p.color.opacity(0.2) :
                                        Color.gray.opacity(0.1))
                                    .foregroundColor(
                                        priority == p ?
                                        p.color : .secondary)
                                    .cornerRadius(20)
                                    .overlay(
                                        RoundedRectangle(
                                            cornerRadius: 20)
                                        .stroke(
                                            priority == p ?
                                            p.color : Color.clear,
                                            lineWidth: 1.5))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                Spacer()
            }
            .padding()
            .navigationTitle("➕ Task Mới")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading:
                    Button("Hủy") {
                        isPresented = false
                    }
                    .foregroundColor(.red),
                trailing:
                    Button("Thêm") {
                        viewModel.addTask(taskTitle,
                                         priority: priority)
                        isPresented = false
                    }
                    .bold()
                    .disabled(taskTitle
                        .trimmingCharacters(
                            in: .whitespaces).isEmpty)
            )
        }
    }
}
