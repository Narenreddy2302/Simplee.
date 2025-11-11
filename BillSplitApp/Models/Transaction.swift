//
//  Transaction.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import Foundation

struct Transaction: Identifiable, Hashable {
    let id: UUID
    var title: String
    var date: Date
    var amount: Double // Positive = you receive, Negative = you owe
    var paidBy: String
    var splitType: SplitType
    var comments: [Comment]
    var description: String

    init(id: UUID = UUID(), title: String, date: Date, amount: Double, paidBy: String, splitType: SplitType = .equally, comments: [Comment] = [], description: String = "") {
        self.id = id
        self.title = title
        self.date = date
        self.amount = amount
        self.paidBy = paidBy
        self.splitType = splitType
        self.comments = comments
        self.description = description
    }

    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

enum SplitType: String, CaseIterable {
    case equally = "Equally"
    case percentage = "By Percentage"
    case exactAmount = "By Exact Amount"
}

struct Comment: Identifiable, Hashable {
    let id: UUID
    var author: String
    var authorInitial: String
    var text: String
    var date: Date

    init(id: UUID = UUID(), author: String, authorInitial: String, text: String, date: Date) {
        self.id = id
        self.author = author
        self.authorInitial = authorInitial
        self.text = text
        self.date = date
    }

    var timeAgo: String {
        let calendar = Calendar.current
        let now = Date()
        let components = calendar.dateComponents([.day, .hour], from: date, to: now)

        if let days = components.day, days > 0 {
            return days == 1 ? "1 day ago" : "\(days) days ago"
        } else if let hours = components.hour, hours > 0 {
            return hours == 1 ? "1 hour ago" : "\(hours) hours ago"
        } else {
            return "Just now"
        }
    }
}
