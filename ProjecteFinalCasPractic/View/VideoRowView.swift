//
//  VideoRowView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 26/11/26.
//

import SwiftUI

struct VideoRowView: View {
    private let imageSize: CGFloat = AppConstants.rowImageSize //Canvi de la constant

    let video: Track

    var body: some View {
        HStack(spacing: 15) {
            ArtworkView(artworkUrl: video.artworkUrl, imageSize: imageSize)  //Uso la función de Laia en TrackFromatter
           

            VStack(alignment: .leading) {
                Text(video.trackName)
                    .font(.headline.bold())
                    .lineLimit(2) // si no ho poso alguns noms quedaven llarguíssims i desmuntaven l'alçada de les rows. Aixi limitem a 2 linies

                Text(video.artistName)
                    .font(.subheadline)

                if let milliseconds = video.trackTimeMillis {
                    //Text(TrackFormatter.duration(milliseconds: milliseconds)) //(Josep) aqui  posava etiqueta millieseconds perque la funcio que havia fet jo no tenia el _
                    Text(TrackFormatter.formatTrackTime(milliseconds))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                } else {
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
                        .foregroundStyle(.secondary)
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
