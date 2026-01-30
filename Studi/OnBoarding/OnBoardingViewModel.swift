//
//  OnBoardingViewModel.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import Foundation
import Combine
import SwiftUI

class OnBoardingViewModel: ObservableObject {
    
    enum Steps: Int, Identifiable, CaseIterable {
        
        case trialCourses = 1
        case quickLearning = 2
        case studyPlan = 3
        
        var title: String {
            switch self {
            case .trialCourses:
                return "Numerous free trial courses"
            case .quickLearning:
                return "Quick and easy learning"
            case .studyPlan:
                return "Create your own study plan"
            }
        }
        
        var description: String {
            switch self {
            case .trialCourses:
                return "Free courses for you to find your way to learning"
            case .quickLearning:
                return "Easy and fast learning at any time to help you improve various skills"
            case .studyPlan:
                return "Study according to the study plan, make study more motivated"
            }
        }
        
        var illustration: String {
            switch self {
            case .trialCourses:
                return "trialCourses"
            case .quickLearning:
                return "quickLearning"
            case .studyPlan:
                return "studyPlan"
            }
        }
        
        var id: Self { self }
    }
    
    @Published var currentStep: Steps = .trialCourses
    @Published var showButtons = false
}
