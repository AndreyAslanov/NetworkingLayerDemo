import Foundation

enum APIEndpoint {
    case usersList
    case userDetails(id: String)

    var path: String {
        switch self {
        case .usersList:
            return "/users"
        case .userDetails(let id):
            return "/users/\(id)"
        }
    }

    var method: String {
        switch self {
        case .usersList, .userDetails:
            return "GET"
        }
    }
}
