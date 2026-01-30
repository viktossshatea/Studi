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
    
    enum State {
        case onBoarding
        case authorization
        case main
    }
    
    @Published private(set) var state: State = .onBoarding
}
