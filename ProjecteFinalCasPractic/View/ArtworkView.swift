//
//  ArtworkView.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 11/28/26.
//

import SwiftUI

struct ArtworkView: View {
    let artworkUrl: String?
    let imageSize: CGFloat
    
    var body: some View {
        if let caratula=artworkUrl, //Revisa que artworkUrl no sigui nil.
           let url = URL(string: caratula){ //Comprova que artworkUrl es pugui convertir en URL
            AsyncImage(url: url){ phase in
                //SwiftUI ens proporciona un tipus anomenat AsyncImagePhase que ens permet saber en quin estat es troba la càrrega de la imatge.
                //Aquest tipus és un enum amb tres casos: .empty, .success(Image) i .failure.
                //El paràmetre phase és de tipus AsyncImagePhase.
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width:imageSize, height:imageSize)

                case .success(let image):
                    image
                        .resizable() //Permet redimensionar la imatge.
                        .scaledToFill() //Omple l'espai disponible mantenint les proporcions, encara que sobresurti.
                        .frame(width:imageSize, height:imageSize) //Defineix les dimensions del marc.
                        .clipped() //Retalla la part de la imatge que sobresurt del marc.
                        .cornerRadius(AppConstants.imageCornerRadius) //Arrodoneix les cantonades.

                case .failure:
                    Image(systemName: "photo")
                        .resizable()
                        .frame(width:imageSize, height:imageSize)

                @unknown default:
                    //Ens permet gestionar possibles casos nous que Apple pugui incorporar en futures versions de SwiftUI.
                    EmptyView()
                }
            }
        }else {
            Image(systemName: "photo")
                .resizable()
                .frame(width:imageSize, height:imageSize)
        }
    }
}

#Preview {
    ArtworkView(artworkUrl: "", imageSize: AppConstants.rowImageSize)
}
