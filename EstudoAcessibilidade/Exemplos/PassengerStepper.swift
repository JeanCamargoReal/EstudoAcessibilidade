//
//  PassengerStepper.swift
//  EstudoAcessibilidade
//
//  Created by Jean Camargo on 13/09/25.
//

import SwiftUI

struct PassengerStepper: View {
    @State private var passengerCount = 1

    var body: some View {
        HStack {
            Button(action: { passengerCount -= 1 }) { Image(systemName: "minus") }
            Button(action: { passengerCount += 1 }) { Image(systemName: "plus") }

            // Este Text é o nosso "Value" visual
            Text("\(passengerCount) passageiro(s)")
        }
        // Para a acessibilidade, combinamos tudo em um único elemento...
        .accessibilityElement(children: .combine)
        // ...damos um nome geral...
        .accessibilityLabel("Seletor de Passageiros")
        // ...e, mais importante, fornecemos o estado atual.
        .accessibilityValue("\(passengerCount) passageiro(s)")
        // Também podemos adicionar uma ação para o VoiceOver.
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment:
                passengerCount += 1
            case .decrement:
                passengerCount -= 1
            @unknown default:
                break
            }
        }
    }
}

#Preview {
    PassengerStepper()
}
