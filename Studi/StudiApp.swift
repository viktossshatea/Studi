//
//  StudiApp.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import SwiftUI

@main
struct StudiApp: App {
    @StateObject private var onBoardingVM = OnBoardingViewModel()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(onBoardingVM)
        }
    }
}
