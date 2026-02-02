//
//  ForgotPasswordView.swift
//  Studi
//
//  Created by  Виктория on 29.01.2026.
//

import SwiftUI

struct ForgotPasswordView: View {
    @StateObject var vm = ForgotPasswordViewModel()
    @Binding var path: [Destination]
    @FocusState var isFocused: Bool
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Reset password")
                            .font(.largeTitle)
                            .foregroundStyle(.text)
                        Text("Enter your email & we'll send you a reset link")
                            .font(.caption)
                            .foregroundStyle(.secondaryText)
                    }
                    .padding(.horizontal)
                    Spacer()
                }
                
                VStack {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Your Email")
                            .font(.callout)
                            .foregroundStyle(.secondaryText)
                        CustomTextField(placeholder: "HUWei@gmail.com", text: $vm.email)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                            .focused($isFocused)
                            .onSubmit {
                                isFocused = false
                            }
                    }
                    .padding(.top)
                    .padding(.horizontal)
                    
                    
                    VStack {
                        Button {
                            let result = Validator().checkEmail(vm.email)
                            if result == .isValid {
                                isFocused = false
                                vm.errorMessage = ""
                                vm.resetPassword(for: vm.email)
                            } else {
                                vm.errorMessage = result.emailTitle
                            }
                        } label: {
                            Text("Reset password")
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.accent)
                        .buttonBorderShape(.roundedRectangle(radius: 12))
                        .padding(.top)
                        .padding(.horizontal)
                        
                        HStack {
                            if !vm.errorMessage.isEmpty {
                                Text(vm.errorMessage)
                                    .font(.callout)
                                    .foregroundStyle(.restrict)
                            }
                        }
                        .padding(.top)
                    }
                    
                    HStack {
                        Text("Don't have an account?")
                            .foregroundStyle(.secondaryText)
                            .font(.callout)
                        Button {
                            path.append(Destination.signUp)
                        } label: {
                            Text("Sign Up")
                                .foregroundStyle(.accent)
                                .font(.callout)
                        }
                    }
                    .padding(.top, 25)
                    .padding(.horizontal)
                    
                    Spacer()
                }
                .onTapGesture {
                    isFocused = false
                }
                .padding(.top)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.sheet)
                        .ignoresSafeArea()
                )
                
            }
            .padding(.top, 30)
            .background(.backgroundAuthorization)
            .navigationBarBackButtonHidden(true)
            
            if vm.isLoading {
                LoadingView()
            }
            
            if let error = vm.error {
                ErrorView(error: error) {
                    vm.error = nil
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    ForgotPasswordView(path: $path)
}
