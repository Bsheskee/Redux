//
//  Store.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import Foundation
import Combine

            //defining State here (= provide some state that's of ReduxState)
typealias Reducer<State: ReduxState> = (_ state: State, _ action: Action) -> State

protocol ReduxState { }

//global state
struct AppState: ReduxState {
    var counterState = CounterState()
    var taskState = TaskState()
}
struct CounterState: ReduxState {
    var counter: Int = 0
}
struct TaskState: ReduxState {
    var tasks: [Task] = []
}

protocol Action { }

struct IncrementAction: Action { }
struct DecrementAction: Action { }
struct AddTaskAction: Action {
    let task: Task
}
struct GetMoviesAction: Action {
    let movies: [String]
}
struct AddAction: Action {
    let value: Int
}

// the single source of truth for the state
class Store<StoreState: ReduxState>: ObservableObject {
    
    var reducer: Reducer<StoreState>
    
    @Published var state: StoreState // publish for anyone to subscribe
    
    init(reducer: @escaping Reducer<StoreState>, state: StoreState) {
        self.reducer = reducer
        self.state = state
    }
    // dispatching action means - update the state by reducer (we're calling reducer func and assigning state to it - rebuilding the whole state happens during the action)- change the state when the action happens
    func dispatch(action: Action) {
        state = reducer(state, action)
    }
}



