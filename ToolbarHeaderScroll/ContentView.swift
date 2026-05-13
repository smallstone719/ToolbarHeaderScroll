//
//  ContentView.swift
//  ToolbarHeaderScroll
//  https://www.youtube.com/watch?v=_h5S15Umk0Y
//  Created by Nguyen Trong Thach on 13/5/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isPrimaryActionVisible: Bool = false
    @State private var title: String?
    @State private var subtitle: String?
    @State private var safeArea: EdgeInsets = .init()
    @State private var activeSubtitleIndex: Int?
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 15) {
                    HeaderView()
                    
                    CenterDummyView()
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Nearby Events")
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        ForEach(sampleEvents.indices, id: \.self) { index in
                            EventsOnDay(index)
                        }
                    }
                    .padding(.bottom, 500)
                }
                .padding(15)
            }
            .customToolBar(
                isPrimaryActionVisible: isPrimaryActionVisible,
                title: title,
                subtitle: subtitle) {
                    Button("Back", systemImage: "chevron.left") {
                        isPrimaryActionVisible.toggle()
                    }
                } trailing: {
                    HStack(spacing: 15) {
                        Button("Search", systemImage: "magnifyingglass") {
                            
                        }
                        Button("Options", systemImage: "ellipsis") {
                            
                        }
                    }
                    .padding(.horizontal, 4)
                } primaryAction: {
                    Button("Add", systemImage: "plus") {
                        
                    }
                    .tint(.orange)
                    .buttonStyle(.glassProminent)
                }
            
        }
        .onGeometryChange(for: EdgeInsets.self) {
            $0.safeAreaInsets
        } action: { newValue in
            safeArea = newValue
        }
        .onChange(of: activeSubtitleIndex) { oldValue, newValue in
            if let newValue {
                subtitle = sampleEvents[newValue]
            } else {
                subtitle = nil
            }
        }
    }
    
    @ViewBuilder
    func HeaderView() -> some View {
        VStack(alignment: .leading, spacing: 15) {
            Image(systemName: "swift")
                .font(.system(size: 40))
                .foregroundStyle(.orange)
                .padding(15)
                .background(.orange.tertiary, in: .circle)
                .padding(.bottom, 5)
            
            Text("Swift/SwiftUI")
                .font(.title.bold())
                .onGeometryChange(for: Bool.self) {
                    let height = $0.size.height
                    let offset = $0.frame(in: .global).minY
                    return -offset > height
                } action: { newValue in
                    title = newValue ? "Swift/SwiftUI" : nil
                }

            
            Text("**123** Events  **5.6K** Subscribers")
                .font(.callout)
            
            Text("In this video, I’ll demonstrate how to recreate the toolbar header scroll animation effect from Luma's App using SwiftUI")
                .font(.callout)
                .lineLimit(5)
            
            Button("Subscribe") {
                
            }
            .buttonStyle(.glassProminent)
            .buttonSizing(.flexible)
            .frame(maxWidth: 140)
            .tint(.orange)
            .onGeometryChange(for: Bool.self) {
                let height = $0.size.height
                let offset = $0.frame(in: .global).minY
                return -offset > height
            } action: { newValue in
                isPrimaryActionVisible = newValue
            }
        }
        .padding(.bottom, 15)
        .overlay(alignment: .bottom) {
            Divider()
                .padding(.horizontal, -15)
        }
    }
    @ViewBuilder
    func CenterDummyView() -> some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("Popular Events")
                    .font(.title3)
                    .fontWeight(.semibold)
                Image(systemName: "chevron.right")
                    .foregroundStyle(.gray)
            }
             RoundedRectangle(cornerRadius: 30)
                .foregroundStyle(.gray.tertiary)
                .frame(height: 220)
                .padding(.top, 10)
                .padding(.bottom, 20)
                .overlay(alignment: .bottom) {
                    Divider()
                        .padding(.horizontal, -15)
                }
        }
    }
    
    @ViewBuilder
    func EventsOnDay(_ index: Int) -> some View{
        let title: String = sampleEvents[index]
        VStack(alignment: .leading, spacing: 15) {
            Text(title)
                .animation(.smooth(duration: 0.3, extraBounce: 0), body: { content in
                    content.scaleEffect(activeSubtitleIndex == index ? 0.01 : 1, anchor: .top)
                })
                .onGeometryChange(for: Bool.self) {
                    let offset = $0.frame(in: .global).minY
                    return -offset > 30
                } action: { newValue in
                    let previousIndex = index - 1
                    activeSubtitleIndex = newValue ? index : (previousIndex < 0 ? nil : previousIndex)
                }
            ForEach(1...5, id: \.self) { _ in
                HStack(spacing: 10) {
                    RoundedRectangle(cornerRadius: 10)
                        .frame(width: 100, height: 100)
                    VStack(alignment: .leading, spacing: 10) {
                        RoundedRectangle(cornerRadius: 5)
                            .frame(width: 250, height: 25)
                        RoundedRectangle(cornerRadius: 5)
                            .frame(height: 25)
                        RoundedRectangle(cornerRadius: 1)
                            .frame(width: 150, height: 25)
                    }
                }
                .foregroundStyle(.gray.tertiary)
                
                Divider()
            }
        }
    }
    
    var sampleEvents: [String] {
        ["Tomorrow / Thurday", "Feb 12 / Friday"]
    }
}

#Preview {
    ContentView()
}
