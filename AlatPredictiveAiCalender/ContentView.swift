//
//  ContentView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//
//
//
import SwiftUI

// MARK: - Navigation Router (iOS 14 Compatible)
class NavigationRouter: ObservableObject {
    @Published var currentScreen: Screen = .financialAssistant
    @Published var navigationStack: [Screen] = []
    @Published var showNotifications = false  // Add this for notifications

    enum Screen: Hashable {
        case financialAssistant
        case suggestedTasks
        case allSet(kept: Int, discarded: Int)
        case calendar
        case confirmPayment(paymentInfo: PaymentInfo)
        case pinAuth(paymentInfo: PaymentInfo)
        case paymentSuccess(paymentInfo: PaymentInfo)
    }

    func push(_ screen: Screen) {
        navigationStack.append(currentScreen)
        currentScreen = screen
    }

    func pop() {
        if let previous = navigationStack.popLast() {
            currentScreen = previous
        }
    }

    func popToRoot() {
        navigationStack.removeAll()
        currentScreen = .financialAssistant
    }

    func popToCalendar() {
        if let calendarIndex = navigationStack.firstIndex(where: {
            if case .calendar = $0 { return true }
            return false
        }) {
            navigationStack.removeSubrange((calendarIndex + 1)...)
            currentScreen = .calendar
        } else {
            currentScreen = .calendar
        }
    }
}

struct ContentView: View {
    @StateObject private var router = NavigationRouter()

    var body: some View {
        NavigationView {
            ZStack {
                Color(.white)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    UIHeader(
                        showBack: false,
                        onNotifications: {
                            router.showNotifications = true
                        },
                        onProfile: {},
                        notificationCount: 2
                    )
                    .padding(.top, 16)

                    Spacer().frame(height: 10)  // Reduced from 20

                    // CARD without ScrollView
                    mainCard
                        .padding(.horizontal, 20)

                    Spacer(minLength: 10)  // Added minimum spacing at bottom
                    NavigationLink(
                        destination: destinationView(for: router.currentScreen),
                        isActive: Binding(
                            get: { router.currentScreen != .financialAssistant },
                            set: { if !$0 { router.popToRoot() } }
                        )
                    ) {
                        EmptyView()
                    }
                    .hidden()
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $router.showNotifications) {
                NotificationsView()
                    .environmentObject(router)
            }
        }
        .environmentObject(router)
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

// MARK: - Main Card
//// MARK: - Main Card
extension ContentView {
    var mainCard: some View {
        VStack(alignment: .leading, spacing: 12) {  // Reduced from 16

            HStack {
                Text("New Feature")
                    .font(.system(size: 11, weight: .semibold))  // Reduced from 12
                    .foregroundColor(Color(red: 0.7, green: 0.2, blue: 0.2))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(Color(red: 0.98, green: 0.92, blue: 0.92))
                    )
                Spacer()
            }
            .padding(.bottom, 4)

            VStack(alignment: .leading, spacing: 3) {
                Text("Your Proactive")
                    .font(.system(size: 26, weight: .bold))  // Reduced from 28
                Text("Financial Assistant")
                    .font(.system(size: 26, weight: .bold))  // Reduced from 28
                    .foregroundColor(Color(red: 0.7, green: 0.1, blue: 0.1))
            }
            .padding(.bottom, 6)

            Text("AI.AT now analyzes your past habits to predict upcoming expenses, subscriptions, and savings. Secure your wealth in tabs.")
                .font(.system(size: 14))  // Reduced from 15
                .foregroundColor(.gray)
                .lineSpacing(3)
                .padding(.bottom, 10)

            VStack(spacing: 8) {  // Reduced from 12
                FeatureRow(
                    icon: "doc.text.fill",
                    title: "Smart Predictions",
                    subtitle: "We identify up to 10 key financial tasks for you."
                )
                FeatureRow(
                    icon: "calendar.badge.plus",
                    title: "Keep or Discard",
                    subtitle: "Approve upcoming expenses and recall your calendar."
                )
                FeatureRow(
                    icon: "bell.fill",
                    title: "24-Hour Reminders",
                    subtitle: "Get notified one day and one hour before payment is done."
                )
            }
            .padding(.bottom, 10)

            Button(action: {
                router.push(.suggestedTasks)
            }) {
                Text("Start Prediction")
                    .font(.system(size: 16, weight: .semibold))  // Reduced from 17
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)  // Reduced from 16
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(red: 0.65, green: 0.1, blue: 0.1))
                    )
            }
        }
        .padding(20)  // Reduced from 24

    }
}
// MARK: - Navigation Routing
extension ContentView {
    @ViewBuilder
    func destinationView(for screen: NavigationRouter.Screen) -> some View {
        switch screen {
        case .financialAssistant: EmptyView()
        case .suggestedTasks: SuggestedTaskScreen()
        case .allSet(let kept, let discarded): AllSetScreen(kept: kept, discarded: discarded)
        case .calendar: CalendarScreen()
        case .confirmPayment(let info): ConfirmPaymentView(paymentInfo: info)
        case .pinAuth(let info): PinAuthorizationView(paymentInfo: info)
        case .paymentSuccess(let info): PaymentSuccessView(paymentInfo: info)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
