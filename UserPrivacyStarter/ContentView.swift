import SwiftUI
import Photos
import UIKit


struct ContentView: View {
    
    // TODO Step 2: change into PHPhotoLibrary
    @State private var status: PHAuthorizationStatus = .notDetermined

    @State private var photoCount = 0
    @State private var latestImage: UIImage?

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // TODO Step 2 (check and request)
                // TODO Step 3 (handle all case)
                Text("TODO: build the permission UI")
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .padding()
            .navigationTitle("My Photos")
            .task {
                if status == .authorized || status == .limited {
                    loadPhotos()
                }
            }
        }
    }

    private func requestAccess() {
        
        Task {
            // TODO Step 2 (ask permission) then if success, call loadPhotos()
        }
    }

    private func loadPhotos() {
        let options = PHFetchOptions()
        options.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        let assets = PHAsset.fetchAssets(with: .image, options: options)
        photoCount = assets.count

        guard let asset = assets.firstObject else { return }
        let manager = PHImageManager.default()
        let size = CGSize(width: 600, height: 600)
        manager.requestImage(for: asset, targetSize: size, contentMode: .aspectFill, options: nil) { image, _ in
            if let image {
                DispatchQueue.main.async { latestImage = image }
            }
        }
    }
}

struct NotDeterminedView: View {
    let onAllow: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "photo.on.rectangle.angled")
                .font(.system(size: 48))
                .foregroundStyle(.tint)
            Text("See your latest photo")
                .font(.title3).bold()
            Button("Allow Photo Access", action: onAllow)
                .buttonStyle(.borderedProminent)
        }
    }
}

struct AuthorizedView: View {
    let image: UIImage?
    let count: Int
    let isLimited: Bool

    var body: some View {
        VStack(spacing: 16) {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            Text("\(count) photos in your library")
                .font(.headline)
            if isLimited {
                Text("Limited access — only selected photos")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct DeniedView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "photo.badge.exclamationmark")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)
            Text("Photo access is off")
                .font(.title3).bold()
            Text("We use your photo library to show your latest picture.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            // TODO Step 3 (handle "no"): open UIApplication.openSettingsURLString
            Button("Open Settings") {

            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ContentView()
}
