//
//  ForgotPasswordViewModel.swift
//  Studi
//
//  Created by  Виктория on 29.01.2026.
//

import Foundation
import Combine
import SwiftUI

class ForgotPasswordViewModel: ObservableObject {
    @Published var errorMessage = ""
    @Published var email = ""
    @Published var isLoading = false
    @Published var error: APIError?
    
    func resetPassword(for email: String) {
        
    }
}
