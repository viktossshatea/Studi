//
//  LogInView.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import SwiftUI

struct LogInView: View {
    @StateObject var vm = LogInViewModel()
    @FocusState var isFocused: Bool
    @Binding var path: [Destination]
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Log In")
                            .font(.largeTitle)
                            .foregroundStyle(.text)
                        Text("Enter your details below & log in")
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
                        CustomTextField(placeholder: "HUWei@gmail.com", text: $vm.logInEmail)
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
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Your Password")
                            .font(.callout)
                            .foregroundStyle(.secondaryText)
                        CustomTextField(placeholder: "SketchAppSource_2026", text: $vm.logInPassword, isSecure: true)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .textContentType(.password)
                            .focused($isFocused)
                            .onSubmit {
                                isFocused = false
                            }
                    }
                    .padding(.top)
                    .padding(.horizontal)
                    
                    HStack {
                        Spacer()
                        
                        Button {
                            withTransaction(Transaction(animation: nil)) {
                                path.append(.forgotPassword)
                            }
                        } label: {
                            Text("Forgot password")
                                .font(.callout)
                                .foregroundStyle(.secondaryText)
                        }
                    }
                    .padding(.top)
                    .padding(.horizontal)
                    
                    VStack {
                        Button {
                            let result = Validator().checkEmailPasswordTerms(email: vm.logInEmail, password: vm.logInPassword, terms: vm.termsApplied)
                            if result == "Success" {
                                vm.errorMessage = ""
                                //log in
                                
                                
                                path.append(.home)
                                
                                
                            } else {
                                vm.errorMessage = result
                            }
                        } label: {
                            Text("Log In")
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
                            path.append(.signUp)
                        } label: {
                            Text("Sign Up")
                                .foregroundStyle(.accent)
                                .font(.callout)
                        }
                    }
                    .padding(.top, 25)
                    .padding(.horizontal)
                    
                    VStack {
                        HStack {
                            Rectangle()
                                .frame(height: 0.65 )
                                .foregroundColor(.secondaryText)
                                .padding(.vertical, 8)
                            Text("Or log in with")
                                .font(.callout)
                                .foregroundStyle(.secondaryText)
                            Rectangle()
                                .frame(height: 0.65)
                                .foregroundColor(.secondaryText)
                                .padding(.vertical, 8)
                        }
                        .padding(.horizontal)
                        
                        HStack(spacing: 15) {
                            Button {
                                //log in with google
                            } label: {
                                Image("google")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                            }
                            
                            Button {
                                //log in with facebook
                            } label: {
                                Image("facebook")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                            }
                        }
                        .padding(.top, 10)
                    }
                    .padding(.top, 30)
                    
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.sheet)
                        .ignoresSafeArea()
                )
            }
            .padding(.top)
            .background(.backgroundAuthorization)
            .onTapGesture {
                isFocused = false
            }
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
    LogInView(path: $path)
}
