//
//  OnBoardingView.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import SwiftUI
import Combine

struct OnBoardingView: View {
    @Binding var path: [Destination]
    @StateObject var vm = OnBoardingViewModel()
    @Environment(\.colorScheme) var colorSheme
    
    var body: some View {
        VStack {
            VStack {
                HStack{
                    Spacer()
                    if vm.currentStep.rawValue != 3 {
                        Button {
                            withAnimation(.spring(response: 0.1, dampingFraction: 0.8)) {
                                vm.currentStep = .studyPlan
                            }
                        } label: {
                            Text("Skip")
                                .foregroundStyle(Color.secondaryText)
                                .font(.system(.callout))
                                .padding(.trailing, 50)
                                .padding(.top, 10)
                        }
                    }
                }
                
                
                TabView(selection: $vm.currentStep) {
                    ForEach(OnBoardingViewModel.Steps.allCases) { step in
                        VStack(spacing: 30){
                            Image(step.illustration)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 260, height: 260)
                            Text(step.title)
                                .font(.system(.title))
                                .multilineTextAlignment(.center)
                                .frame(width: 200)
                            Text(step.description)
                                .foregroundStyle(Color.secondaryText)
                                .font(.system(.callout))
                                .multilineTextAlignment(.center)
                                .frame(width: 200)
                        }
                        .tag(step)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .onChange(of: vm.currentStep) { _, newValue in
                    if newValue.rawValue == OnBoardingViewModel.Steps.allCases.count {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            vm.showButtons = true
                        }
                    } else {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            vm.showButtons = false
                        }
                    }
                }
                
                
                if vm.showButtons {
                    HStack {
                        Button{
                            UserDefaults.standard.set(true, forKey: "haveSeenOnBoarding")
                            path.append(.signUp)
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.accent)
                                Text("Sign Up")
                                    .foregroundStyle(.white)
                            }
                        }
                        
                        Button {
                            UserDefaults.standard.set(true, forKey: "haveSeenOnBoarding")
                            path.append(.logIn)
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12).stroke(.accent)
                                    .fill(colorSheme == .dark ? .secondaryElements : .clear)
                                Text("Log In")
                                    .foregroundStyle(colorSheme == .dark ? .white : .accent)
                            }
                        }
                    }
                    .transition(
                        .move(edge: .bottom)
                        .combined(with: .opacity)
                    )
                    .frame(height: 60)
                    .padding(.bottom, 60)
                    .padding(.horizontal, 20)
                }
            }
            
            HStack(spacing: 12) {
                ForEach(OnBoardingViewModel.Steps.allCases) { step in
                    Capsule()
                        .frame(height: 5)
                        .frame(width: vm.currentStep == step ? 35 : 20)
                        .foregroundStyle(vm.currentStep == step ? .accent : .secondaryElements)
                        .animation(.easeInOut(duration: 0.3), value: vm.currentStep)
                }
            }
            .padding(.bottom, 25)
        }
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    OnBoardingView(path: $path)
}
