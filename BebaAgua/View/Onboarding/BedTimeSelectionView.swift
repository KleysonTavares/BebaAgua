//
//  BedTimeSelectionView.swift
//  BebaAgua
//
//  Created by Kleyson Tavares on 05/04/25.
//

import SwiftUI

struct BedTimeSelectionView: View {
    @AppStorage("gender", store: UserDefaults.shared) var gender: Gender = .male
    @AppStorage("weight", store: UserDefaults.shared) var weight: Int = 70
    @AppStorage("age", store: UserDefaults.shared) var age: Int = 18
    @AppStorage("wakeUpTime", store: UserDefaults.shared) var wakeUpTime: String = "06:00"
    @AppStorage("completedOnboarding", store: UserDefaults.shared) var completedOnboarding: Bool = false
    @State private var bedTime = Calendar.current.date(from: DateComponents(hour: 22, minute: 0)) ?? Date()

    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            // Barra de progresso
            HStack {
                progressStep(icon: "person.2.fill", text: gender.rawValue, isSelected: true)
                progressStep(icon: "scalemass", text: "\(weight) kg", isSelected: true)
                progressStep(icon: "calendar", text: "\(age)", isSelected: true)
                progressStep(icon: "alarm", text: "\(wakeUpTime)", isSelected: true)
                progressStep(icon: "moon.zzz.fill", text: formattedTime, isSelected: true)
            }
            .padding(.top, 40)
            
            Text(LocalizedStringKey("bedTime"))
                .font(.title)
                .fontWeight(.bold)
                .padding(.top, 40)

            Spacer()

            DatePicker("$BedTime", selection: $bedTime, displayedComponents: .hourAndMinute)
                           .datePickerStyle(WheelDatePickerStyle())
                           .labelsHidden()
                           .frame(width: 200, height: 100)
                           .clipped()
                           .padding()

            Spacer()
            
            HStack {
                Button(action: {
                    path.removeLast()
                }) {
                    Text(LocalizedStringKey("back"))
                        .customBackButton()
                }
                
                Spacer()
                
                Button(action: {
                    saveBedTime()
                }) {
                    Text(LocalizedStringKey("next"))
                        .customNextButton()
                }
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 40)
        }
        .standardScreenStyle()
    }
    
    var formattedTime: String {
           let formatter = DateFormatter()
           formatter.timeStyle = .short
           return formatter.string(from: bedTime)
       }
    
    func saveBedTime() {
        UserDefaults.shared.set(formattedTime, forKey: UserDefaults.Keys.bedTime)
        UserDefaults.shared.set(WaterCalculator.calculateDailyGoal(age: age, weight: weight), forKey: UserDefaults.Keys.dailyGoal)
        UserDefaults.shared.set(60, forKey: UserDefaults.Keys.reminderInterval)
        UserDefaults.shared.set(true, forKey: UserDefaults.Keys.completedOnboarding)
    }
    
    func progressStep(icon: String, text: String, isSelected: Bool) -> some View {
        VStack {
            Image(systemName: icon)
                .foregroundColor(isSelected ? .blue : .gray)
                .padding()
                .background(isSelected ? Color.blue.opacity(0.2) : Color.gray.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            Text(text)
                .font(.caption)
                .foregroundColor(isSelected ? .blue : .gray)
        }
    }
}

struct BedTimeSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        BedTimeSelectionView(path: .constant(NavigationPath()))
    }
}



