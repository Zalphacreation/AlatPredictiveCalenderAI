//
//  DiscardedTasksScreen.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 02/12/2025.
//



import SwiftUI

struct DiscardedTasksScreen: View {

    @Binding var discarded: [TaskItem]
    var restoreAction: (TaskItem) -> Void

    var body: some View {
        VStack(alignment: .leading) {

            Text("Discarded Tasks")
                .font(.largeTitle.bold())
                .padding(.bottom)

            if discarded.isEmpty {
                Spacer()
                Text("No discarded tasks.")
                    .font(.title3)
                    .foregroundColor(.secondary)
                Spacer()
            } else {
                List {
                    ForEach(discarded) { task in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(task.title)
                                    .font(.headline)
                                Text("₦\(task.amount)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Button("Restore") {
                                restoreAction(task)
                            }
                            .padding(6)
                            .background(Color.green.opacity(0.2))
                            .cornerRadius(8)
                        }
                    }
                }
            }
        }
        .padding()
        .navigationTitle("Discarded")
    }
}

//struct DiscardedTasksScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        DiscardedTasksScreen()
//    }
//}
