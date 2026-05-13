//
//  CustomToolBar.swift
//  ToolbarHeaderScroll
//
//  Created by Nguyen Trong Thach on 13/5/26.
//

import SwiftUI

extension View {
    @ViewBuilder
    func customToolBar<Leading: View,Trailing: View, PrimaryAction: View>(
        isPrimaryActionVisible: Bool,
        title: String?,
        subtitle: String?,
        @ViewBuilder leading: @escaping () -> Leading,
        @ViewBuilder trailing: @escaping () -> Trailing,
        @ViewBuilder primaryAction: @escaping () -> PrimaryAction,
    ) -> some View {
        self
            .modifier(
                CustomToolBarModifier(
                    isPrimaryActionVisible: isPrimaryActionVisible,
                    title: title,
                    subtitle: subtitle,
                    leading: leading,
                    trailing: trailing,
                    primaryAction: primaryAction
                )
            )
    }
}

fileprivate struct CustomToolBarModifier<Leading: View,Trailing: View, PrimaryAction: View>: ViewModifier {
    var isPrimaryActionVisible: Bool
    var title: String?
    var subtitle: String?
    @ViewBuilder var leading: Leading
    @ViewBuilder var trailing: Trailing
    @ViewBuilder var primaryAction: PrimaryAction
    
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    leading
                }
                
                ToolbarItem(placement: .title) {
                    Text(emptyLargeString)
                        .overlay(alignment: .leading) {
                            VStack(alignment: .leading, spacing: 2) {
                                if let title {
                                    Text(title)
                                        .font(.callout)
                                        .fontWeight(.semibold)
                                        .transition(.offset(y: 10).combined(with: AnyTransition(.blurReplace)))
                                }
                                if let subtitle {
                                    Text(subtitle)
                                        .font(.caption2)
                                        .foregroundStyle(.gray)
                                        .contentTransition(.numericText())
                                        .transition(.blurReplace)
                                }
                            }
                            .animation(.easeInOut(duration: 0.25), value: title)
                            .animation(.easeInOut(duration: 0.25), value: subtitle)
                        }
                        .lineLimit(1)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    trailing
                }
                
                if isPrimaryActionVisible {
                    ToolbarItem(placement: .topBarTrailing) {
                        primaryAction
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden()
            .animation(.bouncy(duration: 0.3, extraBounce: 0), value: isPrimaryActionVisible)
    }
    
    private var emptyLargeString: String {
        String(repeating: " ", count: 50)
    }
}

#Preview {
    ContentView()
}
