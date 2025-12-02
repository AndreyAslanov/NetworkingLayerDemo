import Foundation

protocol HTTPClientProtocol {
    func request<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T
}

enum HTTPClientError: Error {
    case invalidURL
    case invalidResponse
    case serverError(Int)
}

final class HTTPClient: HTTPClientProtocol {
    private let baseURL: URL
    private let session: URLSession

    init(baseURL: URL, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
    }

    func request<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T {
        guard let url = URL(string: endpoint.path, relativeTo: baseURL) else {
            throw HTTPClientError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method

        let (data, response) = try await session.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw HTTPClientError.invalidResponse
        }

        switch http.statusCode {
        case 200..<300:
            return try JSONDecoder().decode(T.self, from: data)
        default:
            throw HTTPClientError.serverError(http.statusCode)
        }
    }
}
