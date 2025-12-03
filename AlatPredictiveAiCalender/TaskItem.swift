//
//  TaskItem.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

import SwiftUI

struct TaskItem: Identifiable {
    let id = UUID()
    let title: String
    let amount: Int
    let dueDate: String
    let category: String
    let match: Int
}


//struct TaskItem_Previews: PreviewProvider {
//    static var previews: some View {
//        TaskItem()
//    }
//}
