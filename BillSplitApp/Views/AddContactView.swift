//
//  AddContactView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct AddContactView: View {
    @Environment(\.dismiss) var dismiss
    @State private var name: String = ""
    @State private var initialBalance: String = ""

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

                Section(header: Text("Contact Information")) {
                    TextField("Name", text: $name)
                    TextField("Initial Balance (optional)", text: $initialBalance)
                        .keyboardType(.decimalPad)
                }

                Section {
                    Button(action: {
                        // Save contact logic here
                        dismiss()
                    }) {
                        Text("Save Contact")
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
            .navigationTitle("Add New Contact")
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
    AddContactView()
}
