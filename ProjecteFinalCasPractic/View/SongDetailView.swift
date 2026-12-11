//
//  SongDetailView.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 11/28/26.
//

import SwiftUI

struct SongDetailView: View {
    let song: Track
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    private var artwork: some View {
        ArtworkView(
            artworkUrl: song.artworkUrl?.replacingOccurrences(
                of: AppConstants.artworkThumbnailSizeToken,
                with: AppConstants.artworkDetailSizeToken
            ),
            imageSize: AppConstants.detailImageSize
        )
        .padding()
    }
    
    private var header: some View {
        VStack {
            Text(song.trackName)
                .font(.title2.bold())
                .multilineTextAlignment(.center)
            
            Text(song.artistName)
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding()
        }
    }
    
    private var details: some View {
        VStack {
            Divider()
            HStack {
                Text("Àlbum")
                    .font(.headline)
                Spacer()
                if let collectionName = song.collectionName {
                    Text(collectionName)
                        .font(.body)
                        .multilineTextAlignment(.trailing)
                }else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                }
            }
            .padding()
            Divider()
            HStack {
                Text("Gènere")
                    .font(.headline)  
                Spacer()
                if let genreName = song.primaryGenreName {
                    Text(genreName)
                        .font(.body)
                        .multilineTextAlignment(.trailing)
                }else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                }
            }
            .padding()
            Divider()
            HStack {
                Text("Llançament")
                    .font(.headline)
                Spacer()
                if let release = song.releaseDate,let releaseDate = TrackFormatter.formatReleaseDate(release){
                    Text(releaseDate)
                        .font(.body)
                }else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                }
            }
            .padding()
            Divider()
            HStack {
                Text("Durada")
                    .font(.headline)
                Spacer()
                if let trackTime = song.trackTimeMillis {
                    Text(TrackFormatter.formatTrackTime(trackTime))
                        .font(.body)
                }else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                }
            }
            .padding()
            Divider()
            HStack {
                Text("Preu")
                    .font(.headline)
                Spacer()
                if let trackPrice = song.trackPrice {
                    Text("\(trackPrice, specifier: "%.2f") \(song.currency ?? "")")
                        .font(.body)
                }else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                }
            }
            .padding()
            Divider()
        }
        .padding()
    }
    
    
    var body: some View {
        ScrollView {
            Group {
                if verticalSizeClass == .compact {
                    HStack(alignment: .top, spacing: 20) {
                        artwork
                        
                        VStack {
                            header
                            details
                        }
                    }
                } else {
                    VStack {
                        artwork
                        header
                        details
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Detalls")
        .navigationBarTitleDisplayMode(.inline)
    }
}



#Preview {
    SongDetailView(song: Track(id: 1,
                               trackName: "Bohemian Rhapsody",
                               artistName: "Queen",
                               primaryGenreName: nil,
                               releaseDate: nil,
                               collectionName: "A Night at the Opera",
                               trackTimeMillis: nil,
                               trackPrice: nil,
                               currency: nil,
                               artworkUrl: nil,
                               previewUrl: nil))
}
