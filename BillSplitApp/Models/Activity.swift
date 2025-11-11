//
//  Activity.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import Foundation
import SwiftUI

struct Activity: Identifiable, Hashable {
    let id: UUID
    var title: String
    var date: Date
    var amount: Double
    var type: ActivityType

    init(id: UUID = UUID(), title: String, date: Date, amount: Double, type: ActivityType) {
        self.id = id
        self.title = title
        self.date = date
        self.amount = amount
        self.type = type
    }

    var dateString: String {
        let calendar = Calendar.current
        let now = Date()

        if calendar.isDateInToday(date) {
            let formatter = DateFormatter()
            formatter.timeStyle = .short
            return "Today, \(formatter.string(from: date))"
        } else if calendar.isDateInYesterday(date) {
            let formatter = DateFormatter()
            formatter.timeStyle = .short
            return "Yesterday, \(formatter.string(from: date))"
        } else {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .short
            return formatter.string(from: date)
        }
    }
}

enum ActivityType: Hashable {
    case expense(iconName: String, color: Color)
    case reimbursement

    var iconName: String {
        switch self {
        case .expense(let icon, _):
            return icon
        case .reimbursement:
            return "dollarsign.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .expense(_, let color):
            return color
        case .reimbursement:
            return .green
        }
    }
}
