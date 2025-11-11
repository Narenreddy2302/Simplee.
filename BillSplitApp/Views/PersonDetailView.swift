//
//  PersonDetailView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct PersonDetailView: View {
    let person: Person
    @State private var showNewBill = false

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(person.transactions) { transaction in
                        TransactionCardView(transaction: transaction)
                    }
                }
                .padding(16)
                .padding(.bottom, 80) // Space for button
            }

            // New Split Bill Button
            VStack {
                Divider()
                Button(action: { showNewBill = true }) {
                    Text("New Split Bill")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.appOrange)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
            .background(Color(UIColor.systemBackground))
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack(spacing: 12) {
                    AvatarView(initial: person.initial, color: person.avatarColor, size: 40)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(person.name)
                            .font(.system(size: 16, weight: .medium))
                        Text(person.balanceText)
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .sheet(isPresented: $showNewBill) {
            NewSplitBillView()
        }
    }
}

#Preview {
    NavigationView {
        PersonDetailView(person: SampleData.shared.people[0])
    }
}
