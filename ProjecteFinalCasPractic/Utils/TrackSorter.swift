//
//  TrackSorter.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 12/5/26.
//

struct TrackSorter {
    static func sortTracks(_ tracks: [Track], by option: SortOption) -> [Track] {
        switch option {
        case .title:
            return tracks.sorted {
                $0.trackName.lowercased() < $1.trackName.lowercased()
            }
        case .releaseDate:
            return tracks.sorted {
                ($0.releaseDate ?? "") > ($1.releaseDate ?? "")
            }
        case .duration:
            return tracks.sorted {
                ($0.trackTimeMillis ?? Int.max) < ($1.trackTimeMillis ?? Int.max) //Int.max pq les cançons sense durada quedin al final.
            }
        }
    }
}
