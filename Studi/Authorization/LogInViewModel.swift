//
//  LogInViewModel.swift
//  Studi
//
//  Created by  Виктория on 29.01.2026.
//

import Foundation
import Combine
import SwiftUI

class LogInViewModel: ObservableObject {
    @Published var logInEmail = ""
    @Published var logInPassword = ""
    @Published var errorMessage = ""
    @Published var showTerms = false
    @Published var termsApplied = true
    @Published var isLoading = false
    @Published var error: APIError?
}
