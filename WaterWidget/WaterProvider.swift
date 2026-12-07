//
//  WaterProvider.swift
//  WaterWidgetExtension
//
//  Created by Kleyson Tavares on 31/01/26.
//

import WidgetKit

struct WaterProvider: TimelineProvider {
    func placeholder(in context: Context) -> WaterEntry {
        WaterEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (WaterEntry) -> ()) {
        completion(WaterEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WaterEntry>) -> ()) {
        let currentDate = Date()
        let calendar = Calendar.current
        guard let tomorrow = calendar.date(byAdding: .day, value: 1, to: currentDate) else {
            completion(Timeline(entries: [WaterEntry(date: currentDate)], policy: .atEnd))
            return
        }
        let nextMidnight = calendar.startOfDay(for: tomorrow)
        let reloadDate = calendar.date(byAdding: .minute, value: 1, to: nextMidnight) ?? nextMidnight
        let entries: [WaterEntry] = [
            WaterEntry(date: currentDate),
            WaterEntry(date: nextMidnight, waterIntake: 0, isNewDay: true)
        ]

        let timeline = Timeline(entries: entries, policy: .after(reloadDate))
        completion(timeline)
    }
}
