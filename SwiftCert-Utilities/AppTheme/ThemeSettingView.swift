//
//  ThemeSettingView.swift
//  SwiftCert-Utilities
//
//  Created by Kayden Davis on 3/9/26.
//

import SwiftUI

struct ThemeSettingView: View {
    
    @Binding var isDarkMode: Bool
    
    var body: some View {
        
        //This is the child view that toggles the color changes
        Toggle("Enable Dark Mode", isOn: $isDarkMode)
            .padding()
            .foregroundColor(isDarkMode ? .white : .black)
    }
}

#Preview {
    ThemeSettingView(isDarkMode: .constant(true))
}
