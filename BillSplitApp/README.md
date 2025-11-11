# Bill Split App - iOS

A native iOS application built with SwiftUI, converted from HTML/CSS design. This app helps users split bills, track expenses, and manage shared subscriptions with friends and groups.

## Features

### Dashboard
- Display available balance ($1,243.00)
- Show total bill and split count
- Friends share carousel with avatars
- Recent activity list with transaction history

### People Management
- List of contacts with balances
- View individual person's transaction history
- Add new contacts
- Track who owes you or who you owe

### Groups
- Create and manage groups
- Track group expenses
- Split bills among group members
- View group transaction history

### Subscriptions
- Manage shared subscriptions (Netflix, Spotify, etc.)
- Track who pays and how much each person owes
- Monthly cost breakdown

### Additional Features
- Add new contacts with optional initial balance
- Create new groups with member selection
- Create new split bills with customizable split methods (equally, by percentage, by exact amount)
- Comments on transactions
- Activity tracking with timestamps

## Project Structure

```
BillSplitApp/
├── BillSplitApp.swift          # App entry point
├── ContentView.swift            # Main tab view
├── Models/                      # Data models
│   ├── Person.swift
│   ├── Group.swift
│   ├── Transaction.swift
│   ├── Activity.swift
│   └── Subscription.swift
├── Views/                       # Main views
│   ├── DashboardView.swift
│   ├── PeopleView.swift
│   ├── PersonDetailView.swift
│   ├── GroupsView.swift
│   ├── GroupDetailView.swift
│   ├── SubscriptionsView.swift
│   ├── AddContactView.swift
│   ├── AddGroupView.swift
│   └── NewSplitBillView.swift
├── Components/                  # Reusable UI components
│   ├── AvatarView.swift
│   ├── ActivityCardView.swift
│   ├── TransactionCardView.swift
│   ├── PersonRowView.swift
│   └── GroupRowView.swift
└── Utilities/                   # Utilities and helpers
    ├── ColorExtensions.swift
    └── SampleData.swift
```

## Design Specifications

### Colors
- **Primary Orange**: `#F97316` (rgb(249, 115, 22)) - Used for CTAs and active states
- **Neon Green Background**: `rgba(57, 255, 20, 0.1)` - Info box background
- **Gray Scale**: System grays for backgrounds and text

### Typography
- **Balance Amount**: 34pt, Bold
- **Headers**: 18pt, Semibold
- **Body Text**: 16pt, Medium
- **Secondary Text**: 14pt, Regular
- **Caption**: 12pt, Regular

### Components
- **Avatars**: Circular, 56pt for friends share, 48pt for lists, 40pt for headers
- **Cards**: No corner radius (matching HTML design), 1pt gray border
- **Tab Bar**: Bottom navigation with 4 tabs
- **Modals**: Full-screen sheets for adding contacts/groups/bills

## How to Run

1. Open Xcode (version 15.0 or later)
2. Create a new iOS App project
3. Copy all files from the `BillSplitApp/` folder into your project
4. Ensure the following are properly organized:
   - Models folder
   - Views folder
   - Components folder
   - Utilities folder
5. Set the deployment target to iOS 16.0 or later
6. Build and run on simulator or device

## Usage

### Navigation
- Use the bottom tab bar to switch between Dashboard, People, Groups, and Subscriptions
- Tap on a person or group to view their transaction history
- Use the back button to return to the list view

### Adding Content
- **Add Contact**: Tap the person icon with plus in the People view
- **Add Group**: Tap the people icon in the Groups view
- **New Split Bill**: Tap the "New Split Bill" button in person or group detail views

### Creating a Bill
1. Enter bill name (e.g., "Dinner at Luigi's")
2. Select who paid
3. Enter the amount
4. Choose how to split (equally, by percentage, or by exact amount)
5. Select participants
6. Tap "Create Bill"

## Data Models

### Person
- ID (UUID)
- Name
- Initial (for avatar)
- Avatar color
- Balance (positive = they owe you, negative = you owe them)
- Last activity
- Transactions array

### Group
- ID (UUID)
- Name
- Icon name
- Avatar color
- Member count
- Balance
- Transactions array

### Transaction
- ID (UUID)
- Title
- Date
- Amount
- Paid by
- Split type
- Comments array
- Description

### Activity
- ID (UUID)
- Title
- Date
- Amount
- Type (expense or reimbursement)

### Subscription
- ID (UUID)
- Name
- Icon name
- Icon color
- Paid by
- Monthly amount
- Your share

## Sample Data

The app includes sample data for testing and preview purposes:
- 4 sample contacts (Alex, Sherell, William, Emely)
- 2 sample groups (Weekend Trip, Foodies Club)
- 3 recent activities
- 2 subscriptions (Netflix, Spotify)

## Customization

### Adding New Colors
Edit `ColorExtensions.swift` to add custom colors:
```swift
static let customColor = Color(red: r/255, green: g/255, blue: b/255)
```

### Modifying Sample Data
Edit `SampleData.swift` to add or modify sample data for testing.

### Changing Icons
Replace SF Symbols icon names in the views. Find icons at [SF Symbols](https://developer.apple.com/sf-symbols/).

## Future Enhancements

- Persistence layer (Core Data or SwiftData)
- User authentication
- Cloud sync
- Push notifications for payment reminders
- Receipt photo upload
- Export transaction history
- Dark mode optimization
- Localization support

## Requirements

- iOS 16.0+
- Xcode 15.0+
- SwiftUI

## License

Created by Claude Code for educational purposes.

## Credits

Converted from HTML/CSS design to native iOS SwiftUI application.
