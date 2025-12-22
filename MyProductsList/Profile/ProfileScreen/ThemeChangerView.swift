//
//  ThemeChangerView.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/11/25.
//

import Foundation
import SwiftUI


struct ThemeChangerView:View{
    
    var scheme:ColorScheme
    
    @Namespace private var animation
    
    @State private var circleOffset:CGSize = .zero
    
    @AppStorage("userTheme") private var userTheme:Theme = .light
    
    init(scheme: ColorScheme) {
        self.scheme = scheme
        let isDark = scheme == .dark
        self._circleOffset = .init(initialValue: CGSize(width: isDark ? 30 : 150, height: isDark ? -25 : 150))
    }
    
    
    var body:some View
    {
        VStack(spacing: 15)
        {
            if userTheme == .light
            {
                Circle()
                    .fill(Color.yellow.gradient)
                    .frame(width: 150,height: 150)
                    .mask
                {
                    Rectangle()
                        .overlay {
                            Circle()
                                .offset(circleOffset)
                                .blendMode(.destinationOut)
                        }
                }
            } else {
                Circle()
                    .fill(userTheme.color(scheme).gradient)
                    .frame(width: 150,height: 150)
                    .mask
                {
                    Rectangle()
                        .overlay {
                            Circle()
                                .offset(circleOffset)
                                .blendMode(.destinationOut)
                        }
                }
            }
            
            Text("Choose a style")
                .font(.system(size: 25, weight: .bold))
            
            HStack(spacing: 0)
            {
                ForEach(Theme.allCases, id: \.rawValue) { theme in
                    Text(theme.rawValue)
                        .padding(.vertical, 10)
                        .frame(width: 100)
                        .background {
                            ZStack{
                                if userTheme == theme
                                {
                                    Capsule()
                                        .fill(Color.primary.opacity(0.1))
                                        .matchedGeometryEffect(id: "ACTIVETAB", in: animation)
                                }
                                
                            }
                            .animation(.snappy, value:userTheme)
                            
                        }
                        .contentShape(.rect)
                        .onTapGesture {
                            userTheme = theme
                        }
                }
            }
            .padding(3)
            .background(.primary.opacity(0.1))
            .cornerRadius(20)
        }
        .frame(maxWidth: .infinity,maxHeight: .infinity)
        .frame(height: 410)
        .onChange(of: scheme, initial: false) { _, newvalue in
            let isDark = newvalue == .dark
            withAnimation(.bouncy)
            {
                circleOffset = CGSize(width: isDark ? 30 : 150, height: isDark ? -25 : 150)
            }
        }

    }
    
}

enum Theme:String,CaseIterable
{
    case light = "Light"
    case dark = "Dark"
    
    func color(_ scheme: ColorScheme) -> Color
    {
        switch self
        {
        case .light:
            return Color.white
        case .dark:
            return Color(red: 58 / 255.0, green: 59 / 255.0, blue: 94 / 255.0)
        }
    }
    
    var colorScheme:ColorScheme? {
        switch self
        {
        case .dark:
            return .dark
        case .light:
            return .light
        }
    }
}
