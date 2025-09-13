//
//  FavoriteButton.swift
//  EstudoAcessibilidade
//
//  Created by Jean Camargo on 13/09/25.
//

import SwiftUI

struct FavoriteButton: View {
    @State private var isFavorite = false

    var body: some View {
        Button(action: {
            isFavorite.toggle()
        }) {
            // A imagem por si só não tem significado semântico.
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.largeTitle)
                .foregroundColor(isFavorite ? .red : .gray)
        }
        // Aqui está a mágica: damos um nome claro e dinâmico ao botão.
        .accessibilityLabel(isFavorite ? "Remover dos Favoritos" : "Adicionar aos Favoritos")
    }
}

#Preview {
    FavoriteButton()
}
