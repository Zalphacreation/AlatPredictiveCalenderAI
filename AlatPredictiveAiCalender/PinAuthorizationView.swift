//
//  PinAuthorizationView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//
//

import SwiftUI

struct PinAuthorizationView: View {
    @EnvironmentObject var router: NavigationRouter

    var paymentInfo: PaymentInfo

    @State private var pin: [String] = Array(repeating: "", count: 4)
    @State private var wrongPinShake = false

    let primaryRed = Color(red: 188/255, green: 44/255, blue: 44/255)

    var body: some View {
        ZStack {
            VStack(spacing: 24) {
                Spacer().frame(height: 20)

                HStack {
                    Button(action: {
                        router.pop()
                    }) {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 40, height: 40)
                            .overlay(
                                Image(systemName: "chevron.left")
                                    .foregroundColor(.black)
                                    .font(.headline)
                            )
                    }
                    Spacer()
                }
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.white)
                            Text("Enter Your PIN")
                                .font(.headline)
                                .foregroundColor(.white)
                            Spacer()
                            Button(action: {
                                router.pop()
                            }) {
                                Image(systemName: "xmark")
                                    .foregroundColor(.white)
                                    .padding(8)
                                    .background(Color(red: 0.7, green: 0.1, blue: 0.1))
                                    .clipShape(Circle())
                            }
                        }
                        Text("Authorize this transaction")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .padding()
                    .background(primaryRed)

                    Spacer().frame(height: 50)

                    VStack(spacing: 16) {
                        HStack {
                            Text("Amount")
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(paymentInfo.amount)
                                .foregroundColor(primaryRed)
                                .font(.title3.bold())
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)

                        Text("Transaction PIN")
                            .foregroundColor(.secondary)
                            .font(.subheadline)

                        HStack(spacing: 16) {
                            ForEach(0..<4) { i in
                                PinFieldView(
                                    text: $pin[i],
                                    isFocused: pin[i].isEmpty && (i == 0 || !pin[i-1].isEmpty),
                                    primaryRed: primaryRed
                                )
                                .onChange(of: pin[i]) { newValue in
                                    if newValue.count > 1 {
                                        pin[i] = String(newValue.prefix(1))
                                    }
                                }
                            }
                        }
                        .modifier(ShakeEffect(shakes: wrongPinShake ? 2 : 0))

                        Text("Demo: Use PIN \"1234\" to authorize")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(14)
                }
                .padding(.horizontal)

//                Spacer()

                Button(action: handleConfirm) {
                    Text("Confirm Payment")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.7, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                Spacer()
            }

            NavigationLink(
                destination: PaymentSuccessView(paymentInfo: paymentInfo),
                isActive: Binding(
                    get: {
                        if case .paymentSuccess = router.currentScreen {
                            return true
                        }
                        return false
                    },
                    set: { _ in
                        // Do nothing - prevent automatic back navigation
                    }
                )
            ) {
                EmptyView()
            }
            .hidden()
        }
        .navigationBarHidden(true)
    }

    func handleConfirm() {
        let haptics = UINotificationFeedbackGenerator()
        if pin.joined() == "1234" {
            haptics.notificationOccurred(.success)
            router.push(.paymentSuccess(paymentInfo: paymentInfo))
        } else {
            wrongPinShake = true
            haptics.notificationOccurred(.error)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                wrongPinShake = false
                pin = Array(repeating: "", count: 4)
            }
        }
    }
}

struct PinFieldView: View {
    @Binding var text: String
    let isFocused: Bool
    let primaryRed: Color

    var body: some View {
        SecureField("", text: $text)
            .keyboardType(.numberPad)
            .multilineTextAlignment(.center)
            .font(.largeTitle.bold())
            .foregroundColor(.clear)
            .frame(width: 55, height: 55)
            .overlay(
                ZStack {
                    if !text.isEmpty {
                        Circle()
                            .fill(Color.black)
                            .frame(width: 14, height: 14)
                    }
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(isFocused ? primaryRed : Color.black.opacity(0.8), lineWidth: isFocused ? 3 : 1)
                }
            )
    }
}

struct PinAuthorizationView_Previews: PreviewProvider {
    static var previews: some View {
        // Example of previewing PinAuthorizationView
        PinAuthorizationView(paymentInfo: PaymentInfo(title: "Netflix Subscription", subtitle: "Netflix Inc.", amount: "₦3,500"))
            .environmentObject(NavigationRouter()) // Provide an environment object if needed
            .previewLayout(.sizeThatFits) // Adjusts the layout to fit the view in the canvas
            .padding() // Add some padding for spacing
            .background(Color.gray.opacity(0.1)) // Set background color if necessary
    }
}
