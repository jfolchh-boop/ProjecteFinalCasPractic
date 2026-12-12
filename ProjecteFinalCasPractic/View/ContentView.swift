//
//  ContentView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 23/11/26.
//
import SwiftUI

struct ContentView: View {
    
    //Afegim preferencies
    @AppStorage("appAppearance") private var appearance = "system"

    private var selectedColorScheme: ColorScheme? {
        switch appearance {
        case "light":
            return .light
        case "dark":
            return .dark
        default:
            return nil
        }
    }
    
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
                    .navigationTitle("Vídeos Musicals")
                    .navigationBarTitleDisplayMode(.inline)
                
            }
            .tabItem {
                Label("Videos Musicals", systemImage: "video")
            }
            NavigationStack {
                //Preferencies
                SettingsView()
            }
            .tabItem {
                Label("Preferències", systemImage: "gearshape")
            }
        }
        .preferredColorScheme(selectedColorScheme) //unifiquem diseseny
        
    }
}

#Preview {
    ContentView()
        .environment(SongStore())
        .environment(VideoStore())
}

