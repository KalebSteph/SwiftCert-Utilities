//
//  ThemeBuilderView.swift
//  SwiftCert-Utilities
//
//  Created by Kayden Davis on 3/9/26.
//

import SwiftUI

struct ThemeBuilderView: View {
    
    @State private var isDarkMode = false
    
    var body: some View {
        ZStack{
                    
                    // This changes the background color on toggle
                    (isDarkMode ? Color.black : Color.white)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 20) {
                        
                        // This changes the text to make it say if its light or dark mode
                        Text(isDarkMode ? "Dark Mode Enabled" : "Light Mode Enabled")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(isDarkMode ? .white : .black)
                        
                        // Changes the image from the sun to the moon
                        Image( isDarkMode ? "customMoon" : "customSun")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 120, height: 120)
                            .foregroundColor(isDarkMode ? .yellow : .orange)
                        
                        
                       ThemeSettingView(isDarkMode: $isDarkMode)
                    }
                }
       
            }
        }

#Preview {
    ThemeBuilderView()
}
