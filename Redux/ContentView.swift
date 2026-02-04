//
//  ContentView.swift
//  Redux
//
//  Created by Bartłomiej Białobrzewski on 04/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var store: Store<AppState>
    @State private var isPresented: Bool = false
    
    struct Props {
        let counter: Int
        let onIncrement: () -> Void
        let onDecrement: () -> Void
        let onAdd: (Int) -> Void
    }
    private func map(state: CounterState) -> Props {
        Props(counter: state.counter, onIncrement: {
            store.dispatch(action: IncrementAction())
        }, onDecrement: {
            store.dispatch(action: DecrementAction())
        }, onAdd: {
            store.dispatch(action: AddAction(value: $0))
        })
    }
    
    var body: some View {
        let props = map(state: store.state.counterState)
        
        VStack {
            Spacer()
            Text("\(props.counter)")
                .padding()
            Button("Increment") {
                props.onIncrement()
            }
            Button("Decrement") {
                props.onDecrement()
            }
            Button("Add") {
                props.onAdd(10)
            }
            Spacer()
            
            Button("Add task") {
                isPresented = true
            }
            Spacer()
        }
        .sheet(isPresented: $isPresented, content: {
            Text("Add task view")
        })
    }
}

#Preview {
    let store = Store(reducer: appReducer, state: AppState())
    ContentView()
        .environmentObject(store)
}
