//
//  LoadingView.swift
//  Common/UIComponents
//
//  ANDROID EQUIVALENT: A reusable `@Composable fun LoadingIndicator()` /
//  `@Composable fun ErrorState(message: String, onRetry: () -> Unit)` you'd
//  put in a shared `ui/components` package so every screen reuses the same
//  loading/error UI instead of re-implementing it per-screen.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ProgressView("Loading...")   // ProgressView == Android's CircularProgressIndicator
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct ErrorStateView: View {
    let message: String
    let retryAction: () -> Void   // callback == `onRetry: () -> Unit` lambda param in Compose

    var body: some View {
        VStack(spacing: 12) {
            Text(message).multilineTextAlignment(.center).foregroundColor(.red)
            Button("Retry", action: retryAction)
        }
        .padding()
    }
}
