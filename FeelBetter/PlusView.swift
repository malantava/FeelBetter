//
//  PlusView.swift
//  FeelBetter
//
//  Created by Air on 12.12.24.
//

import SwiftUI
import Foundation
import CoreData

struct PlusView: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) var viewContext
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.unique)])
    private var fetchedResultsGrades: FetchedResults<Grade>
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.title)])
    private var fetchedResultsTagList: FetchedResults<Tag>
    
    @State var settedDate: Date = Date().dayStart
    @State private var grade: Double?
    @State private var piсkedTag: Tag?
    @State private var isShowingSheet = false
    
    private var numberFormatter: NumberFormatter = {
        var formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter
    }()
    
    var body: some View {
        VStack {
            DatePicker("",
                       selection: $settedDate,
                       displayedComponents: [.date])
                .datePickerStyle(.graphical)
                .padding(.horizontal, 70)
                .offset(y: -40)
                .onChange(of: settedDate) { newValue in
                    let obtainedGrade = obtainGradeByDate(date: newValue)
                    grade = obtainedGrade?.value
                    piсkedTag = obtainedGrade?.tag
                }
            
            VStack {
                Picker("Select tag", selection: $piсkedTag) {
                    ForEach(fetchedResultsTagList) {tag in
                        TagView(title: tag.title ?? "",
                                color: Color(red: tag.red, green: tag.green, blue: tag.blue))
                            .tag(Optional(tag))
                    }
                }
                .padding(.horizontal, 100)
                .pickerStyle(.wheel)
                
                TextField("text", value: $grade,
                          formatter: numberFormatter,
                          prompt: Text("1 - 10"))
                    .keyboardType(.decimalPad)
                    .font(.title)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 70)
                    .onAppear {
                        let obtainedGrade = obtainGradeByDate(date: settedDate)
                        grade = obtainedGrade?.value
                        piсkedTag = obtainedGrade?.tag
                    }
                Button {
                    addGrage(viewContext: viewContext, date: settedDate, value: grade, pickedTag: piсkedTag)
                    
                } label: {
                    Text("Ok")
                        .font(.largeTitle)
                }
                .sheet(isPresented: $isShowingSheet) {
                    VStack {
                        //TODO: error handler
                        Text("Failed to save data")
                            .font(.title)
                            .padding()
                        Button("Dissmiss") {
                            isShowingSheet = false
                        }
                        .font(.title)
                        .padding()
                    }
                }
            }
            .offset(y: -90)
        }
    }
    
    private func addGrage(viewContext: NSManagedObjectContext, date: Date, value: Double?, pickedTag: Tag?) {
        
        guard value ?? 0 < 10 else {
            isShowingSheet = true
            return
        }
        let newGrade = Grade(context: viewContext)
        newGrade.unique = date.dayStart
        newGrade.value = value ?? 0
        newGrade.tag = pickedTag
        do {
            try viewContext.save()
            dismiss()
        } catch {
            isShowingSheet = true
            
        }
    }
    
    private func obtainGradeByDate(date: Date) -> Grade? {
        let firstGrade = fetchedResultsGrades.first { currentGrade in
            currentGrade.unique == date.dayStart
        }
        return firstGrade
    }
}
