//
//  Untitled.swift
//  PlantoApp1
//
//  Created by IsraaMM on 01/05/1447 AH.
//

import Foundation

func lightSymbol(for light: String) -> String {
    switch light {
    case "Full sun":    return "sun.max"
    case "Partial Sun": return "sun.horizon"
    case "Low light":   return "moon"
    default:            return "sun.max"
    }
}
