//
//  DeleteButton.swift
//  EstudoAcessibilidade
//
//  Created by Jean Camargo on 13/09/25.
//

import SwiftUI

struct DeleteButton: View {
    var body: some View {
        Button("Apagar Conta") {
            // Lógica para apagar a conta
        }
        .foregroundColor(.red)
        // O label já é "Apagar Conta" (inferido do texto do botão).
        // O hint adiciona um aviso crucial.
        .accessibilityLabel("Botão")
        .accessibilityHint("Esta ação não pode ser desfeita.")
    }
}

#Preview {
    DeleteButton()
}
