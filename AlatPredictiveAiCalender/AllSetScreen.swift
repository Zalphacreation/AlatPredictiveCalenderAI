//
//  AllSetScreen.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//
//

import SwiftUI
struct AllSetScreen: View {
    @EnvironmentObject var router: NavigationRouter

    var kept: Int
    var discarded: Int

    var body: some View {
        VStack(spacing: 24) {
            UIHeader(
                showBack: false,
                onNotifications: {},
                onProfile: {},
                notificationCount: 2
            )
            Spacer()

            // ✅ Light green circle with dark green checkmark
            ZStack {
                Circle()
                    .fill(Color(red: 0.85, green: 0.95, blue: 0.80)) // light green
                    .frame(width: 100, height: 100)

                Image(systemName: "checkmark")
                    .font(.system(size: 50, weight: .bold))
                    .foregroundColor(Color(red: 0.25, green: 0.7, blue: 0.3)) // dark green
            }

            Text("All Set!")
                .font(.largeTitle.bold())

            Text("You've reviewed all \(kept + discarded) suggestions")
                .foregroundColor(.secondary)

            HStack(spacing: 40) {
                VStack {
                    Text("\(kept)")
                        .font(.title.bold())
                        .foregroundColor(Color(red: 0.7, green: 0, blue: 0))
                    Text("Kept")
                        .foregroundColor(.secondary)
                }

                Rectangle()
                    .fill(Color.gray.opacity(0.4))
                    .frame(width: 1, height: 50)

                VStack {
                    Text("\(discarded)")
                        .font(.title.bold())
                        .foregroundColor(.gray)
                    Text("Discarded")
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            Button {
                router.push(.calendar)
            } label: {
                Text("View My Calendar")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 0.7, green: 0, blue: 0))
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)

            Spacer(minLength: 40)

            // Navigation Link
            NavigationLink(
                destination: CalendarScreen(),
                isActive: Binding(
                    get: {
                        if case .calendar = router.currentScreen {
                            return true
                        }
                        return false
                    },
                    set: { _ in }
                )
            ) {
                EmptyView()
            }
            .hidden()
        }
        .padding()
        .navigationBarBackButtonHidden(true)
    }
}
//import SwiftUI
//
//struct AllSetScreen: View {
//    @EnvironmentObject var router: NavigationRouter
//
//    var kept: Int
//    var discarded: Int
//
//    var body: some View {
//        VStack(spacing: 24) {
//            UIHeader(
//                showBack: false,
//                onNotifications: {},
//                onProfile: {},
//                notificationCount: 2
//            )
//            Spacer()
//
//            ZStack {
//                Circle()
//                    .fill(Color(red: 0.85, green: 0.95, blue: 0.80))
//                    .frame(width: 100, height: 100)
//
//                Image(systemName: "checkmark")
//                    .font(.system(size: 50, weight: .bold))
//                    .foregroundColor(Color(red: 0.25, green: 0.7, blue: 0.3))
//            }
//
//            Text("All Set!")
//                .font(.largeTitle.bold())
//
//            Text("You've reviewed all \(kept + discarded) suggestions")
//                .foregroundColor(.secondary)
//
//            HStack(spacing: 40) {
//                VStack {
//                    Text("\(kept)")
//                        .font(.title.bold())
//                        .foregroundColor(Color(red: 0.7, green: 0, blue: 0))
//                    Text("Kept")
//                        .foregroundColor(.secondary)
//                }
//
//                Rectangle()
//                    .fill(Color.gray.opacity(0.4))
//                    .frame(width: 1, height: 50)
//
//                VStack {
//                    Text("\(discarded)")
//                        .font(.title.bold())
//                        .foregroundColor(.gray)
//                    Text("Discarded")
//                        .foregroundColor(.secondary)
//                }
//            }
//
//            Spacer()
//
//            Button {
//                router.push(.calendar)
//            } label: {
//                Text("View My Calendar")
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color(red: 0.7, green: 0, blue: 0))
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//            }
//            .padding(.horizontal)
//
//            Spacer(minLength: 40)
//        }
//        .padding()
//        .navigationBarBackButtonHidden(true)
//    }
//}
