import Foundation

protocol GRPCClientProtocol {
    func fetchUserProfile(id: String) async throws -> User
}

/// Example gRPC client interface.
/// In a real project this would be implemented using Swift gRPC generated code.
final class GRPCClient: GRPCClientProtocol {
    func fetchUserProfile(id: String) async throws -> User {
        // Simulate latency
        try await Task.sleep(nanoseconds: 300_000_000)

        // In a real implementation, this would call a gRPC service.
        return User(id: id, name: "GRPC User", email: "grpc.user@example.com")
    }
}
