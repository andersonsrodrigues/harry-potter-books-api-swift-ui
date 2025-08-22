//
//  Constant.swift
//  HarryPotterBooks
//
//  Created by Anderson Rodrigues on 16/08/25.
//

struct Constants {
    struct Server {
        static let scheme = "https"
        static let host = "potterapi-fedeperin.vercel.app/en"
    }
    
    struct StatusCode {
        struct Success {
            static let range = 200..<300
        }
        
        struct Redirection {
            static let range = 300..<400
        }
        
        struct ClientError {
            static let range = 400..<500
        }
        
        struct ServerError {
            static let range = 500..<600
        }
    }

}

enum Method: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}
