//
//  SongRowView.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 11/26/26.
//

import SwiftUI

struct SongRowView: View {
    //private let imageSize: CGFloat = 90
    let song: Track
    
    var body: some View {
        HStack (spacing: 15){
            ArtworkView(artworkUrl: song.artworkUrl, imageSize: 90)
                
            VStack (alignment: .leading){
                //apareix centrat. s'ha de formatar correctament.
                Text(song.trackName)
                    .font(.headline.bold())
                Text(song.artistName)
                    .font(.subheadline)
                if let album=song.collectionName {
                    Text(album)
                        .font(.body)
                }else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                }
            }
            //.padding()
            Spacer()
        }
        //.padding()
        //Spacer()
    }
}

#Preview {
    SongRowView(song: Track(id: 1,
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
