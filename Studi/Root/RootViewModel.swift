//
//  RootViewModel.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import Foundation
import Combine
import SwiftUI

final class RootViewModel: ObservableObject {
    @Published var path = [Destination]()
    
    func checkUsersAuthorization(path: inout [Destination]) {
        if UserDefaults.standard.bool(forKey: "haveSeenOnBoarding") {
            path = [.home]
        } else {
            path = [.onBoarding]
        }
    }
}
