//
//  ConfirmPaymentView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//


import SwiftUI

struct ConfirmPaymentView: View {
    @EnvironmentObject var router: NavigationRouter
    
    let paymentInfo: PaymentInfo
  let accountNumber: String = "0123456789"
    
    let primaryRed = Color(red: 0.7, green: 0, blue: 0)
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                HStack {
                    Image(systemName: "lock.fill").foregroundColor(.white)
                    Text("Confirm Payment").foregroundColor(.white).bold()
                    Spacer()
                    Button(action: {
                        router.pop()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                }
                .padding()
                .background(primaryRed)
                .cornerRadius(10, corners: [.topLeft, .topRight])
                
                VStack(spacing: 12) {
                    HStack {
                        Text("To:").foregroundColor(.gray)
                        Spacer()
                        Text(paymentInfo.title).bold()
                    }
                    HStack {
                        Text("Account:").foregroundColor(.gray)
                        Spacer()
                        Text(accountNumber).bold()
                    }
                    Divider().background(Color.gray.opacity(0.4))
                    HStack {
                        Text("Amount:").foregroundColor(.gray)
                        Spacer()
                        Text(paymentInfo.amount).bold().foregroundColor(primaryRed)
                    }
                }
                .padding()
                .background(Color(UIColor.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                Text("Do you want to make this payment now?")
                    .font(.caption)
                    .foregroundColor(.gray)
                
                HStack(spacing: 16) {
                    Button(action: {
                        router.pop()
                    }) {
                        Text("Cancel")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .foregroundColor(.black)
                            .cornerRadius(10)
                    }
                    Button(action: {
                        router.push(.pinAuth(paymentInfo: paymentInfo))
                    }) {
                        Text("Yes, Proceed")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(primaryRed)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(Color.white)
            
            // Hidden Navigation Link - only responds to router state
            NavigationLink(
                destination: PinAuthorizationView(paymentInfo: getPaymentInfo()),
                isActive: Binding(
                    get: {
                        if case .pinAuth = router.currentScreen {
                            return true
                        }
                        return false
                    },
                    set: { _ in
                        // Do nothing - prevent automatic back navigation
                        // User must explicitly tap back or cancel buttons
                    }
                )
            ) {
                EmptyView()
            }
            .hidden()
        }
        .navigationBarHidden(true)
    }
    
    func getPaymentInfo() -> PaymentInfo {
        if case .pinAuth(let info) = router.currentScreen {
            return info
        }
        return paymentInfo
    }
}
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}
