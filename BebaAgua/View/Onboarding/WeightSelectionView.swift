//
//  WeightSelectionView.swift
//  BebaAgua
//
//  Created by Kleyson Tavares on 02/04/25.
//

import SwiftUI

struct WeightSelectionView: View {
    @AppStorage("gender", store: UserDefaults.shared) var gender: Gender = .male
    @State private var weight: Int = 70
    @Binding var path: NavigationPath
    
    var body: some View {
            VStack {
                // Barra de progresso
                HStack {
                    progressStep(icon: "person.2.fill", text: gender.rawValue, isSelected: true)
                    progressStep(icon: "scalemass", text: "\(weight) kg", isSelected: true)
                    progressStep(icon: "calendar.and.person", text: "age", isSelected: false)
                    progressStep(icon: "alarm", text: "--", isSelected: false)
                    progressStep(icon: "moon.zzz.fill", text: "--", isSelected: false)
                }
                .padding(.top, 40)
                
                Text(LocalizedStringKey("yourWeight"))
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.top, 40)
                
                HStack(spacing: 30) {
                    Picker(LocalizedStringKey("weight"), selection: $weight) {
                        ForEach(30...200, id: \ .self) { value in
                            Text("\(value)").tag(value)
                        }
                    }
                    .pickerStyle(WheelPickerStyle())
                    .frame(width: 200, height: 120)
                    
                    Text("kg")
                        .font(.headline)
                }
                .padding(.top, 40)
                .padding(.trailing, -60)
                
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
                        saveWeight()
                        path.append(RouteScreensEnum.age)
                    }) {
                        Text(LocalizedStringKey("next"))
                            .customNextButton()
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
                
                .navigationDestination(for: RouteScreensEnum.self) { route in
                    RouteScreen.destination(for: route, path: $path)
                }
            }
            .standardScreenStyle()
        }
    
    func saveWeight() {
        UserDefaults.shared.set(weight, forKey: UserDefaults.Keys.weight)
    }
    
    func progressStep(icon: String, text: String, isSelected: Bool) -> some View {
        VStack {
            Image(systemName: icon)
                .foregroundColor(isSelected ? .blue : .gray)
                .padding()
                .background(isSelected ? Color.blue.opacity(0.2) : Color.gray.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            Text(LocalizedStringKey(text))
                .font(.caption)
                .foregroundColor(isSelected ? .blue : .gray)
        }
    }
}

struct WeightSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        WeightSelectionView(path: .constant(NavigationPath()))
    }
}

