//
//  TaskCardView.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//
//


import SwiftUI

struct TaskCardView: View {
   
    let task: TaskItem
    let onKeep: () -> Void
    let onDiscard: () -> Void
    let onEdit: () -> Void
   
    var body: some View {
       
        VStack(spacing: 12) {
            
            // ICON WITH LIGHT-RED BACKGROUND
            Image(systemName: "calendar")
                .font(.system(size: 28))
                .foregroundColor(Color(red: 0.7, green: 0, blue: 0))
                .padding(12)
                .background(
                        Rectangle()
                        .fill(Color(red: 0.98, green: 0.92, blue: 0.92)) // soft light red
                )
            
            Text(task.title)
                .font(.title3.bold())
            
            Text("₦\(task.amount)")
                .font(.title.bold())
                .foregroundColor(Color(red: 0.7, green: 0, blue: 0))
            
            // DUE DATE WITH LIGHT GRAY BACKGROUND
            Text("Due: \(task.dueDate)")
                .font(.subheadline)
                .foregroundColor(.black)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color(white: 0.92)) // light gray
                .cornerRadius(8)
            
            Divider().padding(.vertical, 6)
            
            Text("Based on your activity: \"Payday pattern\"")
                .font(.footnote)
                .foregroundColor(.secondary)
            
            // EDIT DETAILS ROW
            Button(action: onEdit) {
                HStack(spacing: 6) {
                    Image(systemName: "pencil")
                        .font(.system(size: 14))
                    Text("Edit Details")
                        .font(.footnote)
                }
                .foregroundColor(Color(red: 0.7, green: 0, blue: 0))
            }
            .padding(.top, 24)
            
            // BUTTONS
            HStack {
                
                // DISCARD
                Button("Discard") {
                    onDiscard()
                }
                .foregroundColor(.black)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(white: 0.92))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.3))
                )
                
                // KEEP
                Button("Keep") {
                    onKeep()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(red: 0.7, green: 0, blue: 0))
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.top, 6)
        }
        .padding()
        //.background(Color(.systemGray6))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1) // card border
        )
    }
}


//
//struct TaskCardView_Previews: PreviewProvider {
//    static var previews: some View {
//        TaskCardView()
//    }
//}
