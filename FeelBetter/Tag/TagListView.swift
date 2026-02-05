//
//  TagListView.swift
//  FeelBetter
//
//  Created by Air on 10.02.25.
//

import SwiftUI

struct TagListView: View {
    
    @Environment(\.managedObjectContext) var viewContext
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.title)],
                  animation: .default)
    private var tagList: FetchedResults<Tag>
    
    var body: some View {
        NavigationView {
            VStack {
                List{
                    ForEach(tagList) { tag in
                        let tagColor = Color(red: tag.red, green: tag.green, blue: tag.blue)
                        TagView(title: tag.title ?? "", color: tagColor)
                    }
                    .onDelete(perform: deleteTags)
                }
                .toolbar {
                    ToolbarItem {
                        NavigationLink {
                            CreateTagView()
                        } label: {
                             Image(systemName: "plus")
                                .imageScale(.large)
                        }
                    }
                }
            }
        }
    }
    
    private func deleteTags(offsets: IndexSet) {
        withAnimation {
            offsets.map { tagList[$0] }.forEach(viewContext.delete)
            //TODO: error handler
            _ = PersistenceController.saveViewContext(viewContext)
            
        }
    }
}

struct TagsListView_Previews: PreviewProvider {
    static var previews: some View {
        TagListView()
    }
}
