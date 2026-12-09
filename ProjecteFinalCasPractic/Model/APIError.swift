//
//  APIError.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 24/11/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decoding(Error)
    case networkError(Error)
    var errorDescription: String? {
        switch self {
        case .invalidURL: 
            return "No s'ha pogut iniciar la cerca. URL incorrecte"
        case .invalidResponse:
            return "El servidor ha retornat una resposta no vàlida."
        case .decoding(let error):
            return "No s'han pogut processar els resultats de la cerca: \(error.localizedDescription)"
        case .networkError(let error):
            return "No s'ha pogut connectar amb el servidor. Comprova la connexió a Internet: \(error.localizedDescription)"
        }
    }
}
