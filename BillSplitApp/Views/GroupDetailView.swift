//
//  GroupDetailView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct GroupDetailView: View {
    let group: Group
    @State private var showNewBill = false

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(group.transactions) { transaction in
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
                    IconAvatarView(iconName: group.iconName, color: group.avatarColor, size: 40)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(group.name)
                            .font(.system(size: 16, weight: .medium))
                        Text("\(group.memberCount) members • \(group.balanceText)")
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
        GroupDetailView(group: SampleData.shared.groups[0])
    }
}
