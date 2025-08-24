//
//  ContentView.swift
//  StonePaperScissor
//
//  Created by Yash  Khanande on 21/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var options = ["Rock", "Paper", "Scissor"]
    @State private var computerChoice = Int.random(in: 0...2)
    @State private var winOrLose = Bool.random()
    @State private var userChoice = "Rock"
    @State private var score = 0
    @State private var isCorrect : Bool? = nil
    @State private var showAlert: Bool = false
    @State private var round = 6
    var body: some View {
        ZStack{
            Color(red: 25/255, green: 0, blue: 80/255).ignoresSafeArea()
          
                VStack (spacing : 30){
                    if round <= 5{
                    Text("Computer's Choice")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(Color.white)
                    
                    Text("Round \(round)")
                        .font(.subheadline)
                        .bold()
                        .foregroundStyle(Color.white)
                    
                    Image(options[computerChoice])
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .frame(width: 300, height: 300)
                        .shadow(color: Color.white,radius: 5)
                    
                    Text("You \(winOrLose ? "Win" : "Lose")")
                        .font(.headline)
                        .foregroundStyle(.white)
                    HStack(spacing : 20){
                        
                        ForEach(options , id: \.self){option in
                            Button{
                                userChoice = option
                                checkAnswer()
                            }label:{
                                Image(option)
                                    .resizable()
                                    .scaledToFit()
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .frame(height: 120)
                                    .shadow(color: Color.white,radius: 5)
                            }
                        }
                        
                    }
                    
                    Text("Score : \(score)")
                        .font(.title)
                        .foregroundStyle(Color.white)
                        .bold()
                        .shadow(radius: 20)
                    }else {
                        Spacer()
                        Text("Your Score is : \(score) / 5")
                            .font(.largeTitle)
                            .foregroundStyle(Color.white)
                            .bold()
                            .shadow(radius: 20)
                        Spacer()
                        Button{
                            nextRound()
                            round = 0
                            score = 0
                        }label: {
                            Text("Restart Game")
                                .font(.headline)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .foregroundStyle(Color.black)
                                .background(Color(red: 255/255, green: 149/255, blue: 149/255))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                .padding()
                .alert(isPresented: $showAlert){
                    Alert(title: Text(isCorrect ?? false ? "Correct guess!" : "Wrong guess!"),
                          primaryButton: .default(Text("Next")){
                        nextRound()
                    },
                          secondaryButton: .destructive(Text("End Game")))
                }
            
        }
    }
    func nextRound(){
        computerChoice = Int.random(in: 0...2)
            winOrLose = Bool.random()
    }
    func checkAnswer(){
        if winOrLose {
             if options[computerChoice] == "Paper" && userChoice == "Scissor"{
                isCorrect = true
            }else if options[computerChoice] == "Rock" && userChoice == "Paper"{
                isCorrect = true
            }else if options[computerChoice] == "Scissor" && userChoice == "Rock"{
                isCorrect = true
            }else{
               
                isCorrect = false
            }
            round += 1
            score =  isCorrect ?? false ? score + 1 : score - 1
            showAlert = true
        }else {
             if userChoice == "Scissor" && options[computerChoice] == "Rock"{
                isCorrect = true
            }else if userChoice == "Paper" && options[computerChoice] == "Scissor"{
                isCorrect = true
            }else if userChoice == "Rock" && options[computerChoice] == "Paper"{
                isCorrect = true
            }else{
                isCorrect = false
            }
            round += 1
            score =  isCorrect ?? false ? score + 1 : score - 1
            showAlert = true
        }
        
        
    }
    func updateScore(){
        score += 1
    }
}

#Preview {
    ContentView()
}
