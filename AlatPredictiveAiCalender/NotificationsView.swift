//
//  NotificationsView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//
//
//import SwiftUI
//
//struct NotificationsView: View {
//
//    let remindersDueToday: [PaymentInfo] = [
//        PaymentInfo(title: "Netflix Subscription", subtitle: "Netflix Inc", amount: "₦4,500"),
//        PaymentInfo(title: "DSTV Premium", subtitle: "Multichoice Nigeria", amount: "₦29,500"),
//        PaymentInfo(title: "Rent Payment", subtitle: "Johnson Properties Ltd", amount: "₦150,500")
//    ]
//
//    let upcomingReminders: [PaymentInfo] = [
//        PaymentInfo(title: "Water Bill Payment", subtitle: "Lagos Water Corporation", amount: "₦12,500")
//    ]
//
//    var body: some View {
//        NavigationStack {
//            VStack(spacing: 0) {
//                // Header
//                VStack(alignment: .leading, spacing: 4) {
//                    HStack {
//                        Image(systemName: "bell")
//                            .foregroundColor(.white)
//                        Text("Notifications")
//                            .foregroundColor(.white)
//                            .font(.headline)
//                        Spacer()
//                        Image(systemName: "xmark.circle.fill")
//                            .foregroundColor(.white)
//                            .font(.title2)
//                    }
//                    Text("7 pending reminders")
//                        .font(.subheadline)
//                        .foregroundColor(.white.opacity(0.9))
//                }
//                .padding()
//                .frame(maxWidth: .infinity)
//                .background(Color(red: 0.7, green: 0, blue: 0))
//
//                ScrollView(showsIndicators: false) {
//                    VStack(alignment: .leading, spacing: 24) {
//                        // Due Today Section
//                        HStack(spacing: 8) {
//                            Image(systemName: "info.circle")
//                                .foregroundColor(.red)
//                            Text("Due Today")
//                                .font(.headline)
//                            Text("\(remindersDueToday.count)")
//                                .font(.caption)
//                                .padding(.vertical, 2)
//                                .padding(.horizontal, 8)
//                                .background(Color.red.opacity(0.15))
//                                .foregroundColor(.red)
//                                .cornerRadius(10)
//                            Spacer()
//                        }
//                        .padding(.horizontal)
//
//                        VStack(spacing: 16) {
//                            ForEach(remindersDueToday, id: \.title) { reminder in
//                                ReminderCardView(
//                                    paymentInfo: reminder,
//                                    dueText: "Due today",
//                                    tint: Color(red: 1, green: 0.84, blue: 0.86)
//                                )
//                            }
//                        }
//                        .padding(.horizontal)
//
//                        // Upcoming Section
//                        HStack(spacing: 8) {
//                            Image(systemName: "clock")
//                                .foregroundColor(.yellow)
//                            Text("Upcoming (24hrs)")
//                                .font(.headline)
//                            Spacer()
//                        }
//                        .padding(.horizontal)
//
//                        VStack(spacing: 16) {
//                            ForEach(upcomingReminders, id: \.title) { reminder in
//                                ReminderCardView(
//                                    paymentInfo: reminder,
//                                    dueText: "Due in 21 hours",
//                                    tint: Color(red: 1, green: 0.95, blue: 0.75)
//                                )
//                            }
//                        }
//                        .padding(.horizontal)
//                    }
//                    .padding(.top, 20)
//                }
//            }
//            .navigationBarHidden(true)
//        }
//    }
//}
//
//struct NotificationsView_Previews: PreviewProvider {
//    static var previews: some View {
//        NotificationsView()
//    }
//}
//

import SwiftUI

struct NotificationsView: View {
    @EnvironmentObject var router: NavigationRouter
    @Environment(\.presentationMode) var presentationMode

    let remindersDueToday: [PaymentInfo] = [
        PaymentInfo(title: "Netflix Subscription", subtitle: "Netflix Inc", amount: "₦4,500"),
        PaymentInfo(title: "DSTV Premium", subtitle: "Multichoice Nigeria", amount: "₦29,500"),
        PaymentInfo(title: "Rent Payment", subtitle: "Johnson Properties Ltd", amount: "₦150,500")
    ]

    let upcomingReminders: [PaymentInfo] = [
        PaymentInfo(title: "Water Bill Payment", subtitle: "Lagos Water Corporation", amount: "₦12,500")
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Image(systemName: "bell")
                        .foregroundColor(.white)
                    Text("Notifications")
                        .foregroundColor(.white)
                        .font(.headline)
                    Spacer()
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                }
                Text("7 pending reminders")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(red: 0.7, green: 0, blue: 0))

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    // Due Today Section
                    HStack(spacing: 8) {
                        Image(systemName: "info.circle")
                            .foregroundColor(.red)
                        Text("Due Today")
                            .font(.headline)
                        Text("\(remindersDueToday.count)")
                            .font(.caption)
                            .padding(.vertical, 2)
                            .padding(.horizontal, 8)
                            .background(Color.red.opacity(0.15))
                            .foregroundColor(.red)
                            .cornerRadius(10)
                        Spacer()
                    }
                    .padding(.horizontal)

                    VStack(spacing: 16) {
                        ForEach(remindersDueToday, id: \.title) { reminder in
                            ReminderCardView(
                                paymentInfo: reminder,
                                dueText: "Due today",
                                tint: Color(red: 1, green: 0.84, blue: 0.86)
                            )
                        }
                    }
                    .padding(.horizontal)

                    // Upcoming Section
                    HStack(spacing: 8) {
                        Image(systemName: "clock")
                            .foregroundColor(.yellow)
                        Text("Upcoming (24hrs)")
                            .font(.headline)
                        Spacer()
                    }
                    .padding(.horizontal)

                    VStack(spacing: 16) {
                        ForEach(upcomingReminders, id: \.title) { reminder in
                            ReminderCardView(
                                paymentInfo: reminder,
                                dueText: "Due in 21 hours",
                                tint: Color(red: 1, green: 0.95, blue: 0.75)
                            )
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top, 20)
            }
        }
        .navigationBarHidden(true)
    }
}
