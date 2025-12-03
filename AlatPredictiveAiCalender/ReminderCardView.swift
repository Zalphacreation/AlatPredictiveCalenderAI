//
//  ReminderCardView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//


import SwiftUI

struct ReminderCardView: View {
    @EnvironmentObject var router: NavigationRouter  // Add this
    
    var paymentInfo: PaymentInfo
    var dueText: String
    var tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                ZStack {
                    Circle()
                        .fill(Color.red.opacity(0.15))
                        .frame(width: 34, height: 34)
                    Image(systemName: "calendar")
                        .foregroundColor(Color(red: 0.7, green: 0, blue: 0))
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(paymentInfo.title).font(.headline)
                    Text(paymentInfo.subtitle).font(.caption).foregroundColor(.gray)
                }

                Spacer()

                Text(paymentInfo.amount)
                    .font(.headline)
                    .bold()
            }

            HStack(spacing: 6) {
                Image(systemName: "exclamationmark.circle")
                    .foregroundColor(.red)
                    .font(.caption)
                Text(dueText)
                    .font(.caption)
                    .foregroundColor(.red)
                Spacer()
            }

            Button(action: {
                router.push(.confirmPayment(paymentInfo: paymentInfo))
            }) {
                Text("Make Payment Now")
                    .foregroundColor(.white)
                    .font(.subheadline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 0.7, green: 0, blue: 0))
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(tint)
        .cornerRadius(14)
    }
}
