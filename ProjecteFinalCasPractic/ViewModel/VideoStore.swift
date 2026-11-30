//
//  VideoStore.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 30/11/26.
//

import Observation
import Foundation

@Observable
class VideoStore{
    private(set) var state = APIState.idle
    func getDataFromAPI(term: String){
        state = APIState.loading
        let trimmedText = term.trimmingCharacters(in: .whitespacesAndNewlines)
                guard trimmedText.isEmpty == false else {
                    state = APIState.error(AppConstants.noPrompt)
                    return
                }
                /*guard let userId = Int(trimmedText) else {
                    state = APIState.error("Invalid userId")
                    return
                }*/
                var components = URLComponents(string: AppConstants.URLItunes)
                components?.queryItems=[
                    URLQueryItem(name: "term", value: "\(trimmedText)"),
                    URLQueryItem(name: "media", value: "musicVideo"),
                    URLQueryItem(name: "entity", value: "musicVideo"),
                    URLQueryItem(name: "limit", value: "10")
                ]
                guard let urlString = components?.url?.absoluteString else{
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
}
