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
    private var searchTask: Task<Void, Never>?
    /*Task: representa la tasca asíncrona.
     Void: la tasca no retorna cap valor.
     Never: la tasca no propaga errors, perquè els gestionem internament amb do-catch.
     ?: permet que inicialment no hi hagi cap tasca.*/
    private(set) var sortOption: SortOption = SortOption.releaseDate
    
    func getDataFromAPI(term: String){
        searchTask?.cancel() //Cancel·lem la tasca.
        let trimmedText = term.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard trimmedText.isEmpty == false else {
            state = APIState.idle
            return
        }
        state = APIState.loading
        
        guard let urlString = APIService.buildSearchURL(term: trimmedText, media: "music", entity: "song", limit: 10)else{
            state = APIState.error(AppConstants.invalidURL)
            return
        }
              
        searchTask=Task{ //Guardem la tasca per gestionar les peticions asíncrones simultànies
            do{
                let tracks = try await APIService.fetchData(stringURL: urlString)
                guard !Task.isCancelled else { //Comprovem si la tasca que està executant (la que arriba aquí) aquest codi ha estat cancel·lada.
                    return
                }
                state = APIState.loaded(TrackSorter.sortTracks(tracks, by: sortOption))
            }catch{
                guard !Task.isCancelled else {
                    return
                }
                state = APIState.error(error.localizedDescription)
            }
        }
    }
    
    func resetSearch() {
        /*if let task = searchTask {
         task.cancel()
         }*/
        searchTask?.cancel() //Codi resumit de lo d'adalt amb el ?
        searchTask = nil //Deixem de conservar la referència a la tasca anterior quan restablim la cerca.
        state = APIState.idle
    }
    
    func setSortOption(_ option: SortOption) {
        //print(option.rawValue)
        sortOption = option
            if case APIState.loaded(let tracks) = state {
                state = APIState.loaded(TrackSorter.sortTracks(tracks, by: sortOption))
            }
    }
}
