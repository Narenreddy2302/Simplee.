//
//  SubscriptionsView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct SubscriptionsView: View {
    var body: some View {
        NavigationView {
            List {
                ForEach(SampleData.shared.subscriptions) { subscription in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(subscription.iconColor.opacity(0.2))
                            .frame(width: 48, height: 48)
                            .overlay(
                                Image(systemName: subscription.iconName)
                                    .foregroundColor(subscription.iconColor)
                            )

                        VStack(alignment: .leading, spacing: 2) {
                            Text(subscription.name)
                                .font(.system(size: 16, weight: .medium))
                            Text(subscription.paidByText)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }

                        Spacer()

                        Text(subscription.yourShare < 0 ? "-$\(String(format: "%.2f", abs(subscription.yourShare)))" : "+$\(String(format: "%.2f", subscription.yourShare))")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(subscription.yourShare < 0 ? .red : .green)
                    }
                    .padding(.vertical, 8)
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }
            }
            .listStyle(.plain)
            .navigationTitle("Subscriptions")
        }
    }
}

#Preview {
    SubscriptionsView()
}
