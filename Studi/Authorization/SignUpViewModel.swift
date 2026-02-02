//
//  SignUpViewModel.swift
//  Studi
//
//  Created by  Виктория on 28.01.2026.
//

import Foundation
import Combine
import SwiftUI

class SignUpViewModel: ObservableObject {
    @Published var logInEmail = ""
    @Published var logInPassword = ""
    @Published var errorMessage = ""
    @Published var showTerms = false
    @Published var termsApplied = false
    @Published var isLoading = false
    @Published var error: APIError?
}
