//
//  ForgotPasswordViewModel.swift
//  Studi
//
//  Created by  Виктория on 29.01.2026.
//

import Foundation
import Combine

class ForgotPasswordViewModel: ObservableObject {
    @Published var errorMessage = ""
    @Published var email = ""
    
    func resetPassword(for email: String) {
        
    }
}
