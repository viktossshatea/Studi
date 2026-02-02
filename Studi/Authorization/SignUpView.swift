//
//  SignUpView.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import SwiftUI

struct SignUpView: View {
    @StateObject var vm = SignUpViewModel()
    @FocusState var isFocused: Bool
    @Binding var path: [Destination]
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Sign Up")
                            .font(.largeTitle)
                            .foregroundStyle(.text)
                        Text("Enter your details below & free sign up")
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
                        CustomTextField(placeholder: "SketchAppDesign_2026", text: $vm.logInPassword, isSecure: true)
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
                    
                    VStack {
                        Button {
                            let result = Validator().checkEmailPasswordTerms(email: vm.logInEmail, password: vm.logInPassword, terms: vm.termsApplied)
                            if result == "Success" {
                                vm.errorMessage = ""
                                isFocused = false
                                //create account
                            } else {
                                vm.errorMessage = result
                            }
                        } label: {
                            Text("Create an account")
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
                        
                        HStack(spacing: 15) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(.clear)
                                    .stroke(.secondaryText)
                                    .frame(width: 30, height: 30)
                                
                                Button {
                                    vm.termsApplied.toggle()
                                } label: {
                                    Image(systemName: "checkmark")
                                        .foregroundStyle(vm.termsApplied ? .accent : .secondaryElements.opacity(0.3))
                                }
                            }
                            
                            Button {
                                vm.showTerms = true
                            } label: {
                                Text("By creating an account you have to agree with our terms & conditions.")
                                    .multilineTextAlignment(.leading)
                                    .foregroundStyle(.secondaryText)
                            }
                        }
                        .padding(.top)
                        .padding(.horizontal)
                    }
                    
                    HStack {
                        Button {
                            path.append(.logIn)
                        } label: {
                            Text("Already have an account?")
                                .font(.callout)
                                .foregroundStyle(.secondaryText)
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 30)
                    .padding(.horizontal)
                    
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
            .sheet(isPresented: $vm.showTerms) {
                TermsAndConditionsSheet()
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
    SignUpView(path: $path)
}
