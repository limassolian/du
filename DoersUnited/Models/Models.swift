import Foundation
import SwiftUI

// MARK: - User Role

/// Primary role type for networkers
enum UserRole: String, CaseIterable, Identifiable, Codable {
    case founder = "Founder"
    case investor = "Investor"
    case `operator` = "Operator"

    var id: String { rawValue }

    var displayName: String { rawValue }

    var iconName: String {
        switch self {
        case .founder: return "lightbulb.fill"
        case .investor: return "chart.line.uptrend.xyaxis"
        case .operator: return "gearshape.fill"
        }
    }
}

// MARK: - Looking For Tags

/// Intent tags for networking
enum LookingForTag: String, CaseIterable, Identifiable, Codable {
    case introductionsToInvestors = "Introductions to Investors"
    case marketExpansion = "Market Expansion"
    case pressVisibility = "Press / Visibility"
    case cofounder = "Co-founder"
    case hiring = "Hiring"
    case partnerships = "Partnerships"
    case advice = "Advice"
    case deals = "Deal Flow"

    var id: String { rawValue }
}

// MARK: - Location

struct Location: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let countryCode: String

    static let allLocations = "All Locations"
}

// MARK: - Person (User Profile)

struct Person: Identifiable, Codable {
    let id: String
    let firstName: String
    let lastName: String
    let profileImageURL: URL?
    let role: UserRole
    let title: String
    let company: String
    let companyURL: URL?
    let lookingFor: [LookingForTag]
    let location: Location?

    var fullName: String {
        "\(firstName) \(lastName)"
    }

    var titleWithCompany: String {
        "\(title) at \(company)"
    }

    /// Placeholder profile image color based on name
    var placeholderColor: Color {
        let colors: [Color] = [
            Color(hex: "F97316"), // Orange
            Color(hex: "8B5CF6"), // Purple
            Color(hex: "EC4899"), // Pink
            Color(hex: "06B6D4"), // Cyan
            Color(hex: "10B981"), // Green
        ]
        let index = abs(fullName.hashValue) % colors.count
        return colors[index]
    }

    var initials: String {
        let first = firstName.prefix(1)
        let last = lastName.prefix(1)
        return "\(first)\(last)".uppercased()
    }
}

// MARK: - Connection Request

enum ConnectionRequestStatus: String, Codable {
    case pending
    case accepted
    case declined
}

struct ConnectionRequest: Identifiable, Codable {
    let id: String
    let person: Person
    let status: ConnectionRequestStatus
    let requestedAt: Date
    let message: String?
}

// MARK: - Event

enum EventStatus: String, Codable {
    case upcoming
    case ongoing
    case attended
}

struct Event: Identifiable, Codable {
    let id: String
    let title: String
    let subtitle: String?
    let imageURL: URL?
    let startDate: Date
    let endDate: Date
    let location: String
    let venue: String?
    let attendeeCount: Int
    let description: String
    let status: EventStatus

    var dateRangeFormatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d, h:mm a"

        let startFormatted = formatter.string(from: startDate)

        formatter.dateFormat = "EEEE, MMMM d, h:mm a"
        let endFormatted = formatter.string(from: endDate)

        // Check if same day
        let calendar = Calendar.current
        if calendar.isDate(startDate, inSameDayAs: endDate) {
            formatter.dateFormat = "h:mm a"
            return "\(startFormatted) - \(formatter.string(from: endDate))"
        }

        return "\(startFormatted) - \(endFormatted)"
    }
}

// MARK: - Chat Message (SuperDoer AI)

enum ChatMessageType {
    case user
    case assistant
    case suggestions([Person])
}

struct ChatMessage: Identifiable {
    let id: String
    let type: ChatMessageType
    let text: String?
    let timestamp: Date

    var isUser: Bool {
        if case .user = type { return true }
        return false
    }
}

// MARK: - Tab Selection

enum AppTab: Int, CaseIterable, Identifiable {
    case home = 0
    case people = 1
    case networking = 2
    case events = 3
    case profile = 4

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .home: return "Home"
        case .people: return "People"
        case .networking: return "Networking"
        case .events: return "Events"
        case .profile: return "Profile"
        }
    }

    var iconName: String {
        switch self {
        case .home: return "globe"
        case .people: return "person.2"
        case .networking: return "point.3.connected.trianglepath.dotted"
        case .events: return "calendar"
        case .profile: return "person.circle"
        }
    }

    var selectedIconName: String {
        switch self {
        case .home: return "globe"
        case .people: return "person.2.fill"
        case .networking: return "point.3.filled.connected.trianglepath.dotted"
        case .events: return "calendar"
        case .profile: return "person.circle.fill"
        }
    }
}

// MARK: - Filter State

struct FilterState: Equatable {
    var selectedLocations: Set<String> = []
    var selectedRoles: Set<UserRole> = []

    var hasActiveFilters: Bool {
        !selectedLocations.isEmpty || !selectedRoles.isEmpty
    }

    var activeFilterCount: Int {
        selectedLocations.count + selectedRoles.count
    }

    mutating func reset() {
        selectedLocations = []
        selectedRoles = []
    }
}
