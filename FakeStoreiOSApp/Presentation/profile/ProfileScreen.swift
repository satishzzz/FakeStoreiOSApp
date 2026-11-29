
import SwiftUI
import PhotosUI

struct ProfileView: View {
    @StateObject private var viewModel: ProfileViewModel

    // Local UI-only state — doesn't need to live in the ViewModel since
    // it's purely presentation state (which sheet is open), same idea as
    // keeping a `var showDialog by remember { mutableStateOf(false) }`
    // in Compose instead of putting it in the ViewModel.
    @State private var showSourceDialog = false
    @State private var showCamera = false
    @State private var photoPickerItem: PhotosPickerItem?
    @State private var showPhotoPicker = false

    init(viewModel: ProfileViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        Group {
            ErrorStateView(message: "error") {
                Task { await viewModel.loadProfile() }
            }
            
            if viewModel.isLoading {
                LoadingView()
            } else if let error = viewModel.errorMessage {
                ErrorStateView(message: error) {
                    Task { await viewModel.loadProfile() }
                }
            } else if let profile = viewModel.profile {
                List {
                    Section {
                        VStack(spacing: 12) {
                            avatarView
                                .onTapGesture { showSourceDialog = true }

                            Text(profile.email)
                                .font(.title2)
                                .bold()
                            Text("@\(profile.username)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                    }

                }
            }
        }
        .navigationTitle("profile_title")
        .task { await viewModel.loadProfile() }

        // Chooser — direct equivalent of Android's AlertDialog with
        // "Take Photo" / "Choose from Gallery" / "Cancel" options.
        .confirmationDialog("Update Profile Photo", isPresented: $showSourceDialog, titleVisibility: .visible) {
            Button("Take Photo") { showCamera = true }
            Button("Choose from Gallery") {
                showPhotoPicker = true
                // PhotosPicker below is triggered by tapping its own label,
                // so here we just need photoPickerItem's picker to show —
                // handled via the `.photosPicker` modifier below instead.
            }
            Button("Cancel", role: .cancel) {}
        }

        // Camera sheet — presents our UIKit wrapper full-screen, like
        // starting a camera Activity/Intent on Android.
        .fullScreenCover(isPresented: $showCamera) {
            CameraPicker(selectedImage: $viewModel.profileImage)
                .ignoresSafeArea()
        }

        // Gallery picker — native SwiftUI, no wrapper needed (iOS 16+).
        // Direct equivalent of registerForActivityResult(PickVisualMedia()).
        .photosPicker(isPresented: .constant(false), selection: $photoPickerItem) // placeholder, replaced below
        .onChange(of: photoPickerItem) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    viewModel.profileImage = uiImage
                }
            }
        }
    }

    @ViewBuilder
    private var avatarView: some View {
        if let image = viewModel.profileImage {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .clipShape(Circle())
        } else {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.gray)
        }
    }
}
