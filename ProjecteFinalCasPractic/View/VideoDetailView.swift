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
    
    
    var body: some View {
        ScrollView {
            VStack {
                ArtworkView(
                    artworkUrl: video.artworkUrl?.replacingOccurrences(
                        of: AppConstants.artworkThumbnailSizeToken,
                        with: AppConstants.artworkDetailSizeToken
                    ),
                    imageSize: AppConstants.detailImageSize
                )
                .padding()
                Text(video.trackName)
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)
                Text(video.artistName)
                    .font(.title3)
                    .multilineTextAlignment(.center)
                    .padding()
                if let previewUrl = video.previewUrl {
                    if let videoUrl = URL(string:previewUrl){
                        VideoPlayer(player: AVPlayer(url: videoUrl)).aspectRatio(16.0 / 9.0, contentMode: .fit)
                    }else{
                        Text(AppConstants.invalidURL)
                    }
                    
                }else{
                    Text(AppConstants.noInfo)
                        .font(.subheadline.italic())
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
                    if let release = video.releaseDate,let releaseDate = TrackFormatter.formatReleaseDate(release){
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
                    if let trackTime = video.trackTimeMillis {
                        Text(TrackFormatter.formatTrackTime(trackTime))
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
   /* VideoDetailView(song: Track(id: 1,
                               trackName: "Bohemian Rhapsody",
                               artistName: "Queen",
                               primaryGenreName: nil,
                               releaseDate: nil,
                               collectionName: "A Night at the Opera",
                               trackTimeMillis: nil,
                               trackPrice: nil,
                               currency: nil,
                               artworkUrl: nil,
                               previewUrl: nil))*/
}
