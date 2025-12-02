import XCTest
@testable import NetworkingLayerDemo

final class NetworkingTests: XCTestCase {

    func testMockGRPCClientReturnsUser() async throws {
        // Given
        let client = GRPCClient()

        // When
        let user = try await client.fetchUserProfile(id: "123")

        // Then
        XCTAssertEqual(user.id, "123")
        XCTAssertEqual(user.name, "GRPC User")
    }
}
