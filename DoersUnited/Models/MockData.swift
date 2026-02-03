import Foundation

// MARK: - Mock Data for UI Development

/// Mock data for SwiftUI previews and development
/// This is UI-only, no backend logic
enum MockData {

    // MARK: - Locations

    static let locations: [Location] = [
        Location(id: "ae", name: "United Arab Emirates", countryCode: "AE"),
        Location(id: "us", name: "United States", countryCode: "US"),
        Location(id: "gb", name: "United Kingdom", countryCode: "GB"),
        Location(id: "sg", name: "Singapore", countryCode: "SG"),
        Location(id: "de", name: "Germany", countryCode: "DE"),
        Location(id: "fr", name: "France", countryCode: "FR"),
        Location(id: "nl", name: "Netherlands", countryCode: "NL"),
        Location(id: "cy", name: "Cyprus", countryCode: "CY"),
        Location(id: "gr", name: "Greece", countryCode: "GR"),
        Location(id: "il", name: "Israel", countryCode: "IL"),
    ]

    // MARK: - People

    static let people: [Person] = [
        Person(
            id: "1",
            firstName: "Dimitris",
            lastName: "Sousoudis",
            profileImageURL: nil,
            role: .founder,
            title: "CEO",
            company: "Tasteat",
            companyURL: URL(string: "https://tasteat.com"),
            lookingFor: [.introductionsToInvestors, .marketExpansion, .pressVisibility],
            location: locations[0]
        ),
        Person(
            id: "2",
            firstName: "Abrar",
            lastName: "Shaikh",
            profileImageURL: nil,
            role: .founder,
            title: "Founder",
            company: "Multiple Startups",
            companyURL: nil,
            lookingFor: [.partnerships, .hiring],
            location: locations[0]
        ),
        Person(
            id: "3",
            firstName: "Gianni",
            lastName: "Kesteloot",
            profileImageURL: nil,
            role: .founder,
            title: "Founder x Visionary",
            company: "Unsquare Digital",
            companyURL: URL(string: "https://unsquare.digital"),
            lookingFor: [.deals, .partnerships],
            location: locations[4]
        ),
        Person(
            id: "4",
            firstName: "Sergey",
            lastName: "Dymshits",
            profileImageURL: nil,
            role: .investor,
            title: "Partner",
            company: "VC",
            companyURL: nil,
            lookingFor: [.deals],
            location: locations[9]
        ),
        Person(
            id: "5",
            firstName: "Giorgos",
            lastName: "Mantovani",
            profileImageURL: nil,
            role: .operator,
            title: "Na",
            company: "Na",
            companyURL: nil,
            lookingFor: [.advice],
            location: locations[8]
        ),
        Person(
            id: "6",
            firstName: "Sarah",
            lastName: "Chen",
            profileImageURL: nil,
            role: .investor,
            title: "Managing Partner",
            company: "Horizon Ventures",
            companyURL: URL(string: "https://horizonventures.com"),
            lookingFor: [.deals, .introductionsToInvestors],
            location: locations[3]
        ),
        Person(
            id: "7",
            firstName: "Marcus",
            lastName: "Weber",
            profileImageURL: nil,
            role: .operator,
            title: "COO",
            company: "ScaleUp Labs",
            companyURL: URL(string: "https://scaleuplabs.io"),
            lookingFor: [.hiring, .partnerships],
            location: locations[4]
        ),
    ]

    // MARK: - Connection Requests

    static let connectionRequests: [ConnectionRequest] = [
        ConnectionRequest(
            id: "req1",
            person: people[1], // Abrar
            status: .pending,
            requestedAt: Date().addingTimeInterval(-3600),
            message: nil
        ),
        ConnectionRequest(
            id: "req2",
            person: people[2], // Gianni
            status: .pending,
            requestedAt: Date().addingTimeInterval(-7200),
            message: "Would love to connect and discuss potential collaboration."
        ),
        ConnectionRequest(
            id: "req3",
            person: people[5], // Sarah
            status: .accepted,
            requestedAt: Date().addingTimeInterval(-86400),
            message: nil
        ),
    ]

    // MARK: - Events

    static let events: [Event] = [
        Event(
            id: "event1",
            title: "Doers Summit Dubai",
            subtitle: "Dubai Digital Park at DSO",
            imageURL: nil,
            startDate: createDate(year: 2024, month: 11, day: 26, hour: 8, minute: 0),
            endDate: createDate(year: 2024, month: 11, day: 27, hour: 18, minute: 0),
            location: "Dubai, UAE",
            venue: "Dubai Digital Park DSO",
            attendeeCount: 771,
            description: """
            Doers Summit Dubai is uniting 3500+ founders, investors and operators.

            🚀 What You Can Do in the Doers United App

            📅 Explore the interactive agenda
            Check out all sessions and add your favourites to your calendar so you never miss a moment.

            🤝 Network with attendees
            Browse the full attendee list and connect with fellow doers to build meaningful relationships.
            """,
            status: .attended
        ),
        Event(
            id: "event2",
            title: "Web Summit Lisbon",
            subtitle: "The world's largest tech conference",
            imageURL: nil,
            startDate: createDate(year: 2025, month: 11, day: 11, hour: 9, minute: 0),
            endDate: createDate(year: 2025, month: 11, day: 14, hour: 18, minute: 0),
            location: "Lisbon, Portugal",
            venue: "Altice Arena",
            attendeeCount: 70000,
            description: "Web Summit brings together the people and companies redefining the global tech industry.",
            status: .upcoming
        ),
        Event(
            id: "event3",
            title: "Doers Summit London",
            subtitle: "Founders & Investors Meetup",
            imageURL: nil,
            startDate: createDate(year: 2025, month: 3, day: 15, hour: 10, minute: 0),
            endDate: createDate(year: 2025, month: 3, day: 15, hour: 18, minute: 0),
            location: "London, UK",
            venue: "The Shard",
            attendeeCount: 500,
            description: "An intimate gathering of 500 top founders and investors in the heart of London.",
            status: .upcoming
        ),
    ]

    // MARK: - Chat Messages (SuperDoer AI)

    static let chatMessages: [ChatMessage] = [
        ChatMessage(
            id: "msg1",
            type: .suggestions([people[3], people[4]]),
            text: "Here are some suggestions for you:",
            timestamp: Date().addingTimeInterval(-300)
        ),
        ChatMessage(
            id: "msg2",
            type: .user,
            text: "I want someone in fintech",
            timestamp: Date().addingTimeInterval(-60)
        ),
        ChatMessage(
            id: "msg3",
            type: .suggestions([people[3], people[4]]),
            text: "Here are some suggestions for you:",
            timestamp: Date()
        ),
    ]

    // MARK: - Helpers

    private static func createDate(year: Int, month: Int, day: Int, hour: Int, minute: Int) -> Date {
        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = day
        components.hour = hour
        components.minute = minute
        return Calendar.current.date(from: components) ?? Date()
    }
}
