//
//  AddGroupView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct AddGroupView: View {
    @Environment(\.dismiss) var dismiss
    @State private var groupName: String = ""
    @State private var selectedMembers: Set<UUID> = []

    var body: some View {
        NavigationView {
            Form {
                Section {
                    VStack {
                        Circle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(width: 80, height: 80)
                            .overlay(
                                Image(systemName: "camera.fill")
                                    .foregroundColor(.gray)
                            )
                    }
                    .frame(maxWidth: .infinity)
                    .listRowBackground(Color.clear)
                }

                Section(header: Text("Group Information")) {
                    TextField("Group Name", text: $groupName)
                }

                Section(header: Text("Members")) {
                    ForEach(SampleData.shared.people) { person in
                        HStack {
                            AvatarView(initial: person.initial, color: person.avatarColor, size: 32)
                            Text(person.name)
                            Spacer()
                            if selectedMembers.contains(person.id) {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.appOrange)
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if selectedMembers.contains(person.id) {
                                selectedMembers.remove(person.id)
                            } else {
                                selectedMembers.insert(person.id)
                            }
                        }
                    }
                }

                Section {
                    Button(action: {
                        // Save group logic here
                        dismiss()
                    }) {
                        Text("Create Group")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.appOrange)
                            .cornerRadius(0)
                    }
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Create New Group")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}

#Preview {
    AddGroupView()
}
