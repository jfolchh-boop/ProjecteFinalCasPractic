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
                //Text("Escriu per cercar cançons")
                SearchWelcomeView(message:"Escriu per començar la cerca de videoclips")

            case .loading:
                ProgressView()

            case .loaded(let videos):
                if videos.isEmpty{
                    //Text(AppConstants.videoNotFound)
                    SearchWelcomeView(message:AppConstants.noResults)
                }else{
                    List(videos) { video in
                        NavigationLink(destination: VideoDetailView(video: video)) {
                            VideoRowView(video: video)
                        }
                    }
                }

            case .error(let errorMessage):
                VStack{
                    Text(errorMessage)
                    Button(AppConstants.tryAgain){
                        //print("Reintentant la cerca:", searchText)
                        videoStore.getDataFromAPI(term: searchText)
                    }
                }
                .padding(.horizontal, 24) //poso un padding perque no quedi el text d'error a sang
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
        // Detectar modificacions del text. (Copiat del codi de SongsView) Reiniciarem el cercador quan apreti la x i posarem el state a idle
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
