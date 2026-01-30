//
//  TermsAndConditionsSheet.swift
//  Studi
//
//  Created by  Виктория on 28.01.2026.
//

import SwiftUI

struct TermsAndConditionsSheet: View {
    var body: some View {
        ZStack {
            Color.backgroundAuthorization.opacity(0.7)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 10) {
                    Text("Terms and Conditions")
                        .font(.title)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                    Text("Effective Date: \(Date().formatted())")
                        .font(.caption)
                        .foregroundStyle(.secondaryText)
                    Text("   Welcome to Studi! By accessing or using our mobile application and services (the “App”), you agree to be bound by these Terms and Conditions (“Terms”). Please read them carefully. If you do not agree with these Terms, you may not use the App.")
                        .font(.callout)
                        .foregroundStyle(.text)
                    
                    Text("1. Eligibility")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   You must be at least 13 years old (or the minimum age required in your country) to use the App. \n   By using the App, you represent and warrant that you meet this requirement.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("2. Account Registration")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   To access certain features, you must create an account. \n   You agree to provide accurate, current, and complete information during registration. \n   You are responsible for maintaining the confidentiality of your account credentials and for all activity that occurs under your account.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("3. Use of the App")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .padding(.top, 20)
                    Text("   You may use the App only for lawful purposes. \n   You agree not to: \n      • Violate any applicable laws or regulations. \n      • Interfere with or disrupt the App or servers. \n      • Attempt to gain unauthorized access to any part of the App. \n      • Copy, modify, or distribute content from the App without permission.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("4. Content")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   The App provides educational courses, materials, and content (\"Content\"). \n   All Content is the intellectual property of Studi or its licensors. \n   You may use the Content for personal, non-commercial purposes only. \n   You may not reproduce, distribute, modify, or create derivative works of the Content without our prior written consent.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("5. Payment and Subscriptions")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   Some courses may require payment or a subscription. \n   By subscribing or purchasing a course, you agree to pay all applicable fees. \n   All payments are non-refundable unless otherwise stated. \n   We reserve the right to change subscription fees, but you will be notified before any changes take effect.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("6. Cancellation and Termination")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   You may cancel your subscription at any time via your account settings. \n   We reserve the right to suspend or terminate your account if you violate these Terms.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("7. Intellectual Property")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   All trademarks, logos, and service marks displayed on the App are the property of Studi or its licensors. \n   Nothing in these Terms grants you any rights to use our intellectual property without prior written permission.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("8. Disclaimers")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   The App and Content are provided “as is” and “as available.” \n   We do not guarantee the accuracy, completeness, or effectiveness of any Content. \n   Your use of the App is at your own risk.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("9. Limitation of Liability")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   To the maximum extent permitted by law, Studi shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of the App. \n   Our total liability to you for any claims related to the App is limited to the amount you paid, if any, to use the App.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("10. Privacy")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   Your use of the App is also governed by our Privacy Policy, which can be found [here/linked].")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("11. Changes to Terms")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   We may modify these Terms at any time. Updated Terms will be posted on the App with the effective date. \n   Your continued use of the App after changes constitutes your acceptance of the updated Terms.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("12. Governing Law")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   These Terms are governed by and construed in accordance with the laws of [Your Country/State], without regard to its conflict of law principles.")
                        .font(.body)
                        .foregroundStyle(.text)
                    
                    Text("13. Contact Us")
                        .font(.title2)
                        .foregroundStyle(.text)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    Text("   If you have any questions about these Terms, please contact us at: \n      Email: petrosyanvikusha@gmail.com")
                        .tint(.accentColor)
                        .font(.body)
                        .foregroundStyle(.text)
                    
                }
                .padding(20)
            }
        }
    }
}

#Preview {
    TermsAndConditionsSheet()
}
