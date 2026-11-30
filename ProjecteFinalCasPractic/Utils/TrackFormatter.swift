//
//  TrackFormatter.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 11/28/26.
//

import Foundation

struct TrackFormatter {
    
    static func formatReleaseDate(_ release: String) -> String? {
        // ISO8601DateFormatter() converteix una cadena ISO 8601 en un objecte Date
        if let date = ISO8601DateFormatter().date(from: release) { //Es gestiona l'optional per si la conversio falla.
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            formatter.timeZone = TimeZone(secondsFromGMT: 0)

            return formatter.string(from: date)
        } else {
            return nil
        }
    }
    
    static func formatTrackTime(_ milliseconds: Int) -> String {
        let totalSeconds = milliseconds / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60

        return String(format: "%02d:%02d", minutes, seconds)
    }
}
