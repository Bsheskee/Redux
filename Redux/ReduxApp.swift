//
//  ReduxApp.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import SwiftUI

@main
struct ReduxApp: App {
    var body: some Scene {
        
        let store = Store(reducer: appReducer, state: AppState())
        
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
