//
//  CounterReducer.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import Foundation

func counterReducer(_ state: CounterState, _ action: Action) -> CounterState {
    var state = state
    
    switch action {
    case is IncrementAction:
        state.counter += 1
    case is DecrementAction:
        state.counter -= 1
    case let action as AddAction:
        state.counter += action.value
    default:
        break
    }
    return state
}
