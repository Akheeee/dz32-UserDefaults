//
//  GameSettings.swift
//  dz32-UserDefaults
//
//  Created by Akhmed Mongush on 18/04/2026.
//
import Foundation

class GameSettings {
    static let shared = GameSettings()
    
    private let scoreKey = "current_score"
    private let highKey = "high_score"
    
    private init() {}
    
    func save(score: Int, high: Int) {
        UserDefaults.standard.set(score, forKey: scoreKey)
        UserDefaults.standard.set(high, forKey: highKey)
    }
    
    func load() -> (score: Int, high: Int) {
        let score = UserDefaults.standard.integer(forKey: scoreKey)
        let high = UserDefaults.standard.integer(forKey: highKey)
        return (score, high)
    }
}
