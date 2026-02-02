//
//  AdsView.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import SwiftUI

struct AdsView: View {
    @Binding var path: [Destination]
    
    var body: some View {
        VStack {
            ScrollView(.horizontal) {
                HStack {
                    Group {
                        HStack {
                            VStack(spacing: 25) {
                                Text("What do you want to learn today?")
                                    .foregroundStyle(.black)
                                    .font(.caption)
                                    .frame(width: 100)
                                
                                Button {
                                    path.append(.courses)
                                } label: {
                                    Text("Get started")
                                        .font(.caption)
                                        .padding(10)
                                        .tint(.white)
                                        .background {
                                            RoundedRectangle(cornerRadius: 5)
                                                .fill(.restrict)
                                        }
                                }
                            }
                            Image("girlWithTriangle")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 140)
                        }
                        .padding(10)
                    }
                    .background {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.babyBlue)
                    }
                    .padding(.leading, 25)
                    
                    Group {
                        HStack {
                            Image("boyWithBinoculars")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 140)
                        }
                        .padding(10)
                    }
                    .background {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.babyBlue)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    AdsView(path: $path)
}
