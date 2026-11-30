//
//  VideosView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 26/11/26.
//

import SwiftUI

struct VideosView: View {
    @Environment(VideoStore.self) private var videoStore
    @State private var searchText: String = ""

    var body: some View {
        VStack {
            switch videoStore.state {
            case .idle:
                Text("Escriu per cercar videoclips")

            case .loading:
                ProgressView()

            case .loaded(let videos):
                if videos.isEmpty{
                    Text(AppConstants.videoNotFound)
                }else{
                    List(videos) { video in
                        NavigationLink(destination: VideoDetailView(video: video)) {
                            VideoRowView(video: video)
                        }
                    }
                }

            case .error(let errorMessage):
                Text(errorMessage)
            }
        }
        .searchable(
            text: $searchText,
            placement:
                    .navigationBarDrawer(displayMode: .always),
            prompt: AppConstants.promptVideoclip
        )
        .onSubmit(of: .search) {
            videoStore.getDataFromAPI(term: searchText)
        }
    }
}

#Preview {
    NavigationStack {
        VideosView().environment(VideoStore())
    }
}
