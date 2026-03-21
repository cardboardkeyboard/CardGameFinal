//
//  ViewController.swift
//  CardGame
//
//  Created by Turing on 9/24/24.
//

import UIKit

class ViewController: UIViewController {
var cardsInPlay = 0
var gameJustStarted = false
var cards: [String] = []
var topPlayerCardsInPlay: [String] = []
    var bottomPlayersCardsInPlay: [String] = []
    var topPlayerCardsNotInPlay: [String] = []
    var bottomPlayerCardsNotInPlay: [String] = []
    var WARcards: [String] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        //btnStartGameVar.titleLabel?.font = UIFont(name: "GillSans-Italic", size: 20)

    }
    
    @IBAction func btnChangeCardHandsTo3(_ sender: Any) {
        cardsInPlay = 3
    }
    
    

    @IBAction func btnChangeCardHandsTo7(_ sender: Any) {
        cardsInPlay=7
    }
    
    @IBAction func btnChangeCardHandsTo13(_ sender: Any) {
        cardsInPlay=13
    }
    
    @IBAction func btnChangeCardHandsto26(_ sender: Any) {
        cardsInPlay=26
    }
    
    @IBOutlet weak var lblStartingTextVar: UILabel!
    
    
    @IBOutlet weak var btnChangeCardHands3Var: UIButton!
    
    
    @IBOutlet weak var btnChangeCardHands7Var: UIButton!
    
    
    @IBOutlet weak var btnChangeCardHands13Var: UIButton!
    
    @IBOutlet weak var btnChangeCardHands26Var: UIButton!
    
    @IBOutlet weak var lblTopScoreText: UILabel!
    
    
    @IBOutlet weak var lblBottomScoreText: UILabel!
    
    
    
    @IBOutlet weak var btnStartGameVar: UIButton!
    
    
    @IBAction func btnStartGame(_ sender: Any) {
        //print(cardsInPlay)
        print(btnStartGameVar.titleLabel?.text)
        //print(btnStartGameVar.title(for:UIControl.State.normal))
        let textUnwrapped=btnStartGameVar.titleLabel?.text
        
        
        if(!(cardsInPlay==0) && textUnwrapped == "Start"){
            //print(cardsInPlay)
            lblStartingTextVar.isHidden = true
            btnChangeCardHands3Var.isHidden = true
            btnChangeCardHands7Var.isHidden = true
            btnChangeCardHands13Var.isHidden = true
            btnChangeCardHands26Var.isHidden = true
            btnStartGameVar.setTitle("Attack", for: UIControl.State.normal)
            
            gameJustStarted = true
            
           
            
    }
        if textUnwrapped=="Restart?"{
            lblGameOverText.text=""
            
            lblStartingTextVar.isHidden = false
            btnChangeCardHands3Var.isHidden = false
            btnChangeCardHands7Var.isHidden = false
            btnChangeCardHands13Var.isHidden = false
            btnChangeCardHands26Var.isHidden = false
            btnStartGameVar.setTitle("Start", for: UIControl.State.normal)
        }
        if(gameJustStarted){
            
         cards = ["10_of_clubs","10_of_diamonds","10_of_hearts","10_of_spades","2_of_clubs","2_of_diamonds","2_of_hearts","2_of_spades","3_of_clubs","3_of_diamonds","3_of_hearts","3_of_spades","4_of_clubs","4_of_diamonds","4_of_hearts","4_of_spades","5_of_clubs","5_of_diamonds","5_of_hearts","5_of_spades","6_of_clubs","6_of_diamonds","6_of_hearts","6_of_spades","7_of_clubs","7_of_diamonds","7_of_hearts","7_of_spades","8_of_clubs","8_of_diamonds","8_of_hearts","8_of_spades","9_of_clubs","9_of_diamonds","9_of_hearts","9_of_spades","ace_of_clubs","ace_of_diamonds","ace_of_hearts","ace_of_spades","jack_of_clubs","jack_of_diamonds","jack_of_hearts","jack_of_spades","queen_of_clubs","queen_of_diamonds","queen_of_hearts","queen_of_spades","king_of_clubs","king_of_diamonds","king_of_hearts","king_of_spades"]
            cards.shuffle()
        
            let c = cardsInPlay*2
            let half = cardsInPlay
                    let leftSplit = cards[0 ..< half]
                    topPlayerCardsInPlay=Array(leftSplit)
                    let rightSplit = cards[half ..< c]
                    bottomPlayersCardsInPlay=Array(rightSplit)
            //print(leftSplit)
            //print(rightSplit)
            // randomDice1 = Int(arc4random_uniform(6))
            
            lblTopScoreText.text="top total cards: \(topPlayerCardsInPlay.count+topPlayerCardsNotInPlay.count)"
            
            lblBottomScoreText.text="bottom total cards: \(bottomPlayersCardsInPlay.count+bottomPlayerCardsNotInPlay.count)"
            
            gameJustStarted = false
        }
        
        if (textUnwrapped == "Attack"){
            
            //imgDice1.image = UIImage(named: diceArray[randomDice1])
            //print(topPlayerCardsInPlay)
            //print(bottomPlayersCardsInPlay)
            
            //print("top player cards in play\(topPlayerCardsInPlay)")
            //xprint("bottom player cards in play\(bottomPlayersCardsInPlay)")

            
            
            imgBottomPlayerCardInGame.image = UIImage(named: bottomPlayersCardsInPlay[0])
            imgTopPlayerCardInGame.image = UIImage(named: topPlayerCardsInPlay[0])
            
            if(changeStrNamesToInts(name: bottomPlayersCardsInPlay[0])==changeStrNamesToInts(name: topPlayerCardsInPlay[0])){
                btnStartGameVar.setTitle("WAR!", for: UIControl.State.normal)
                
                
                
            }else{
                
                btnStartGameVar.setTitle("Reap spoils if there are any", for: UIControl.State.normal)
            }
            
        }
        if textUnwrapped == "WAR!"{
            
            shuffleCards()
            
            WARcards.append(bottomPlayersCardsInPlay[0])
            WARcards.append(topPlayerCardsInPlay[0])
            bottomPlayersCardsInPlay=Array(bottomPlayersCardsInPlay.dropFirst(1))
            
            topPlayerCardsInPlay=Array(topPlayerCardsInPlay.dropFirst(1))
            
            
            print("bottomPlayerCardsInPlay: \(bottomPlayersCardsInPlay)")
            print("topPlayerCardsInPlay\(topPlayerCardsInPlay)")
            
            print("bottomPlayerCardsNotInPlay: \(bottomPlayerCardsNotInPlay)")
            print("topPlayerCardsNotInPlay\(topPlayerCardsNotInPlay)")
            
            
            //if the first card you play is your last then you lose and the other player wins
            if (topPlayerCardsInPlay.count==0||bottomPlayersCardsInPlay.count==0){
                btnStartGameVar.setTitle("Game Over", for: UIControl.State.normal)
            }else{
                if(topPlayerCardsInPlay.count<4){
                    
                    if topPlayerCardsInPlay.count==1{
                        
                    }else if topPlayerCardsInPlay.count==2{
                        WARcards.append(topPlayerCardsInPlay[0])
                        topPlayerCardsInPlay = Array(topPlayerCardsInPlay.dropFirst(1))
                    }else if topPlayerCardsInPlay.count==3{
                        WARcards.append(topPlayerCardsInPlay[0])
                        topPlayerCardsInPlay = Array(topPlayerCardsInPlay.dropFirst(1))
                        WARcards.append(topPlayerCardsInPlay[0])
                        topPlayerCardsInPlay = Array(topPlayerCardsInPlay.dropFirst(1))
                    
                    }
                    
                    
                }else{
                    WARcards.append(topPlayerCardsInPlay[0])
                    topPlayerCardsInPlay = Array(topPlayerCardsInPlay.dropFirst(1))
                    WARcards.append(topPlayerCardsInPlay[0])
                    topPlayerCardsInPlay = Array(topPlayerCardsInPlay.dropFirst(1))
                    WARcards.append(topPlayerCardsInPlay[0])
                    topPlayerCardsInPlay = Array(topPlayerCardsInPlay.dropFirst(1))
                    
                }
                if(bottomPlayersCardsInPlay.count<4){
                    
                    if bottomPlayersCardsInPlay.count==1{
                        
                    }else if bottomPlayersCardsInPlay.count == 2{
                        WARcards.append(bottomPlayersCardsInPlay[0])
                        bottomPlayersCardsInPlay = Array(bottomPlayersCardsInPlay.dropFirst(1))
                    
                    }else if bottomPlayersCardsInPlay.count==3{
                        WARcards.append(bottomPlayersCardsInPlay[0])
                        bottomPlayersCardsInPlay = Array(bottomPlayersCardsInPlay.dropFirst(1))
                        WARcards.append(bottomPlayersCardsInPlay[0])
                        bottomPlayersCardsInPlay = Array(bottomPlayersCardsInPlay.dropFirst(1))
                    
                    }
                    
                    
                }else{
                    WARcards.append(bottomPlayersCardsInPlay[0])
                    bottomPlayersCardsInPlay = Array(bottomPlayersCardsInPlay.dropFirst(1))
                    WARcards.append(bottomPlayersCardsInPlay[0])
                    bottomPlayersCardsInPlay = Array(bottomPlayersCardsInPlay.dropFirst(1))
                    WARcards.append(bottomPlayersCardsInPlay[0])
                    bottomPlayersCardsInPlay = Array(bottomPlayersCardsInPlay.dropFirst(1))
                }
                
                print("bottomPlayerCardsInPlay: \(bottomPlayersCardsInPlay)")
                print("bottomPlayerCardsInPlayLength:   \(bottomPlayersCardsInPlay.count)")
                print("topPlayerCardsInPlay\(topPlayerCardsInPlay)")
                print("topPlayerCardsInPlayLength:   \(topPlayerCardsInPlay.count)")
                print("War: \(WARcards)")
                
                imgTopPlayerCardInGame.image=UIImage(named: topPlayerCardsInPlay[0])
                
                imgBottomPlayerCardInGame.image=UIImage(named: bottomPlayersCardsInPlay[0])
                
                
                lblTopScoreText.text="top total cards: \(topPlayerCardsInPlay.count+topPlayerCardsNotInPlay.count)"
                
                lblBottomScoreText.text="bottom total cards: \(bottomPlayersCardsInPlay.count+bottomPlayerCardsNotInPlay.count)"
                
                btnStartGameVar.setTitle("Reap spoils if there are any (WAR)", for: UIControl.State.normal)
            }
            
        }
        if textUnwrapped == "Reap spoils if there are any (WAR)"{
            
            var isWAREnabled = false
            
            
            if(changeStrNamesToInts(name: bottomPlayersCardsInPlay[0])>changeStrNamesToInts(name: topPlayerCardsInPlay[0])){
                
                
                
                WARcards = WARcards.shuffled()
                
                WARcards.append(bottomPlayersCardsInPlay[0])
                WARcards.append(topPlayerCardsInPlay[0])
                
                bottomPlayersCardsInPlay=Array(bottomPlayersCardsInPlay.dropFirst(1))
                
                topPlayerCardsInPlay=Array(topPlayerCardsInPlay.dropFirst(1))
                
                
                for name in WARcards.reversed(){
                    bottomPlayerCardsNotInPlay.append(name)
                }
                
                WARcards = []
                
                imgBottomCardNotInPlay.image = UIImage(named: bottomPlayerCardsNotInPlay[bottomPlayerCardsNotInPlay.count-1] as! String)
                
                imgTopPlayerCardInGame.image = UIImage(named: "")
                imgBottomPlayerCardInGame.image = UIImage(named: "")
                
            }else if changeStrNamesToInts(name: bottomPlayersCardsInPlay[0])==changeStrNamesToInts(name: topPlayerCardsInPlay[0]){
                
                
                
                WARcards.append(bottomPlayersCardsInPlay[0])
                WARcards.append(topPlayerCardsInPlay[0])
                
                bottomPlayersCardsInPlay=Array(bottomPlayersCardsInPlay.dropFirst(1))
                
                topPlayerCardsInPlay=Array(topPlayerCardsInPlay.dropFirst(1))
                
                isWAREnabled = true
                
                btnStartGameVar.setTitle("WAR!", for: UIControl.State.normal)
            }else{
                
                
                WARcards = WARcards.shuffled()
                
                WARcards.append(bottomPlayersCardsInPlay[0])
                WARcards.append(topPlayerCardsInPlay[0])
                
                bottomPlayersCardsInPlay=Array(bottomPlayersCardsInPlay.dropFirst(1))
                
                topPlayerCardsInPlay=Array(topPlayerCardsInPlay.dropFirst(1))
                
                for name in WARcards.reversed(){
                    topPlayerCardsNotInPlay.append(name)
                }
                
                WARcards = []
                
                imgTopPlayerNotInPlay.image = UIImage(named: topPlayerCardsNotInPlay[topPlayerCardsNotInPlay.count-1] as! String)
                
                imgTopPlayerCardInGame.image = UIImage(named: "")
                imgBottomPlayerCardInGame.image = UIImage(named: "")
            }
            
            
            print("bottomPlayerCardsInPlay: \(bottomPlayersCardsInPlay)")
            print("bottomPlayerCardsInPlayLength:   \(bottomPlayersCardsInPlay.count)")
            print("topPlayerCardsInPlay\(topPlayerCardsInPlay)")
            print("topPlayerCardsInPlayLength:   \(topPlayerCardsInPlay.count)")
            print("War: \(WARcards)")
            
            lblTopScoreText.text="top total cards: \(topPlayerCardsInPlay.count+topPlayerCardsNotInPlay.count)"
            
            lblBottomScoreText.text="bottom total cards: \(bottomPlayersCardsInPlay.count+bottomPlayerCardsNotInPlay.count)"
            
            if(!isWAREnabled){
                if(bottomPlayersCardsInPlay.count != 0 && topPlayerCardsInPlay.count != 0){
                    
                    btnStartGameVar.setTitle("Attack", for: UIControl.State.normal)
                }else{
                    if(topPlayerCardsNotInPlay.count != 0 || bottomPlayerCardsNotInPlay.count != 0){
                        
                        btnStartGameVar.setTitle("Put Old Cards Into New Card Deck", for: UIControl.State.normal)
                        
                        
                    }else{
                        
                        btnStartGameVar.setTitle("Game Over", for: UIControl.State.normal)
                    }
                }
            }
        }
        
        if (textUnwrapped == "Reap spoils if there are any"){
            
            if(changeStrNamesToInts(name: bottomPlayersCardsInPlay[0])>changeStrNamesToInts(name: topPlayerCardsInPlay[0])){
                bottomPlayerCardsNotInPlay.append(bottomPlayersCardsInPlay[0])
                
                bottomPlayerCardsNotInPlay.append(topPlayerCardsInPlay[0])
                
                bottomPlayersCardsInPlay=Array(bottomPlayersCardsInPlay.dropFirst(1))
                
                topPlayerCardsInPlay=Array(topPlayerCardsInPlay.dropFirst(1))
                
                imgBottomCardNotInPlay.image = UIImage(named: bottomPlayerCardsNotInPlay[bottomPlayerCardsNotInPlay.count-1] as! String)
                
                imgTopPlayerCardInGame.image = UIImage(named: "")
                imgBottomPlayerCardInGame.image = UIImage(named: "")
            }else{
                topPlayerCardsNotInPlay.append(bottomPlayersCardsInPlay[0])
                
                topPlayerCardsNotInPlay.append(topPlayerCardsInPlay[0])
                
                bottomPlayersCardsInPlay=Array(bottomPlayersCardsInPlay.dropFirst(1))
                
                topPlayerCardsInPlay=Array(topPlayerCardsInPlay.dropFirst(1))
                
                imgTopPlayerNotInPlay.image = UIImage(named: topPlayerCardsNotInPlay[topPlayerCardsNotInPlay.count-1] as! String)
                
                imgTopPlayerCardInGame.image = UIImage(named: "")
                imgBottomPlayerCardInGame.image = UIImage(named: "")
            }
            
            lblTopScoreText.text="top total cards: \(topPlayerCardsInPlay.count+topPlayerCardsNotInPlay.count)"
            
            lblBottomScoreText.text="bottom total cards: \(bottomPlayersCardsInPlay.count+bottomPlayerCardsNotInPlay.count)"
            
            
            if(bottomPlayersCardsInPlay.count != 0 && topPlayerCardsInPlay.count != 0){
                
                btnStartGameVar.setTitle("Attack", for: UIControl.State.normal)
            }else{
                if(topPlayerCardsNotInPlay.count != 0 || bottomPlayerCardsNotInPlay.count != 0){
                    
                    btnStartGameVar.setTitle("Put Old Cards Into New Card Deck", for: UIControl.State.normal)
                    
                    
                }else{
                    
                    btnStartGameVar.setTitle("Game Over", for: UIControl.State.normal)
                }
                
                
                
                
                
            }
               
            
            
        }
        
        if(textUnwrapped == "Put Old Cards Into New Card Deck"){
            
            shuffleCards()
            
            if(bottomPlayersCardsInPlay.count != 0 && topPlayerCardsInPlay.count != 0){
                
                btnStartGameVar.setTitle("Attack", for: UIControl.State.normal)
            }else{
                if(topPlayerCardsNotInPlay.count != 0 || bottomPlayerCardsNotInPlay.count != 0){
                    
                    btnStartGameVar.setTitle("Put Old Cards Into New Card Deck", for: UIControl.State.normal)
                    
                    
                }else{
                    
                    btnStartGameVar.setTitle("Game Over", for: UIControl.State.normal)
                }
            }
            
            lblTopScoreText.text="top total cards: \(topPlayerCardsInPlay.count+topPlayerCardsNotInPlay.count)"
            
            lblBottomScoreText.text="bottom total cards: \(bottomPlayersCardsInPlay.count+bottomPlayerCardsNotInPlay.count)"
        }
        if(textUnwrapped=="Game Over"){
            lblTopScoreText.text=""
            
            lblBottomScoreText.text=""
            
            cardsInPlay = 0
            
            imgTopPlayerCardInGame.image = UIImage(named: "")
            imgBottomPlayerCardInGame.image = UIImage(named: "")
            
            
            if(bottomPlayersCardsInPlay.count<1 && bottomPlayerCardsNotInPlay.count<1){
                lblGameOverText.text="Top Player Wins"
            }else{
                lblGameOverText.text="Bottom Player Wins"
            }
            btnStartGameVar.setTitle("Restart?", for: UIControl.State.normal)
        }
        
    }
    
    func shuffleCards(){
        imgTopPlayerNotInPlay.image = UIImage(named: "")
        imgBottomCardNotInPlay.image = UIImage(named: "")
        
//        print("bottomPlayerCardsInPlay: \(bottomPlayersCardsInPlay)")
//        print("topPlayerCardsInPlay\(topPlayerCardsInPlay)")
//        
//        print("bottomPlayerCardsNotInPlay: \(bottomPlayerCardsNotInPlay)")
//        print("topPlayerCardsNotInPlay\(topPlayerCardsNotInPlay)")
        bottomPlayerCardsNotInPlay = bottomPlayerCardsNotInPlay.shuffled()
        topPlayerCardsNotInPlay = topPlayerCardsNotInPlay.shuffled()
        
        //when shuffling top player cards that are less than 4
        //Before
        //example: topPlayerCardsInPlay = [2_Black_Clubs]
        //         topPlayerCardsNotInPlay = [4_Black_Clubs,5_Black_Clubs,6_Black_Clubs,7_Black_Clubs]
        //After
        //         shuffledTopPlayerCardsInPlay = [4_Black_Clubs, 2_Black_Clubs,6_Black_Clubs,5_Black_Clubs]
        //         topPlayerCardsNotInPlay = [7_Black_Clubs]
        
        for imgName in bottomPlayerCardsNotInPlay{
            
            bottomPlayersCardsInPlay.append(imgName)
        }
        
        for imgName in topPlayerCardsNotInPlay{
            topPlayerCardsInPlay.append(imgName)
        }
        topPlayerCardsNotInPlay = []
        bottomPlayerCardsNotInPlay = []
        
    }
    
    
    
    @IBOutlet weak var lblGameOverText: UILabel!
    
    
    
    
    @IBOutlet weak var imgBottomPlayerCardInGame: UIImageView!
    
    @IBOutlet weak var imgTopPlayerCardInGame: UIImageView!
    
    @IBOutlet weak var imgBottomCardNotInPlay: UIImageView!
    
    @IBOutlet weak var imgTopPlayerNotInPlay: UIImageView!
    
    
    
    
    func changeStrNamesToInts(name: String)->Int{
        let nameComponents=name.components(separatedBy: "_")
        
        switch nameComponents[0]{
        case "2": return 2
        case "3": return 3
        case "4": return 4
        case "5": return 5
        case "6": return 6
        case "7": return 7
        case "8": return 8
        case "9": return 9
        case "10": return 10
        case "jack": return 11
        case "queen": return 12
        case "king": return 13
        case "ace": return 14
        
        default: return -1
        }
        
    }
    
    
}

