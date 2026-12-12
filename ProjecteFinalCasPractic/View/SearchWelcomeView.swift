//
//  SearchWelcomeView.swift
//  ProjecteFinalCasPractic
//
//  Created by Laia (user306329) on 12/5/26.
//

import SwiftUI

struct SearchWelcomeView: View {

    let message: String

    // Permet personalitzar el títol segons si estem cercant cançons o videoclips.
    let title: String

    @Environment(\.verticalSizeClass) private var verticalSizeClass //Ens permet saber si l'espai vertical disponible és reduït pq amb landscape en aquesta pantalla alguns elements quedaven tallats.

    private var logo: some View {
        Image("BrandLogo")
            .resizable()
            .scaledToFit()
            .frame(width: 120, height: 120)
            .cornerRadius(25)
    }

    private var welcomeText: some View {
        VStack {
            Text("Onàlia")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(
                    LinearGradient(
                        colors: [
                            Color.accentColor,
                            Color("BrandSecondary")
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )

            // Mostrem el títol que rebem des de la vista corresponent.
            Text(title)
                .font(.title3)
                .fontWeight(.bold)

            Text(message)
                .font(.body)
                .fontWeight(.semibold)
                .foregroundColor(Color("BrandSecondary"))
                .padding()
        }
    }

    var body: some View {
        Group {
            if verticalSizeClass == .compact {
                HStack(spacing: 25) {
                    logo
                    welcomeText
                }
            } else {
                VStack {
                    logo
                    welcomeText
                }
            }
        }
        .padding(15)
        .multilineTextAlignment(.center)
    }
}

#Preview {
    SearchWelcomeView(
        message: AppConstants.welcomeMessage,
        title: AppConstants.videoWelcomeTitle
    )
}
