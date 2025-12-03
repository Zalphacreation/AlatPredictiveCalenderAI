//
//  EditTaskDetailsView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

import SwiftUI
struct EditTaskDetailsView: View {
    @Environment(\.dismiss) var dismiss
    let primaryRed = Color(red: 188/255, green: 44/255, blue: 44/255)
    
    @State var amount: String
    @State var accountNumber: String
    @State var accountName: String
    @State var notes: String
    
    var onSave: (_ newAmount: String, _ newAccountNumber: String, _ newAccountName: String, _ newNotes: String) -> Void // Added notes to closure
    
    var body: some View {
        VStack(spacing: 20) {
            
            HStack {
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill").font(.title2).foregroundColor(.gray)
                }
            }.padding(.top)
            
            Text("Edit Task Details").font(.title2).bold().padding(.bottom, 10)
            
            ScrollView {
                VStack(spacing: 16) {
                    // Amount Field
                    TaskInputField(label: "Amount", placeholder: "Amount (₦)", text: $amount, keyboardType: .decimalPad)
                    
                    // Account Number Field
                    TaskInputField(label: "Account Number", placeholder: "Account Number", text: $accountNumber, keyboardType: .numberPad)
                    
                    // Account Name Field
                    TaskInputField(label: "Account Name", placeholder: "Account Name", text: $accountName, keyboardType: .default)
                    
                    // Notes Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Notes (Optional)").font(.caption).foregroundColor(.gray)
                        
                        ZStack(alignment: .topLeading) {
                            if notes.isEmpty {
                                Text("Add any notes...")
                                    .foregroundColor(.gray)
                                    .padding(.horizontal, 4)
                                    .padding(.vertical, 8)
                            }
                            
                            TextEditor(text: $notes)
                                .frame(height: 80)
                                .scrollContentBackground(.hidden)
                        }
                        .padding(8).background(Color(UIColor.systemGray6)).cornerRadius(8)
                    }
                }
                .padding(.horizontal)
            }
            
            Spacer()
            
            // Action Buttons
            HStack(spacing: 16) {
                // Cancel Button
                Button(action: { dismiss() }) {
                    Text("Cancel").fontWeight(.bold).frame(maxWidth: .infinity).padding()
                        .background(Color.gray.opacity(0.3)).foregroundColor(.black).cornerRadius(10)
                }
                
                // SAVE CHANGES BUTTON
                Button(action: {
                    onSave(amount, accountNumber, accountName, notes) // Pass all four updated fields
                    dismiss()
                }) {
                    Text("Save Changes").fontWeight(.bold).frame(maxWidth: .infinity).padding()
                        .background(primaryRed).foregroundColor(.white).cornerRadius(10)
                }
            }
            .padding(.horizontal).padding(.bottom, 20)
        }
        .padding(.horizontal)
    }
}

// Helper Component for Input Fields (DRY principle)
private struct TaskInputField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label).font(.caption).foregroundColor(.gray)
            TextField(placeholder, text: $text)
                .padding().background(Color(UIColor.systemGray6)).cornerRadius(8)
                .keyboardType(keyboardType)
        }
    }
}

