//
//  TransactionCardView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct TransactionCardView: View {
    let transaction: Transaction

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Transaction header
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(transaction.title)
                        .font(.system(size: 16, weight: .medium))
                    Text(transaction.dateString)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    if !transaction.description.isEmpty {
                        Text(transaction.description)
                            .font(.system(size: 14))
                            .padding(.top, 2)
                    }
                }

                Spacer()

                Text(transaction.amount < 0 ? "-$\(String(format: "%.2f", abs(transaction.amount)))" : "+$\(String(format: "%.2f", transaction.amount))")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(transaction.amount < 0 ? .red : .green)
            }

            // Comments preview
            if !transaction.comments.isEmpty {
                Divider()
                    .padding(.vertical, 12)

                ForEach(transaction.comments) { comment in
                    HStack(alignment: .top, spacing: 8) {
                        AvatarView(initial: comment.authorInitial, color: .blue, size: 32)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(comment.text)
                                .font(.system(size: 14))
                            Text(comment.timeAgo)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
        }
        .padding(12)
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    TransactionCardView(transaction: Transaction(
        title: "Dinner at Luigi's",
        date: Date(),
        amount: -12.50,
        paidBy: "Alex",
        comments: [
            Comment(author: "Alex", authorInitial: "A", text: "Can you send me the money by Friday?", date: Date().addingTimeInterval(-172800))
        ],
        description: "You owe $12.50 to Alex"
    ))
    .padding()
}
