//
//  ContentView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 23/11/26.
//
import SwiftUI

struct ContentView: View {
    
    
    var body: some View {
        TabView {
            //Text("Pantalla principal")
            NavigationStack {
                SongsView()
                    .navigationTitle("Cançons")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("Cançons", systemImage: "music.note.list")
            }
            		
            NavigationStack {
                //Text("Pantalla de perfil")
                VideosView()
                    .navigationTitle("Videos Musicals")
                    .navigationBarTitleDisplayMode(.inline)
                
            }
            .tabItem {
                Label("Vide*os Musicals", systemImage: "video")
            }
        }
        /*
        .padding()
         */
    }
}

#Preview {
    ContentView()
        .environment(SongStore())
        .environment(VideoStore())
}

