//
//  SuggestedTaskScreen.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//



import SwiftUI

struct SuggestedTaskScreen: View {
    @EnvironmentObject var router: NavigationRouter
    
    @State private var tasks: [TaskItem] = [
        TaskItem(title: "Electricity Bill", amount: 25000, dueDate: "Dec 27", category: "Utilities", match: 92),
        TaskItem(title: "Main Stack Savings", amount: 50000, dueDate: "Dec 25", category: "Savings", match: 88),
        TaskItem(title: "Grocery Refill", amount: 15000, dueDate: "Dec 29", category: "Grocery", match: 81),
        TaskItem(title: "Internet Subscription", amount: 12000, dueDate: "Dec 20", category: "Internet", match: 89)
    ]
    
    @State private var currentIndex = 0
    @State private var keptTasks: [TaskItem] = []
    @State private var discardedTasks: [TaskItem] = []
    @State private var showDiscarded = false
    
    var body: some View {
        ZStack {
            if tasks.isEmpty {
                Text("No tasks available").padding()
            } else if currentIndex < tasks.count {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 20) {
                        // TITLE
                        Text("Suggested Tasks")
                            .font(.largeTitle.bold())
                        Text("Review & customize predictions")
                            .foregroundColor(.secondary)
                        
                        // TOP ROW: 2 of 10 + kept + discarded
                        HStack {
                            Text("\(keptTasks.count + discardedTasks.count) of \(tasks.count)")
                                .font(.subheadline)
                            Spacer()
                            
                            // Kept
                            HStack(spacing: 6) {
                                Circle().fill(Color.green).frame(width: 10, height: 10)
                                Text("Kept: \(keptTasks.count)")
                                    .font(.caption)
                            }
                            
                            Spacer().frame(width: 20)
                            
                            // Discarded
                            Button {
                                showDiscarded = true
                            } label: {
                                HStack(spacing: 6) {
                                    Circle().fill(Color.red).frame(width: 10, height: 10)
                                    Text("Discarded: \(discardedTasks.count)")
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                        }
                        
                        // PROGRESS BAR
                        ProgressView(value: Double(keptTasks.count + discardedTasks.count), total: Double(tasks.count))
                            .accentColor(.red)
                        
                        // MATCH ROW
                        HStack {
                            Text(tasks[currentIndex].title)
                                .font(.caption)
                            Spacer()
                            Text("\(tasks[currentIndex].match)% MATCH")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer().frame(height: 12)
                        
                        // CARD STACK
                        ZStack {
                            if currentIndex < tasks.count {
                                TaskCardView(
                                    task: tasks[currentIndex],
                                    onKeep: animateKeep,
                                    onDiscard: animateDiscard,
                                    onEdit: { print("Edit tapped") }
                                )
                            }
                        }
                        .frame(maxWidth: .infinity)
                        
                        Spacer()
                    }
                    .padding()
                    .sheet(isPresented: $showDiscarded) {
                        DiscardedTasksScreen(
                            discarded: $discardedTasks,
                            restoreAction: restoreTask
                        )
                    }
                }
            } else {
                // Empty view while transitioning
                Color.clear
                    .onAppear {
                        router.push(.allSet(kept: keptTasks.count, discarded: discardedTasks.count))
                    }
            }
            
            // Hidden Navigation Link
            NavigationLink(
                destination: AllSetScreen(kept: keptTasks.count, discarded: discardedTasks.count),
                isActive: Binding(
                    get: {
                        if case .allSet = router.currentScreen {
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
        .navigationBarHidden(true)
    }
    
    // MARK: - Actions
    private func animateKeep() {
        keptTasks.append(tasks[currentIndex])
        moveToNextCard()
    }
    
    private func animateDiscard() {
        discardedTasks.append(tasks[currentIndex])
        moveToNextCard()
    }
    
    private func moveToNextCard() {
        currentIndex += 1
    }
    
    private func restoreTask(_ task: TaskItem) {
        if let index = discardedTasks.firstIndex(where: { $0.id == task.id }) {
            discardedTasks.remove(at: index)
            keptTasks.append(task)
        }
    }
}
