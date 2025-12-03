//
//  AlertCard.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

//import SwiftUI
//
//struct AlertCard: View {  //was used as a reusable component in the CalendarScreen
//    let color: Color
//    let icon: String
//    let iconColor: Color
//    let title: String
//    let message: String
//
//    var body: some View {
//        HStack(alignment: .top, spacing: 16) {
//            Image(systemName: icon)
//                .font(.title2)
//                .foregroundColor(iconColor)
//
//            VStack(alignment: .leading, spacing: 4) {
//                Text(title)
//                    .font(.headline)
//                Text(message)
//                    .font(.subheadline)
//                    .foregroundColor(.secondary)
//            }
//
//            Spacer()
//        }
//        .padding()
//        .background(color)
//        .cornerRadius(12)
//    }
//}

//struct AlertCard_Previews: PreviewProvider {
//    static var previews: some View {
//        AlertCard()
//    }
//}

import SwiftUI
struct AlertCard: View {
    let color: Color
    let icon: String
    let iconColor: Color
    let title: String
    let message: String
    let borderColor: Color  // default border color
    let borderWidth: CGFloat = 2     // default thickness
   
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)
           
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(message)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
           
            Spacer()
        }
        .padding()
        .background(color)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(borderColor, lineWidth: borderWidth) // thick border
        )
    }
}
