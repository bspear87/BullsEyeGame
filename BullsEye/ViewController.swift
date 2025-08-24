//
//  ViewController.swift
//  BullsEye
//
//  Created by CPW Front Office iMac on 8/24/25.
//

import UIKit

class ViewController: UIViewController {
    var currentValue = 0
    var targetValue = 0
    var score = 0
    var round = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        startNewGame()
        
    }
    
    @IBOutlet var slider: UISlider!
    
    @IBOutlet var targetLabel: UILabel!
    
    @IBOutlet var scoreLabel: UILabel!
    
    @IBOutlet var roundLabel: UILabel!
    
    @IBAction func showAlert(){
        let difference = abs(targetValue - currentValue)
         var points = 100 - difference
        
        let title: String
        score += points
        if difference == 0 {
         title = "Perfect!"
         points += 100
         } else if difference < 5 {
         title = "You almost had it!"
         points += 50
         } else if difference < 10 {
         title = "Pretty good!"
         } else {
         title = "Not even close..."
         }
        let message = "You scored \(points) points"
        
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)
        
        let action = UIAlertAction(
            title: "OK",
            style: .default,
            handler: { _ in self.startNewRound()
            })
        
        alert.addAction(action)
        present(alert, animated: true, completion: nil)
        
        startNewRound()
    }
    
    @IBAction func sliderMoved(_ slider: UISlider) {
        currentValue = lroundf(slider.value)
    }
    
    @IBAction func startOver() {
        startNewGame()
    }
    
    @IBAction func startNewGame() {
        score = 0
        round = 0
        startNewRound()
    }
    
    func startNewRound() {
        round += 1
        targetValue = Int.random(in:1...100)
        currentValue = 50
        slider.value = Float(currentValue)
        updateLabels()
    }
    
    func updateLabels() {
        targetLabel.text = String(targetValue)
        scoreLabel.text = String(score)
        roundLabel.text = String(round)
    }
}
