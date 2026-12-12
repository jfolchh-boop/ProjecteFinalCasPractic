//
//  VideoDetailView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 30/11/26.
//
import AVKit
import SwiftUI

struct VideoDetailView: View {
    let video: Track

    // En horitzontal, l'iphone acostuma a tenir menys espai en alçada.
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    // Fem servir la mateixa portada en les dues disposicions. (pendent de veure si canvio la iamtege a la detail
    private var artworkURL: String? {
        video.artworkUrl?.replacingOccurrences(
            of: AppConstants.artworkThumbnailSizeToken,
            with: AppConstants.artworkDetailSizeToken
        )
    }

    // Ara el mateix reproductor es mostra en una posició diferent segons l'espai disponible.
    @ViewBuilder
    private var playerView: some View {
        if let previewUrl = video.previewUrl {
            if let videoUrl = URL(string: previewUrl) {
                VideoPlayer(player: AVPlayer(url: videoUrl))
                    .aspectRatio(16.0 / 9.0, contentMode: .fit)
            } else {
                Text(AppConstants.invalidURL)
            }
        } else {
            Text(AppConstants.noInfo)
                .font(.subheadline.italic())
        }
    }

    var body: some View {
        ScrollView {
            VStack {
                if verticalSizeClass == .compact {
                    // En horitzontal, el vídeo apareix primer perquè es pugui reproduir de seguida.
                    playerView

                    // La portada petita i els textos comparteixen fila per estalviar alçada.
                    HStack(alignment: .center, spacing: 16) {
                        ArtworkView(
                            artworkUrl: artworkURL,
                            imageSize: AppConstants.rowImageSize
                        )

                        VStack(alignment: .leading, spacing: 4) {
                            Text(video.trackName)
                                .font(.title2.bold())

                            Text(video.artistName)
                                .font(.title3)
                        }
                        .multilineTextAlignment(.leading)

                        Spacer()
                    }
                    .padding(.vertical)
                } else {
                    // En vertical, mantenim la portada gran i els textos centrats.
                    ArtworkView(
                        artworkUrl: artworkURL,
                        imageSize: AppConstants.detailImageSize //ara si afegim detail image aqui
                    )
                    .padding()

                    Text(video.trackName)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)

                    Text(video.artistName)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .padding()

                    playerView
                }

                Divider()

                HStack {
                    Text("Gènere")
                        .font(.headline)

                    Spacer()

                    if let genreName = video.primaryGenreName {
                        Text(genreName)
                            .font(.body)
                            .multilineTextAlignment(.trailing)
                    } else {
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

                    if let release = video.releaseDate,
                       let releaseDate = TrackFormatter.formatReleaseDate(release) {
                        Text(releaseDate)
                            .font(.body)
                    } else {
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

                    if let trackTime = video.trackTimeMillis {
                        Text(TrackFormatter.formatTrackTime(trackTime))
                            .font(.body)
                    } else {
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
   
}
