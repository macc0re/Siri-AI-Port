import Foundation
import SwiftData

@Model
final class Conversation {
    var id: UUID
    var title: String
    var createdAt: Date
    var updatedAt: Date

    @Relationship(deleteRule: .cascade, inverse: \\ChatMessage.conversation)
    var messages: [ChatMessage] = []

    init(title: String = "New Chat") {
        id = UUID()
        self.title = title
        createdAt = .now
        updatedAt = .now
    }
}

@Model
final class ChatMessage {
    var id: UUID
    var content: String
    var roleRawValue: String
    var createdAt: Date
    var conversation: Conversation?

    init(content: String, role: MessageRole, conversation: Conversation? = nil) {
        id = UUID()
        self.content = content
        roleRawValue = role.rawValue
        createdAt = .now
        self.conversation = conversation
    }

    var role: MessageRole {
        MessageRole(rawValue: roleRawValue) ?? .user
    }
}

enum MessageRole: String, Codable {
    case user
    case assistant
}
