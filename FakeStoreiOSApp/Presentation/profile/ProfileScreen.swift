//
//  ProfileScreen.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 17/09/26.
//
// Presentation/Profile/ProfileView.swift
import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel: ProfileViewModel

    init(viewModel: ProfileViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ScrollView {
            if viewModel.isLoading {
                LoadingView()
            } else if let error = viewModel.errorMessage {
                ErrorStateView(message: error) {
                    Task { await viewModel.loadProfile() }
                }
            } else if let profile = viewModel.profile {
                List {
                    Section {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(profile.fullName)
                                .font(.title2)
                                .bold()
                            Text("@\(profile.firstName)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 8)
                    }

                    Section("Contact") {
                        LabeledContent("Email", value: profile.email)
                        LabeledContent("Phone", value: profile.email)
                    }

                
                }
            }
        }
        .navigationTitle("Profile")
        .task { await viewModel.loadProfile() }
    }
}
