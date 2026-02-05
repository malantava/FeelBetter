//
//  ContentView.swift
//  FeelBetter
//
//  Created by Air on 8.12.24.
//

import SwiftUI
import CoreData
import Foundation

struct ContentView: View {
    
    @State private var dateEnd: Date
    @State private var dateStart: Date
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    Button {
                        guard let newDateEnd = Constants.currentCalendar.date(byAdding: .day, value: -7, to: dateEnd),
                              let newDateStart = Constants.currentCalendar.date(byAdding: .day, value: -7, to: dateStart)
                        else { return }
                        
                        dateEnd = newDateEnd
                        dateStart = newDateStart
                    } label: {
                        Image(systemName: "chevron.left").imageScale(.large)
                    }
                    Text(obtainNavigationTitle()).bold().padding()
                    Button {
                        guard let newDateEnd = Constants.currentCalendar.date(byAdding: .day, value: 7, to: dateEnd),
                              let newDateStart = Constants.currentCalendar.date(byAdding: .day, value: 7, to: dateStart)
                        else { return }
                        
                        dateEnd = newDateEnd
                        dateStart = newDateStart
                    } label: {
                        Image(systemName: "chevron.right").imageScale(.large)
                    }
                }
                Spacer()
                LineChartView(dateStart: dateStart, dateEnd: dateEnd)
                    .padding(30)
                
            }
            .gesture(DragGesture(minimumDistance: 10, coordinateSpace: .local)
                        .onEnded({ dragGestureValue in
                switch (dragGestureValue.translation.width) {
                case (...0): print("left")
                case (0...): print("right")
                default:
                    break
                }
            }))
            .toolbar {
                ToolbarItemGroup {
                    HStack {
                        NavigationLink {
                            TagListView()
                        } label: {
                            Text("Tag list")
                        }
                        
                        Spacer()
                        
                        NavigationLink {
                            PlusView()
                        } label: {
                             Image(systemName: "plus").imageScale(.large)
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
        }
    }
    
    init() {
        let dayStart = Date().dayStart
        self._dateEnd = State<Date>(initialValue: dayStart)
        self._dateStart = State<Date>(initialValue: Constants.currentCalendar.date(byAdding: .day, value: -7, to: dayStart) ?? dayStart)
    }
    
    func obtainNavigationTitle() -> String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "d MMM"
        var title = ""
        if let dateStartForTitle = Constants.currentCalendar.date(byAdding: .day, value: 1, to: dateStart) {
            title += dateFormatter.string(from: dateStartForTitle)
        } else {
            title += "..."
        }
        
        return title + " - " + dateFormatter.string(from: dateEnd)
    }
}
