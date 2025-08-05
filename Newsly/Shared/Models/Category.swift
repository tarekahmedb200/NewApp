//
//  Category.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import Foundation
import SwiftUI

enum Category: String, CaseIterable {
    case general
    case business
    case entertainment
    case health
    case science
    case sports
    case technology
    
    var systemIcon: String {
        switch self {
        case .general:
            return "globe"
        case .business:
            return "briefcase.fill"
        case .entertainment:
            return "tv.fill"
        case .health:
            return "heart.fill"
        case .science:
            return "flask.fill"
        case .sports:
            return "sportscourt.fill"
        case .technology:
            return "laptopcomputer"
        }
    }
    
    var gradientColors: LinearGradient {
        let opacity: Double = 0.9
        
        switch self {
        case .general:
            return LinearGradient(
                colors: [Color(red: 0.5, green: 0.5, blue: 0.5, opacity: opacity), Color(red: 0.3, green: 0.3, blue: 0.3, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .business:
            // Blue gradient matching the Business card
            return LinearGradient(
                colors: [Color(red: 0.33, green: 0.49, blue: 0.98, opacity: opacity), Color(red: 0.25, green: 0.35, blue: 0.85, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .entertainment:
            // Pink gradient matching the Health card
            return LinearGradient(
                colors: [Color(red: 0.98, green: 0.45, blue: 0.71, opacity: opacity), Color(red: 0.85, green: 0.25, blue: 0.55, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .health:
            // Pink gradient matching the Health card
            return LinearGradient(
                colors: [Color(red: 0.98, green: 0.45, blue: 0.71, opacity: opacity), Color(red: 0.85, green: 0.25, blue: 0.55, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .science:
            // Purple-blue gradient matching the Technology card
            return LinearGradient(
                colors: [Color(red: 0.42, green: 0.35, blue: 0.98, opacity: opacity), Color(red: 0.28, green: 0.20, blue: 0.85, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .sports:
            // Orange-red gradient matching the Sports card
            return LinearGradient(
                colors: [Color(red: 0.98, green: 0.33, blue: 0.25, opacity: opacity), Color(red: 0.85, green: 0.20, blue: 0.15, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .technology:
            // Purple-blue gradient matching the Technology card
            return LinearGradient(
                colors: [Color(red: 0.42, green: 0.35, blue: 0.98, opacity: opacity), Color(red: 0.28, green: 0.20, blue: 0.85, opacity: opacity + 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
}
