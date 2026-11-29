//
//  ProfileViewModel.swift
//  FakeStoreiOSApp
//
//  Created by Satish on 19/09/26.
//
import Foundation
import Combine
import SwiftUI

@MainActor
final class ProfileViewModel: ObservableObject {
    
    @Published private(set) var profile: UserProfile?
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    
    @Published var profileImage: UIImage?   // new — holds the picked photo

    
    private let getUserProfileUseCase: GetUserProfileUseCase
    private let userId: Int
    
    init(userId: Int, getUserProfileUseCase: GetUserProfileUseCase) {
        self.userId = userId
        self.getUserProfileUseCase = getUserProfileUseCase
    }
    
    func loadProfile() async {
            isLoading = true
            errorMessage = nil
            do {
                profile = try await getUserProfileUseCase.execute(id: userId)
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    
}
