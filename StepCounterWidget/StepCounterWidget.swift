//
//  StepCounterWidget.swift
//  StepCounterWidget
//
//  Created by Weerawut Chaiyasomboon on 18/11/2568.
//

import WidgetKit
import SwiftUI

struct Provider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent())
    }
    
    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: configuration)
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        var entries: [SimpleEntry] = []
        
        // Generate a timeline consisting of five entries an hour apart, starting from the current date.
        let currentDate = Date()
        for hourOffset in 0 ..< 5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = SimpleEntry(date: entryDate, configuration: configuration)
            entries.append(entry)
        }
        
        return Timeline(entries: entries, policy: .atEnd)
    }
    
    //    func relevances() async -> WidgetRelevances<ConfigurationAppIntent> {
    //        // Generate a list containing the contexts this widget is relevant in.
    //    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let configuration: ConfigurationAppIntent
}

//UI
struct StepCounterWidgetEntryView : View {
    var entry: Provider.Entry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("4,790")
                .font(.system(size: 30, weight: .bold).monospaced())
            Text("steps")
                .font(.system(size: 20).monospaced())
                .foregroundStyle(.secondary)
            
            Spacer()
            
            HStack {
                Image(systemName: "bolt.fill") //"shoeprints.fill"
                Text("176 days!")
            }
            .font(.system(size: 14).monospaced())
            .padding(.bottom,4)
            
            StepProgressView(progress: 6)
            
        }
        .foregroundStyle(.green)
    }
}

//Subviews
struct StepProgressView: View {
    let progress: Int
    let rows = 2
    let segmentPerRow = 5
    let spacing: CGFloat = 3
    
    var body: some View {
        VStack(spacing: spacing) {
            ForEach(1...rows, id: \.self) { row in
                HStack(spacing: spacing) {
                    ForEach(1...segmentPerRow, id: \.self) { segment in
                        let index = (row-1) * segmentPerRow + segment
                        let isFilled = index <= progress
                        Rectangle()
                            .frame(height: 5)
                            .foregroundStyle(isFilled ? .primary : .secondary)
                    }
                }
            }
        }
    }
}

struct StepCounterWidget: Widget {
    let kind: String = "StepCounterWidget"
    
    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            StepCounterWidgetEntryView(entry: entry)
                .containerBackground(.black, for: .widget)
        }
    }
}

extension ConfigurationAppIntent {
    fileprivate static var smiley: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "😀"
        return intent
    }
    
    fileprivate static var starEyes: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "🤩"
        return intent
    }
}

#Preview(as: .systemSmall) {
    StepCounterWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .smiley)
    SimpleEntry(date: .now, configuration: .starEyes)
}
