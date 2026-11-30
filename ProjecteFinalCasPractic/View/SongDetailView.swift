//
//  SongDetailView.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 11/28/26.
//

import SwiftUI

struct SongDetailView: View {
    let song: Track
    
    var body: some View {
        ScrollView {
            VStack {
                ArtworkView(artworkUrl: song.artworkUrl, imageSize: AppConstants.detailImageSize)
                    .padding()
                Text(song.trackName)
                    .font(.title2.bold())
                Text(song.artistName)
                    .font(.title3)
                    .padding()
                
                Divider()
                HStack {
                    Text("Àlbum")
                        .font(.headline)
                    Spacer()
                    if let collectionName = song.collectionName {
                        Text(collectionName)
                            .font(.body)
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
