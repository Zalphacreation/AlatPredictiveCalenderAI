//
//  ShakeEffect.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

import SwiftUI


struct ShakeEffect: GeometryEffect {
    var travelDistance: CGFloat = 10
    var shakes: Int

    var animatableData: CGFloat {
        get { CGFloat(shakes) }
        set { shakes = Int(newValue) }
    }

    func effectValue(size: CGSize) -> ProjectionTransform {
        // Use modulus to cycle through positions
        ProjectionTransform(CGAffineTransform(translationX: sin(CGFloat(shakes) * .pi / 2) * travelDistance, y: 0))
    }
}


