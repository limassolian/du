import SwiftUI

// MARK: - Profile Image

/// Circular profile image with fallback to initials
/// Used across: Connection cards, profile views, chat suggestions
struct ProfileImage: View {
    let person: Person
    let size: ProfileImageSize

    enum ProfileImageSize {
        case small      // 40pt - List items
        case medium     // 56pt - Cards
        case large      // 80pt - Profile headers
        case xlarge     // 120pt - Main profile view
        case hero       // 160pt - Networking swipe cards

        var dimension: CGFloat {
            switch self {
            case .small: return 40
            case .medium: return 56
            case .large: return 80
            case .xlarge: return 120
            case .hero: return 160
            }
        }

        var fontSize: Font {
            switch self {
            case .small: return DUFont.caption
            case .medium: return DUFont.bodyMedium
            case .large: return DUFont.headingLarge
            case .xlarge: return DUFont.displaySmall
            case .hero: return DUFont.displayMedium
            }
        }

        var borderWidth: CGFloat {
            switch self {
            case .small: return 2
            case .medium: return 2
            case .large: return 3
            case .xlarge: return 4
            case .hero: return 4
            }
        }
    }

    var body: some View {
        ZStack {
            if let imageURL = person.profileImageURL {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .empty:
                        placeholderView
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .failure:
                        placeholderView
                    @unknown default:
                        placeholderView
                    }
                }
            } else {
                placeholderView
            }
        }
        .frame(width: size.dimension, height: size.dimension)
        .clipShape(Circle())
        .overlay(
            Circle()
                .stroke(Color.white, lineWidth: size.borderWidth)
        )
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }

    private var placeholderView: some View {
        ZStack {
            Circle()
                .fill(person.placeholderColor)

            Text(person.initials)
                .font(size.fontSize)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
        }
    }
}

// MARK: - Logo Image

/// App logo for headers
struct LogoImage: View {
    var size: CGFloat = 32

    var body: some View {
        Image(systemName: "globe")
            .font(.system(size: size * 0.6, weight: .medium))
            .foregroundStyle(DUColors.textPrimaryLight)
            .frame(width: size, height: size)
            .background(
                Circle()
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
            )
    }
}

// MARK: - Preview

#Preview("Profile Images") {
    VStack(spacing: DUSpacing.lg) {
        HStack(spacing: DUSpacing.md) {
            ProfileImage(person: MockData.people[0], size: .small)
            ProfileImage(person: MockData.people[1], size: .small)
            ProfileImage(person: MockData.people[2], size: .small)
        }

        HStack(spacing: DUSpacing.md) {
            ProfileImage(person: MockData.people[0], size: .medium)
            ProfileImage(person: MockData.people[1], size: .medium)
        }

        ProfileImage(person: MockData.people[0], size: .large)
        ProfileImage(person: MockData.people[0], size: .xlarge)
        ProfileImage(person: MockData.people[0], size: .hero)
    }
    .padding()
}
