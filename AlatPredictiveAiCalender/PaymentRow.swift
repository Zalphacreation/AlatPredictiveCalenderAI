//
//  PaymentRow.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//



import SwiftUI

struct PaymentRow: View { //was used as a reusable component in the CalendarScreen
    let title: String
    let amount: String
    let date: String
    let status: String
    let statusColor: Color
    let due: String
    let accountNumber: String
    let taskNotes: String
    
    var onPayNow: (() -> Void)?
    
    var onEditSave: ((_ newAmount: String, _ newAccountNumber: String, _ newAccountName: String, _ newNotes: String) -> Void)?
    
    @State private var showEditTask = false
    let primaryRed = Color(red: 0.7, green: 0, blue: 0)

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Rectangle().fill(primaryRed).frame(width: 4)
            Image(systemName: "calendar").font(.system(size: 28)).foregroundColor(primaryRed)

            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.headline)
                Text(date).foregroundColor(.secondary).font(.subheadline)
                Text(due).foregroundColor(.red).font(.footnote)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 6) {
                Text(amount).font(.headline)

                Text(status)
                    .font(.caption).padding(.horizontal, 6).padding(.vertical, 3)
                    .background(statusColor.opacity(0.2)).foregroundColor(statusColor).cornerRadius(6)

                HStack(spacing: 6) {
                    
                    // Edit icon button
                    Button(action: {
                        showEditTask = true
                    }) {
                        Image(systemName: "pencil")
                            .foregroundColor(.gray)
                            .padding(6)
                            .background(Color(.systemGray5))
                            .clipShape(Circle())
                    }
                    
                    // Pay Now button
                    if let onPayNow = onPayNow {
                         Button(action: onPayNow) {
                            Text("Pay Now")
                                .font(.caption).padding(.horizontal, 8).padding(.vertical, 6)
                                .background(primaryRed).foregroundColor(.white).cornerRadius(6)
                        }
                    }
                }
            }
        }
        .padding()
        .cornerRadius(12)
        
        // Modal sheet modifier for the Edit Task Details view
        .sheet(isPresented: $showEditTask) {
             EditTaskDetailsView(
                 // Pass initial values
                 amount: amount.replacingOccurrences(of: "₦", with: "").replacingOccurrences(of: "k", with: "00"),
                 accountNumber: accountNumber,
                 accountName: title,
                 notes: taskNotes,
                 
                 // Pass the onSave closure
                 onSave: { newAmount, newAccountNumber, newAccountName, newNotes in
                     self.onEditSave?(newAmount, newAccountNumber, newAccountName, newNotes)
                 }
             )
             .presentationDetents([.large])
             .presentationDragIndicator(.visible)
        }
    }
}
