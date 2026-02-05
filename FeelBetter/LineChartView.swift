//
//  LineChartView.swift
//  FeelBetter
//
//  Created by Air on 14.01.25.
//

import SwiftUI
import SwiftUICharts

struct LineChartView: View {
    
    @FetchRequest var fetchRequest: FetchedResults<Grade>
    
    var body: some View {
        let lineChartData = NewLineChartData()
        LineChart(chartData: lineChartData)
            .pointMarkers(chartData: lineChartData)
            .xAxisGrid(chartData: lineChartData)
            .xAxisLabels(chartData: lineChartData)
            .yAxisLabels(chartData: lineChartData)
            .id(lineChartData.id)
    }
    
    init(dateStart: Date, dateEnd: Date) {
        _fetchRequest = FetchRequest<Grade>(
            sortDescriptors: [NSSortDescriptor(keyPath: \Grade.unique, ascending: true)],
            predicate: NSPredicate(format: "unique > %@ && unique <= %@",
                                   dateStart as NSDate,
                                   dateEnd as NSDate),
            animation: .default)
    }
    
    func NewLineChartData() -> LineChartData {
        
        // Create and fill data points array from Request of Grades
        var dataPoints: [LineChartDataPoint] = []
        
        fetchRequest.forEach { grade in
            guard let gradeDate = grade.unique else { return }
            
            // Get a day for x-axis label
            let components = Constants.currentCalendar.dateComponents([.day], from: gradeDate)
            
            // Get a color of point by tag
            var colorPoint = Color.gray
            if let tag = grade.tag {
                colorPoint = Color(red: tag.red, green: tag.green, blue: tag.blue)
            }
            
            var xAxisLabel = ""
            if let day = components.day {
                xAxisLabel += "\(day)"
            }
            let point = LineChartDataPoint(
                value: grade.value,
                xAxisLabel: xAxisLabel,
                date: gradeDate,
                pointColour: PointColour(fill: colorPoint))
            dataPoints.append(point)
        }
        
        let dataSets = LineDataSet(
            dataPoints: dataPoints,
            pointStyle: PointStyle(pointSize: 20,
                                   pointType: .filled,
                                   pointShape: .roundSquare),
            style: LineStyle(
                lineColour: ColourStyle(colour: .cyan),
                strokeStyle: Stroke(lineWidth: 6)
            )
        )
        
        // Set style of chart
        let chartStyle = LineChartStyle(
            yAxisNumberOfLabels: 11,
            yAxisLabelType: .numeric,
            baseline: .zero,
            topLine: .maximum(of: 10),
            globalAnimation: .easeOut(duration: 0.4))
        
        return LineChartData(dataSets: dataSets, chartStyle: chartStyle)
    }
}
