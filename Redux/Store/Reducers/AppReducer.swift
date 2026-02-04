//
//  AppReducer.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import Foundation


// reducer changes the state (takes the current state, returns a brand new state)
//this is root state, containing slice states(mwhen multiple reducers)
func appReducer(_ state: AppState, _ action: Action) -> AppState {
    var state = state
    state.counterState = counterReducer(state.counterState, action)
    state.taskState = taskReducer(state: state.taskState, action: action)
    return state
}
/*
 func reducer(_ state: State, _ action: Action) -> State {
     var state = state
     switch action {
     case is IncrementAction:
         state.counter += 1
     case is DecrementAction:
         state.counter -= 1
     case let action as AddAction:
         state.counter += action.value
         case let action as GetMoviesAction:
         state.movies = action.movies
     default:
         break
     }
     return state
 }
 */
