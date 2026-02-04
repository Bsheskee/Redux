//
//  AddTaskView.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject var store: Store<AppState>

    @State private var name: String = ""
    
    struct Props {
        //props
        let task: [Task]
        // dispatch
        var onTaskAdded: (Task) -> ()
    }
    private func map(state: TaskState) -> Props {
        return Props(task: state.tasks, onTaskAdded: { task in
            store.dispatch(action: AddTaskAction(task: task))
        })
    }
    
    var body: some View {
        let props = map(state: store.state.taskState)
        
        VStack {
            TextField("Enter task", text: $name)
                .textFieldStyle(.roundedBorder)
            Button("Add") {
                let task = Task(title: self.name)
                props.onTaskAdded(task)
            }
            List(props.task, id: \.title) { task in
                Text(task.title)
            }
        }
        .padding()
    }
}

#Preview {
    let store = Store(reducer: appReducer, state: AppState())
    AddTaskView().environmentObject(store)
}
