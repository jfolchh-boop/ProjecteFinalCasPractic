//
//  SongsView.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 11/25/26.
//

import SwiftUI

struct SongsView: View {
    @Environment(SongStore.self) private var songStore
    @State private var searchText: String = ""
    
    var body: some View {
        VStack {
            switch(songStore.state){
            case .idle:
                Text("Escriu per cercar cançons")
                /*Button("Escriu per cercar cançons"){
                    songStore.getDataFromAPI(term: searchText)
                }*/
            case .loading:
                ProgressView()
            case .loaded(let songs):
                List(songs){song in
                    NavigationLink(destination: SongDetailView(song: song)) {
                        SongRowView(song: song)
                    }
                }
            case .error(let errorMessage):
                Text(errorMessage)
            }
        }
        // Mostrar el cercador i vincular el text.
        .searchable(text: $searchText,
                    placement:.navigationBarDrawer(displayMode: .always),
                    prompt: AppConstants.promptSong)
        // Executar la cerca quan es confirma.
        .onSubmit(of: .search) {
            songStore.getDataFromAPI(term: searchText)
        }
        // Detectar modificacions del text.
        .onChange(of: searchText) {
            if searchText.isEmpty {
                songStore.resetSearch()
            }
        }
    }
}

#Preview {
    NavigationStack {
        SongsView().environment(SongStore())
    }
}
