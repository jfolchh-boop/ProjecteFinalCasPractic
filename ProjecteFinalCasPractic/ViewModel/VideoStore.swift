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
    private var searchTask: Task<Void, Never>? //copio aquest codi de Laia pel cas en que resetejem la cerca pero la petició ja estava llançada
    /*Task: representa la tasca asíncrona.
     Void: la tasca no retorna cap valor.
     Never: la tasca no propaga errors, perquè els gestionem internament amb do-catch.
     ?: permet que inicialment no hi hagi cap tasca.*/
    private(set) var sortOption: SortOption = SortOption.releaseDate

    func resetSearch(){
        /*if let task = searchTask {
         task.cancel()
         }*/
        searchTask?.cancel() //Codi resumit de lo d'adalt amb el ?
        searchTask = nil //Deixem de conservar la referència a la tasca anterior quan restablim la cerca.
        state = APIState.idle
    }
    func setSortOption(_ option: SortOption) {
        sortOption = option

        if case .loaded(let tracks) = state {
            state = .loaded(TrackSorter.sortTracks(tracks, by: option))
        }
    }
    func getDataFromAPI(term: String){
        searchTask?.cancel()
        
        let trimmedText = term.trimmingCharacters(in: .whitespacesAndNewlines)
                guard trimmedText.isEmpty == false else {
                    state = APIState.idle
                    return
                }
        guard let urlString = APIService.buildSearchURL(term: trimmedText, media: "musicVideo", entity: "musicVideo", limit: AppConstants.searchLimit)else{
                    state = APIState.error(AppConstants.invalidURL)
                    return
                }
      
        //test url streing offset - NO FUNCIONA TAMPOC EN MULTIPLES DEL LIMIT -
        //let testURL = urlString + "&country=US&offset=101"
        //print("URL de prova:", testURL)
        
        state = APIState.loading //el movem aqui just abans de crear la task
        searchTask = Task{
            do{
                let tracks = try await APIService.fetchData(stringURL: urlString)
                
                //TEST OFFSET - NO FUNCIONA AMB MULTIPLES DE LIMIT TAMPOC
                //let tracks = try await APIService.fetchData(stringURL: testURL)
                //print("IDs:", tracks.map { $0.id })
                
                
                guard !Task.isCancelled else { //Comprovem si la tasca que està executant (la que arriba aquí) aquest codi ha estat cancel·lada.
                    return
                }
                state = .loaded(TrackSorter.sortTracks(tracks, by: sortOption))
            }catch{
                guard !Task.isCancelled else { return }
                state = .error(error.localizedDescription)
            }
        }
        
    }
}
