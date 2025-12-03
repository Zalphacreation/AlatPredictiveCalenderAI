//
//  PaymentSuccessAnimatedView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

import SwiftUI

struct PaymentSuccessView: View {
    @EnvironmentObject var router: NavigationRouter
    
    var paymentInfo: PaymentInfo?
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
//            Image(systemName: "checkmark.circle.fill")
//                .font(.system(size: 50))
         ZStack {
            // Circle with light green fill
            Circle()
                .fill(Color(red: 0.85, green: 0.95, blue: 0.80)) // light green
                .frame(width: 100, height: 100)
            
            // Checkmark icon inside the circle
            Image(systemName: "checkmark")
                .font(.system(size: 40, weight: .bold))  // Larger size for better visibility
                .foregroundColor(Color(red: 0.25, green: 0.7, blue: 0.3)) // dark green
        }

            Text("Payment Made Successful!")
                .font(.title.bold())
            
//            Text("Your payment for \(paymentInfo?.title ?? "your bill") has been processed.")
            Text("\(paymentInfo?.amount ?? "your amount") for \(paymentInfo?.title ?? "your bill") has been processed.")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
        //    Spacer()
            
            Button(action: {
                // Go back to Calendar screen
                router.popToCalendar()
            }) {
                Text("Done")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            
        
        }
        .padding()
        .navigationBarHidden(true)
    }
}
struct PaymentSuccessView_Previews: PreviewProvider {
    static var previews: some View {
        PaymentSuccessView()
    }
}
