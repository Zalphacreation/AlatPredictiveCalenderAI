//
//  UiHeader.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//


import SwiftUI

struct UIHeader: View {
    var showBack: Bool = true
    var onBack: (() -> Void)? = nil
    var onNotifications: (() -> Void)? = nil
    var onProfile: (() -> Void)? = nil
    var notificationCount: Int = 2
    
    @State private var showNotifications = false  // Add this

    var body: some View {
        HStack {
            // Back button
            if showBack {
                Button(action: { onBack?() }) {
                    Image(systemName: "chevron.left")
                        .font(.title3.bold())
                        .foregroundColor(.black)
                        .padding()
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
            } else {
                Circle()
                    .fill(Color.clear)
                    .frame(width: 44, height: 44)
            }

            Spacer()

            // Notification Button
            Button(action: {
                showNotifications = true  // Changed this
                onNotifications?()
            }) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell")
                        .font(.title3)
                        .foregroundColor(Color(red: 0.7, green: 0.1, blue: 0.1))
                        .padding()
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(radius: 4)

                    if notificationCount > 0 {
                        Text("\(notificationCount)")
                            .font(.caption2)
                            .foregroundColor(.white)
                            .padding(4)
                            .background(Color(red: 0.7, green: 0.1, blue: 0.1))
                            .clipShape(Circle())
                            .offset(x: 8, y: -8)
                    }
                }
            }
            .sheet(isPresented: $showNotifications) {  // Add this
                NotificationsView()
            }

            // Profile Button
            Button(action: { onProfile?() }) {
                Text("KB")
                    .font(.system(size: 16, weight: .heavy))
                    .foregroundColor(Color(red: 0.7, green: 0.1, blue: 0.1))
                    .padding()
                    .background(Color.red.opacity(0.3))
                    .clipShape(Circle())
                    .shadow(radius: 4)
            }
        }
        .padding(.horizontal)
    }
}
