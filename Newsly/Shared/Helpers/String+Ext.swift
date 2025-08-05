//
//  String+Ext.swift
//  Newsly
//
//  Created by tarek ahmed on 04/08/2025.
//

import Foundation

extension String {
    func timeAgo() -> String? {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: self) else { return nil }

        let now = Date()
        let interval = now.timeIntervalSince(date)

        let minutes = Int(interval / 60)
        if minutes < 60 {
            return "\(minutes) minute\(minutes == 1 ? "" : "s") ago"
        }

        let hours = Int(interval / 3600)
        if hours < 24 {
            return "\(hours) hour\(hours == 1 ? "" : "s") ago"
        }

        let days = Int(interval / 86400)
        return "\(days) day\(days == 1 ? "" : "s") ago"
    }
}
