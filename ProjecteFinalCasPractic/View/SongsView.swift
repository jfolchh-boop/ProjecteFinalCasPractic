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
            case .loading:
                ProgressView()
            case .loaded(let songs):
                if songs.isEmpty {
                    Text(AppConstants.noResults)
                }else {
                    VStack {
                        HStack {
                            Spacer()
                            
                            Menu {
                                Button(SortOption.title.rawValue) {
                                    songStore.setSortOption(.title)
                                }
                                
                                Button(SortOption.duration.rawValue) {
                                    songStore.setSortOption(.duration)
                                }
                                
                                Button(SortOption.releaseDate.rawValue) {
                                    songStore.setSortOption(.releaseDate)
                                }
                            } label: {
                                HStack {
                                    Text(songStore.sortOption.rawValue)
                                    Image(systemName: "arrow.up.arrow.down")
                                }
                            }
                        }
                        .padding(.horizontal)
                        List(songs){song in
                            NavigationLink(destination: SongDetailView(song: song)) {
                                SongRowView(song: song)
                            }
                        }
                    }
                }
            case .error(let errorMessage):
                VStack {
                    Text(errorMessage)
                    Button(AppConstants.tryAgain){
                        songStore.getDataFromAPI(term: searchText)
                    }
                }
            }
        }
        /*.toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                /*Button {
                    print("Botó premut")
                } label: {
                    Image(systemName: "plus")
                }*/
                Menu {
                    Button(SortOption.title.rawValue) {
                        songStore.setSortOption(SortOption.title)
                        //print("\(SortOption.title.rawValue) seleccionada")
                    }
                    Button(SortOption.duration.rawValue) {
                        songStore.setSortOption(SortOption.duration)
                        //print("\(SortOption.duration.rawValue) seleccionada")
                    }
                    Button(SortOption.releaseDate.rawValue) {
                        songStore.setSortOption(SortOption.releaseDate)
                        //print("\(SortOption.releaseDate .rawValue) seleccionada")
                    }
                } label: {
                    Image(systemName: "arrow.up.arrow.down")
                }
            }
        }*/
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
