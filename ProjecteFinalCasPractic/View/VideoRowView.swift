//
//  VideoRowView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 30/11/26.
//

import SwiftUI

struct VideoRowView: View {
    private let imageSize: CGFloat = 90

    let video: Track

    var body: some View {
        HStack(spacing: 15) {
            if let caratula = video.artworkUrl,
               let url = URL(string: caratula) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: imageSize, height: imageSize)

                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: imageSize, height: imageSize)
                            .clipped()
                            .cornerRadius(10)

                    case .failure:
                        Image(systemName: "video")
                            .resizable()
                            .frame(width: imageSize, height: imageSize)

                    @unknown default:
                        EmptyView()
                    }
                }
            } else {
                Image(systemName: "video")
                    .resizable()
                    .frame(width: imageSize, height: imageSize)
            }

            VStack(alignment: .leading) {
                Text(video.trackName)
                    .font(.headline.bold())

                Text(video.artistName)
                    .font(.subheadline)

                if let milliseconds = video.trackTimeMillis {
                    //Text(TrackFormatter.duration(milliseconds: milliseconds)) //(Josep) aqui  posava etiqueta millieseconds perque la funcio que havia fet jo no tenia el _
                    Text(TrackFormatter.formatTrackTime(milliseconds))
                } else {
                    Text("Temps no obtingut")
                }
            }

            Spacer()
        }
    }
}

#Preview {
   /* VideoRowView(video: Track(
        id: 1,
        trackName: "Bohemian Rhapsody",
        artistName: "Queen",
        primaryGenreName: nil,
        releaseDate: nil,
        collectionName: "A Night at the Opera",
        trackTimeMillis: nil,
        trackPrice: nil,
        currency: nil,
        artworkUrl: nil,
        previewUrl: nil
    ))*/
}
