//
//  ThemeBuilderView.swift
//  SwiftCert-Utilities
//
//  Created by Kayden Davis on 3/9/26.
//

import SwiftUI

struct ThemeBuilderView: View {
    
    @State var isDarkMode: Bool = false
    
    var body: some View {
        ZStack {
                    
                    // Background color changes
                    (isDarkMode ? Color.black : Color.white)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 20) {
                        
                        // Status text
                        Text(isDarkMode ? "Dark Mode Enabled" : "Light Mode Enabled")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(isDarkMode ? .white : .black)
                        
                        // Image based on mode
                        Image(systemName: isDarkMode ? "moon.fill" : "sun.max.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 120, height: 120)
                            .foregroundColor(isDarkMode ? .yellow : .orange)
                        
                        // Toggle to change theme
                        Toggle("Enable Dark Mode", isOn: $isDarkMode)
                            .padding()
                            .foregroundColor(isDarkMode ? .white : .black)
                    }
                }
            }
        }

#Preview {
    ThemeBuilderView()
}
