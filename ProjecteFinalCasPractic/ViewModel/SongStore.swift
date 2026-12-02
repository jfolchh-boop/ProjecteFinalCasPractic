//
//  SongStore.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 24/11/26.
//

import Observation
import Foundation

@Observable
class SongStore{
    private(set) var state = APIState.idle
    
    func getDataFromAPI(term: String){
        let trimmedText = term.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard trimmedText.isEmpty == false else {
            state = APIState.idle
            return
        }
        state = APIState.loading
        
        /*var components = URLComponents(string: AppConstants.URLItunes)
        components?.queryItems=[
            URLQueryItem(name: "term", value: trimmedText),
            URLQueryItem(name: "media", value: "music"),
            URLQueryItem(name: "entity", value: "song"),
            URLQueryItem(name: "limit", value: "10")
        ]
        guard let urlString = components?.url?.absoluteString else{
            state = APIState.error(AppConstants.invalidURL)
            return
        }*/
        guard let urlString = APIService.buildSearchURL(term: trimmedText, media: "music", entity: "song", limit: 10)else{
            state = APIState.error(AppConstants.invalidURL)
            return
        }
              
        Task{
            do{
                let tracks = try await APIService.fetchData(stringURL: urlString)
                state = .loaded(tracks)
            }catch{
                state = .error(error.localizedDescription)
            }
        }
    }
    
    func resetSearch() {
        state = APIState.idle
    }
}
