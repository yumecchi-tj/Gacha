//
//  Resultview.swift
//  Gacha
//
//  Created by machu on 2026/05/06.
//

import SwiftUI

struct Resultview: View {
    @Environment(\.dismiss) var dismiss
    @State var backGroundImageName: String = "bgRed"
    @State var CharacterImageName: String = "iphone"
    @State var star: String = "⭐️⭐️"
    @State private var  imageOffset = 0.0
    let animationHeight: CGFloat = -50
    
    var body: some View {
        
        ZStack{
            Image(backGroundImageName)
                .resizable()
                .ignoresSafeArea()
            Image(CharacterImageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width:350, height:350)
                .offset(y:CGFloat(imageOffset) - 50)
                .onAppear{
                    withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)){
                        imageOffset = animationHeight
                    }
                }
            VStack{
                HStack{
                    Button("閉じる"){
                        dismiss()
                    }
                .padding(40)
                .foregroundStyle(.white)
                .fontWeight(.bold)
                .font(.title)
                Spacer()
            }
                Spacer()
                Text(star)
                    .font(.largeTitle)
                    .padding(.bottom, 50)
            }
        }
        .onAppear{
            let number = Int.random(in: 0...9)
            switch number{
            case 9:
                backGroundImageName = "bgBlue"
                CharacterImageName = "IoTMesh"
                star = "⭐️⭐️⭐️⭐️⭐️"
            case 8:
                backGroundImageName = "bgGreen"
                CharacterImageName = "camera"
                star = "⭐️⭐️⭐️⭐️"
            case 0...7:
                backGroundImageName = "bgRed"
                CharacterImageName = "iphone"
                star = "⭐️⭐️"
            default:
                backGroundImageName = ""
                CharacterImageName = ""
                star = ""
            }
        }
    }
}

#Preview {
    Resultview()
}
