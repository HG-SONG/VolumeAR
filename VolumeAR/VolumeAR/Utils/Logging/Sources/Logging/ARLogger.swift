
import Foundation
import simd

public final class ARLogger {
    private var logEntries: [LogEntry] = []
    private let sessionID: UUID
    
    public init() {
        self.sessionID = UUID()
        self.logEntries.reserveCapacity(10000) // Pre-allocate for performance
    }

    public func log(method: String, isSuccess: Bool, transform: simd_float4x4?) {
        let entry = LogEntry(
            timestamp: Date(),
            method: method,
            isSuccess: isSuccess,
            transform: transform
        )
        logEntries.append(entry)
    }

    public func saveLogFile() {
        guard !logEntries.isEmpty else {
            print("ARLogger: No entries to save.")
            return
        }

        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted

        do {
            let data = try encoder.encode(logEntries)
            
            let fileManager = FileManager.default
            guard let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
                print("ARLogger: Could not access documents directory.")
                return
            }
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd_HH-mm-ss"
            let dateString = dateFormatter.string(from: Date())
            
            let fileName = "ar_log_\(sessionID.uuidString.prefix(8))_\(dateString).json"
            let fileURL = documentsDirectory.appendingPathComponent(fileName)
            
            try data.write(to: fileURL)
            print("ARLogger: Successfully saved log to \(fileURL.path)")
            
        } catch {
            print("ARLogger: Failed to save log file. Error: \(error)")
        }
    }
}
