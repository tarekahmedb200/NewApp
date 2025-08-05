//
//  APIRequest.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation


protocol APIRequest {
    var path: String { get }
    var host: String { get }
    var requestType: RequestType { get }
    var urlParams: [String: String?] { get }
}

// MARK: - Default RequestProtocol
extension APIRequest {
    
    var host: String {
        APIConstants.host
    }
   
    func createUrlRequest() throws -> URLRequest {
        
        guard let url = createURLComponents().url else {
            throw NetworkError.invalidURL
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = requestType.rawValue
        
        return urlRequest
    }
    
    private func createURLComponents() -> URLComponents {
        var components = URLComponents()
        components.scheme = "https"
        components.host = host
        components.path = path
        
        print(urlParams)
        
        if !urlParams.isEmpty {
            components.queryItems = urlParams.map {
                URLQueryItem(name: $0, value: $1)
            }
        }
        
        return components
    }
    
}
