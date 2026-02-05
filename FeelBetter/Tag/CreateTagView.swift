//
//  CreateTagView.swift
//  FeelBetter
//
//  Created by Air on 10.02.25.
//

import SwiftUI

struct CreateTagView: View {
    
    @Environment(\.managedObjectContext) var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    @State private var tagTitle = ""
    @State private var tagColor: Color = .white
    
    var body: some View {
        VStack {
            Text("Tag editor")
                .font(.title)
                .fontWeight(.bold)
            
            TextField("Title", text: $tagTitle, prompt: Text("title"))
                .font(.title)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 70)
            
            Spacer()
                .frame(height: 20)
            
            ColorPicker("Select color", selection: $tagColor, supportsOpacity: false)
                .font(.body)
            
            Spacer()
                .frame(height: 40)
            
            Divider()
            
            HStack {
                Text("Preview:")
                Spacer()
                TagView(title: tagTitle, color: tagColor)
            }
            Spacer()
            
            Button {
                addTag(tagTitle, tagColor)
                presentationMode.wrappedValue.dismiss()
            } label: {
                Text("Create tag")
                    .font(.largeTitle)
            }
            Spacer()
        }.padding()
    }
    
    private func addTag(_ title: String, _ color: Color) {
        withAnimation {
            // Save new tag object to Core Data
            let newTag = Tag(context: viewContext)
            newTag.title = title
            newTag.red = color.components.red
            newTag.blue = color.components.blue
            newTag.green = color.components.green
            //TODO: error handler
            _ = PersistenceController.saveViewContext(viewContext)
        }
    }
}

struct CreateTagView_Previews: PreviewProvider {
    static var previews: some View {
        CreateTagView()
    }
}
