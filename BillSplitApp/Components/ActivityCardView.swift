//
//  ActivityCardView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct ActivityCardView: View {
    let activity: Activity

    var body: some View {
        HStack(spacing: 12) {
            // Icon
            Circle()
                .fill(activity.type.color.opacity(0.2))
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: activity.type.iconName)
                        .foregroundColor(activity.type.color)
                )

            // Title and date
            VStack(alignment: .leading, spacing: 2) {
                Text(activity.title)
                    .font(.system(size: 16, weight: .medium))
                Text(activity.dateString)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            // Amount
            Text(activity.amount < 0 ? "-$\(String(format: "%.2f", abs(activity.amount)))" : "+$\(String(format: "%.2f", activity.amount))")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(activity.amount < 0 ? .red : .green)
        }
        .padding(12)
        .background(Color(UIColor.systemGray6))
    }
}

#Preview {
    VStack {
        ActivityCardView(activity: Activity(
            title: "Dinner at Luigi's",
            date: Date(),
            amount: -12.50,
            type: .expense(iconName: "fork.knife", color: .red)
        ))
        ActivityCardView(activity: Activity(
            title: "Reimbursement",
            date: Date(),
            amount: 25.00,
            type: .reimbursement
        ))
    }
    .padding()
}
