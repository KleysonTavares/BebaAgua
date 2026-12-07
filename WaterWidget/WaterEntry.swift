//
//  WaterEntry.swift
//  WaterWidgetExtension
//
//  Created by Kleyson Tavares on 31/01/26.
//

import WidgetKit

struct WaterEntry: TimelineEntry {
    let date: Date
    let waterIntake: Double
    let dailyGoal: Double
    let adjustedGoal: Double
    
    init(date: Date, waterIntake: Double? = nil, isNewDay: Bool = false) {
        self.date = date
        self.dailyGoal = UserDefaults.shared.double(forKey: UserDefaults.Keys.dailyGoal)
        self.adjustedGoal = UserDefaults.shared.double(forKey: UserDefaults.Keys.adjustedGoal)
        
        if let intake = waterIntake {
            self.waterIntake = intake
        } else if isNewDay || !Calendar.current.isDateInToday(date) {
            self.waterIntake = 0
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            let todayString = formatter.string(from: Date())
            let savedResetDate = UserDefaults.shared.string(forKey: UserDefaults.Keys.lastResetDate)
            
            // Se lastResetDate estiver preenchido e for de um dia anterior, zera; caso contrário, lê o consumo de hoje
            if let savedResetDate, !savedResetDate.isEmpty, savedResetDate != todayString {
                self.waterIntake = 0
            } else {
                self.waterIntake = UserDefaults.shared.double(forKey: UserDefaults.Keys.waterIntake)
            }
        }
    }
}
