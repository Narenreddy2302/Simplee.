//
//  NewSplitBillView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct NewSplitBillView: View {
    @Environment(\.dismiss) var dismiss
    @State private var billName: String = ""
    @State private var amount: String = ""
    @State private var paidBy: String = "You"
    @State private var splitType: SplitType = .equally
    @State private var selectedParticipants: Set<UUID> = []

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Bill Information")) {
                    TextField("Bill Name", text: $billName)
                        .placeholder(when: billName.isEmpty) {
                            Text("e.g. Dinner at Luigi's")
                                .foregroundColor(.gray.opacity(0.5))
                        }
                }

                Section(header: Text("Payment Details")) {
                    Picker("Who Paid", selection: $paidBy) {
                        Text("You").tag("You")
                        ForEach(SampleData.shared.people) { person in
                            Text(person.name).tag(person.name)
                        }
                    }

                    TextField("Amount", text: $amount)
                        .keyboardType(.decimalPad)
                }

                Section(header: Text("Split Method")) {
                    Picker("How to Split", selection: $splitType) {
                        ForEach(SplitType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                }

                Section(header: Text("Participants")) {
                    ForEach(SampleData.shared.people) { person in
                        HStack {
                            AvatarView(initial: person.initial, color: person.avatarColor, size: 32)
                            Text(person.name)
                            Spacer()
                            if selectedParticipants.contains(person.id) {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.appOrange)
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if selectedParticipants.contains(person.id) {
                                selectedParticipants.remove(person.id)
                            } else {
                                selectedParticipants.insert(person.id)
                            }
                        }
                    }
                }

                Section {
                    Button(action: {
                        // Save bill logic here
                        dismiss()
                    }) {
                        Text("Create Bill")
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
            .navigationTitle("New Split Bill")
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

// Helper extension for placeholder
extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content) -> some View {

        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}

#Preview {
    NewSplitBillView()
}
