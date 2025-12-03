//
//  FeatureRow.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

import SwiftUI


// FeatureRow component
struct FeatureRow: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(Color(red: 0.7, green: 0, blue: 0)) // Icon color
                .padding()  // Padding around the icon to give some space inside the rectangle
                .background(Color(red: 1.0, green: 0.8, blue: 0.8)) // Light red color
                .clipShape(RoundedRectangle(cornerRadius: 8)) // Rounded corners for the rectangle
                .frame(width: 40, height: 40) // Set frame for both width and height to make it square

            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding()

    }
}
struct FeatureRow_Previews: PreviewProvider {
    static var previews: some View {
        FeatureRow(icon: "house", title: "leg", subtitle: "ball")
    }
}
