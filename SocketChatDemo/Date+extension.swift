//
//  Date+extension.swift
//  SocketChatDemo
//
//  Created by Paras Technologies on 07/10/25.
//

import Foundation

extension Date {
    static func fromISO(_ isoString: String) -> String? {
        let parser = DateFormatter()
        parser.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSS"
        parser.locale = Locale(identifier: "en_US_POSIX")
        parser.timeZone = TimeZone(secondsFromGMT: 0) // Treat input as UTC

        // 2. Convert the string to a Date object
        guard let date = parser.date(from: isoString) else {
            print("Failed to convert the ISO 8601 string: \(isoString)")
            return nil
        }
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "hh:mm a"
        outputFormatter.timeZone = TimeZone(secondsFromGMT: 0) // UTC / GMT
        outputFormatter.locale = Locale(identifier: "en_US_POSIX")
        let dateString = outputFormatter.string(from: date)
        
        print("Swift Date Object: \(date)")
        print("Formatted Date String: \(dateString)")
        
        return dateString
    }
    
    /// Convert Date to ISO string (with fractional seconds)
    func isoString() -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter.string(from: self)
    }
    
    /// Format Date for display
    func toString(format: String = "HH:mm") -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
}
