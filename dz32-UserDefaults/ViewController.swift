//
//  ViewController.swift
//  dz32-UserDefaults
//
//  Created by Akhmed Mongush on 18/04/2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let scoreLabel = UILabel()
    private let numberDisplayLabel = UILabel()
    private let playButton = UIButton(type: .system)
    
    private var currentScore: Int = 0
    private var highScore: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        loadGameData()
    }
    
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
        
    }
    
    private func setupSubviews() {
        
        scoreLabel.textAlignment = .center
        scoreLabel.font = .systemFont(ofSize: 22, weight: .semibold)
        scoreLabel.textColor = .secondaryLabel
        
        numberDisplayLabel.text = "- : -"
        numberDisplayLabel.textAlignment = .center
        numberDisplayLabel.font = .systemFont(ofSize: 80, weight: .black)
        
        playButton.setTitle("SPIN", for: .normal)
        playButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        playButton.backgroundColor = .systemPink
        playButton.setTitleColor(.white, for: .normal)
        playButton.layer.cornerRadius = 20
        playButton.addTarget(self, action: #selector(playRound), for: .touchUpInside)
        
        [scoreLabel, numberDisplayLabel, playButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scoreLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            scoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            numberDisplayLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            numberDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            playButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -80),
            playButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            playButton.widthAnchor.constraint(equalToConstant: 180),
            playButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    @objc private func playRound() {
        let num1 = Int.random(in: 1...3)
        let num2 = Int.random(in: 1...3)
        
        numberDisplayLabel.text = "\(num1) : \(num2)"
        
        if num1 == num2 {
            currentScore += 1
            successAnimation()
        }
        
        if currentScore > highScore {
            highScore = currentScore
        }
        
        updateUI()
        saveGameData()
    }
    
    private func successAnimation() {
        UIView.animate(withDuration: 0.1, animations: {
            self.view.backgroundColor = .systemGreen.withAlphaComponent(0.3)
            self.numberDisplayLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                self.view.backgroundColor = .systemBackground
                self.numberDisplayLabel.transform = .identity
            }
        }
    }
    
    private func updateUI() {
        scoreLabel.text = "Score: \(currentScore) | Best: \(highScore)"
    }
    
    private func saveGameData() {
        GameSettings.shared.save(score: currentScore, high: highScore)
    }
    
    private func loadGameData() {
        let data = GameSettings.shared.load()
        currentScore = data.score
        highScore = data.high
        updateUI()
    }
}
