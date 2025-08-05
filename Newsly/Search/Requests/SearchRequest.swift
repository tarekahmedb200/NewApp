//
//  SearchRequest.swift
//  Newsly
//
//  Created by tarek ahmed on 05/08/2025.
//

import Foundation

enum SearchRequest: APIRequest {
   
    case getLiveNews(search:String,category:Category,limit: Int , offset: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .getLiveNews:
            return "/v1/news"
        }
    }
    
    var requestType: RequestType {
        return .GET
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .getLiveNews(let search,category: let category, let limit , let offset):
            params["categories"] = category.rawValue
            params["limit"] = "\(limit)"
            params["offset"] =  "\(offset)"
            params["access_key"] =  "\(APIConstants.apiKey)"
            if !search.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                params["keywords"] =  search
            }
        }
        return params
    }
    
}
