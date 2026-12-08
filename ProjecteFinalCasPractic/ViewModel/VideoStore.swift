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
                guard let urlString = APIService.buildSearchURL(term: trimmedText, media: "musicVideo", entity: "musicVideo", limit: 10)else{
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
