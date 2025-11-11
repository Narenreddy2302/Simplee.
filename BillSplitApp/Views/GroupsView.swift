//
//  GroupsView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct GroupsView: View {
    @State private var showAddGroup = false

    var body: some View {
        NavigationView {
            List {
                ForEach(SampleData.shared.groups) { group in
                    NavigationLink(destination: GroupDetailView(group: group)) {
                        GroupRowView(group: group)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }
            }
            .listStyle(.plain)
            .navigationTitle("Groups")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        Button(action: {}) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.primary)
                        }
                        Button(action: { showAddGroup = true }) {
                            Image(systemName: "person.2.fill")
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
            .sheet(isPresented: $showAddGroup) {
                AddGroupView()
            }
        }
    }
}

#Preview {
    GroupsView()
}
