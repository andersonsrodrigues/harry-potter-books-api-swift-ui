//
//  APIService.swift
//  HarryPotterBooks
//
//  Created by Anderson Rodrigues on 18/08/25.
//

import Foundation

typealias APIServiceCompletion<Response: Decodable> = (Result<Response, APIServiceError>) -> Void

protocol APIServiceProtocol {
    func performRequest<Request>(for endpoint: APIEndpoint, completion: @escaping APIServiceCompletion<Request>)
}

final class APIService: APIServiceProtocol {
    private typealias StatusCode = Constants.StatusCode
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func performRequest<Request>(for endpoint: APIEndpoint, completion: @escaping APIServiceCompletion<Request>) {
        guard let url = setupURLComponents(from: endpoint).url else {
            return completion(.failure(.invalidURL))
        }
        
        session.dataTask(with: url) { data, response, error in
            if let error {
                return completion(.failure(.networkError(error)))
            }
            
            guard let httpURLResponse = response as? HTTPURLResponse else {
                return completion(.failure(.noData))
            }
            
            guard (StatusCode.Success.range).contains(httpURLResponse.statusCode) else {
                return completion(.failure(.serverError(statusCode: httpURLResponse.statusCode, data: data)))
            }
            
            guard let data = data else {
                return completion(.failure(.noData))
            }
            
            do {
                let decodedResponse = try JSONDecoder().decode(Request.self, from: data)
                completion(.success(decodedResponse))
            } catch {
                completion(.failure(.decodingError(error)))
            }
        }
    }
}

private extension APIService {
    func setupURLComponents(from endpoint: APIEndpoint) -> URLComponents {
        var components = URLComponents()
        components.scheme = Constants.Server.scheme
        components.host = Constants.Server.host
        components.path = endpoint.path
        components.queryItems = endpoint.parameters.map { URLQueryItem(name: $0, value: "\($1)") }
        
        return components
    }
}
