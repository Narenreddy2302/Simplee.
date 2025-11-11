//
//  PeopleView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct PeopleView: View {
    @State private var showAddContact = false

    var body: some View {
        NavigationView {
            List {
                ForEach(SampleData.shared.people) { person in
                    NavigationLink(destination: PersonDetailView(person: person)) {
                        PersonRowView(person: person)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }
            }
            .listStyle(.plain)
            .navigationTitle("People")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        Button(action: {}) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.primary)
                        }
                        Button(action: { showAddContact = true }) {
                            Image(systemName: "person.badge.plus")
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
            .sheet(isPresented: $showAddContact) {
                AddContactView()
            }
        }
    }
}

#Preview {
    PeopleView()
}
