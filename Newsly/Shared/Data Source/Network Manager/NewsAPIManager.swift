//
//  NewsAPIManager.swift
//  Newsly
//
//  Created by tarek ahmed on 03/08/2025.
//

import Foundation

class NewsAPIManager {
    private let session: URLSession
    
    init(session: URLSession =  URLSession(configuration: .ephemeral)) {
        self.session = session
    }
}

extension NewsAPIManager {
    
    func initRequest<T>(with data: any APIRequest, type: T.Type) async throws -> T where T : Decodable {
        
        let urlRequest = try data.createUrlRequest()
        
        let (responseData, response) = try await session.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidServerResponse
        }
        
        let decodedData = try JSONDecoder().decode(T.self, from: responseData)
        return decodedData
    }
}
