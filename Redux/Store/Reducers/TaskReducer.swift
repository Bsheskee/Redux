//
//  TaskReducer.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import Foundation

func taskReducer(state: TaskState, action: Action) -> TaskState {
    var state = state

    switch action {
    case let action as AddTaskAction:
        state.tasks.append(action.task)
    default:
        break
    }
    return state
}
