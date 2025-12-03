//
//  CalenderScreen.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//


import SwiftUI

struct CalendarScreen: View {
    @EnvironmentObject var router: NavigationRouter

    @State private var showMonthGrid = false
    @State private var netflixPaymentInfo = PaymentInfo(title: "Netflix Subscription", subtitle: "Netflix inc", amount: "₦3,500")
    @State private var netflixAccountNumber = "0123456789"
    @State private var netflixNotes: String = "Automatic monthly payment"

    let monthDays = Array(1...31).map { String($0) }
    let miniDays = ["21","22","23","24","25","26","27"]
    let weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    let today = "24"
    let primaryRed = Color(red: 188/255, green: 44/255, blue: 44/255)

    func handleEditSave(newAmount: String, newAccountNumber: String, newAccountName: String, newNotes: String) {
        self.netflixPaymentInfo = PaymentInfo(
            title: newAccountName,
            subtitle: netflixPaymentInfo.subtitle,
            amount: "₦\(newAmount)"
        )
        self.netflixAccountNumber = newAccountNumber
        self.netflixNotes = newNotes
    }

    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 24) {
                    UIHeader(
                        showBack: true,
                        onBack: {
                            router.pop()
                        },
                        onNotifications: {},
                        onProfile: {}
                    )

                    HStack {
                        Text("December 2025").font(.largeTitle.bold())
                        Spacer()
                        Button(action: {
                            withAnimation(.easeInOut) {
                                showMonthGrid.toggle()
                            }
                        }) {
                            Image(systemName: showMonthGrid ? "chevron.up" : "chevron.down")
                                .foregroundColor(primaryRed)
                                .font(.title2)
                        }
                    }

                    Text("8 tasks scheduled").foregroundColor(.secondary)

                    if showMonthGrid {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 12) {
                            ForEach(monthDays, id: \.self) { day in
                                Text(day)
                                    .frame(maxWidth: .infinity, minHeight: 40)
                                    .background(day == today ? primaryRed : Color.clear)
                                    .foregroundColor(day == today ? .white : .primary)
                                    .cornerRadius(8)
                            }
                        }.padding(.top, 8)
                    } else {
                        HStack(spacing: 16) {
                            ForEach(miniDays.indices, id: \.self) { index in
                                VStack(spacing: 4) {
                                    Text(weekDays[index]).font(.caption).foregroundColor(.secondary)
                                    Text(miniDays[index]).font(.headline)
                                        .frame(width: 32, height: 32)
                                        .background(miniDays[index] == today ? primaryRed : Color.clear)
                                        .foregroundColor(miniDays[index] == today ? .white : .primary)
                                        .clipShape(Circle())
                                    Circle()
                                        .fill(miniDays[index] == today ? primaryRed : Color.clear)
                                        .frame(width: 6, height: 6)
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }.padding(.top, 8)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 16)

                ScrollView(.vertical, showsIndicators: true) {
                    VStack(alignment: .leading, spacing: 24) {
                        VStack(spacing: 12) {
                            AlertCard(color: Color.red.opacity(0.15), icon: "exclamationmark.circle.fill", iconColor: .red, title: "Due Today - Action Required", message: "3 payments due today. Tap to proceed with transaction", borderColor: .red )
                            AlertCard(color: Color.yellow.opacity(0.2), icon: "clock.fill", iconColor: .yellow, title: "Upcoming in 24 Hours", message: "3 payments due soon. We'll remind you!", borderColor: .yellow)
                            AlertCard(color: Color.green.opacity(0.2), icon: "checkmark.seal.fill", iconColor: .green, title: "Calendar Updated Successfully", message: "8 out of 10 suggestions added. Reminders set for 24hrs before due dates.", borderColor: .green)
                        }

                        Text("Upcoming Payments").font(.title3.bold()).padding(.top, 8)

                        VStack(spacing: 16) {
                            PaymentRow(
                                title: netflixPaymentInfo.title,
                                amount: netflixPaymentInfo.amount,
                                date: "Tue, Nov 25",
                                status: "ACTIVE",
                                statusColor: .green,
                                due: "Due today",
                                accountNumber: netflixAccountNumber,
                                taskNotes: netflixNotes,
                                onPayNow: {
                                    router.push(.confirmPayment(paymentInfo: netflixPaymentInfo))
                                },
                                onEditSave: handleEditSave
                            )

                            PaymentRow(
                                title: "DSTV Premium",
                                amount: "₦40.5k",
                                date: "Tue, Nov 25",
                                status: "ACTIVE",
                                statusColor: .green,
                                due: "Due today",
                                accountNumber: "9876543210",
                                taskNotes: "",
                                onPayNow: {
                                    router.push(.confirmPayment(paymentInfo: PaymentInfo(title: "DSTV Premium", subtitle: "DSTV", amount: "₦40.5k")))
                                },
                                onEditSave: handleEditSave
                            )

                            PaymentRow(
                                title: "Spotify Subscription",
                                amount: "₦1.5k",
                                date: "Wed, Nov 26",
                                status: "ACTIVE",
                                statusColor: .green,
                                due: "Due tomorrow",
                                accountNumber: "1122334455",
                                taskNotes: "",
                                onPayNow: {
                                    router.push(.confirmPayment(paymentInfo: PaymentInfo(title: "Spotify Subscription", subtitle: "Spotify", amount: "₦1.5k")))
                                },
                                onEditSave: handleEditSave
                            )
                        }
                        .padding(.vertical, 4)

                        Spacer(minLength: 50)
                    }
                    .padding(.horizontal)
                    .padding(.top, 24)
                }
            }

            // Hidden Navigation Link
            NavigationLink(
                destination: ConfirmPaymentView(paymentInfo: getPaymentInfo()),
                isActive: Binding(
                    get: {
                        if case .confirmPayment = router.currentScreen {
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

    func getPaymentInfo() -> PaymentInfo {
        if case .confirmPayment(let info) = router.currentScreen {
            return info
        }
        return netflixPaymentInfo
    }
}
