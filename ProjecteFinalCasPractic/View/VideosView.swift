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
                SearchWelcomeView(
                    message: AppConstants.welcomeMessage,
                    title: AppConstants.videoWelcomeTitle
                )

            case .loading:
                ProgressView()

            case .loaded(let videos):
                if videos.isEmpty {
                    SearchWelcomeView(
                        message: AppConstants.noResults,
                        title: AppConstants.videoWelcomeTitle
                    )
                } else {
                    VStack {
                        // Menú d'ordenació dels resultats.
                        HStack {
                            Spacer()

                            Menu {
                                Button(SortOption.title.rawValue) {
                                    videoStore.setSortOption(.title)
                                }

                                Button(SortOption.duration.rawValue) {
                                    videoStore.setSortOption(.duration)
                                }

                                Button(SortOption.releaseDate.rawValue) {
                                    videoStore.setSortOption(.releaseDate)
                                }
                            } label: {
                                HStack {
                                    Text(videoStore.sortOption.rawValue)
                                    Image(systemName: "arrow.up.arrow.down")
                                }
                            }
                        }
                        .padding(.horizontal)

                        // Llista de videoclips i navegació al detall.
                        List(videos) { video in
                            NavigationLink(destination: VideoDetailView(video: video)) {
                                VideoRowView(video: video)
                            }
                        }
                    }
                }

            case .error(let errorMessage):
                VStack {
                    Text(errorMessage)
                        .multilineTextAlignment(.center)

                    Button(AppConstants.tryAgain) {
                        videoStore.getDataFromAPI(term: searchText)
                    }
                }
                // Posem un padding perquè el text d'error no quedi a sang.
                .padding(.horizontal, 24)
            }
        }
        // Mostrar el cercador i vincular el text.
        .searchable(
            text: $searchText,
            placement: .navigationBarDrawer(displayMode: .always),
            prompt: AppConstants.searchPrompt
        )
        // Executar la cerca quan es confirma.
        .onSubmit(of: .search) {
            videoStore.getDataFromAPI(term: searchText)
        }
        // Detectar modificacions del text.
        // Reiniciem el cercador quan es prem la X i tornem a l'estat idle.
        .onChange(of: searchText) {
            if searchText.isEmpty {
                videoStore.resetSearch()
            }
        }
    }
}

#Preview {
    NavigationStack {
        VideosView().environment(VideoStore())
    }
}
