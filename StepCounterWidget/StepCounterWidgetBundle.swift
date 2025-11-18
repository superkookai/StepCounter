//
//  StepCounterWidgetBundle.swift
//  StepCounterWidget
//
//  Created by Weerawut Chaiyasomboon on 18/11/2568.
//

import WidgetKit
import SwiftUI

@main
struct StepCounterWidgetBundle: WidgetBundle {
    var body: some Widget {
        StepCounterWidget()
        StepCounterWidgetControl()
        StepCounterWidgetLiveActivity()
    }
}
