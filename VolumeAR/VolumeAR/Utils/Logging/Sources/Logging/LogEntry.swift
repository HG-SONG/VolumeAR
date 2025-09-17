
import Foundation
import simd

public struct LogEntry: Codable {
    public let timestamp: Date
    public let method: String
    public let isSuccess: Bool
    public let transform: CodableTransform?

    public init(timestamp: Date, method: String, isSuccess: Bool, transform: simd_float4x4?) {
        self.timestamp = timestamp
        self.method = method
        self.isSuccess = isSuccess
        if let transform = transform {
            self.transform = CodableTransform(transform)
        } else {
            self.transform = nil
        }
    }
}

public struct CodableTransform: Codable {
    public let columns: [[Float]]

    public init(_ matrix: simd_float4x4) {
        self.columns = [
            [matrix.columns.0.x, matrix.columns.0.y, matrix.columns.0.z, matrix.columns.0.w],
            [matrix.columns.1.x, matrix.columns.1.y, matrix.columns.1.z, matrix.columns.1.w],
            [matrix.columns.2.x, matrix.columns.2.y, matrix.columns.2.z, matrix.columns.2.w],
            [matrix.columns.3.x, matrix.columns.3.y, matrix.columns.3.z, matrix.columns.3.w]
        ]
    }

    public var simdValue: simd_float4x4 {
        return simd_float4x4(
            columns: (
                SIMD4<Float>(columns[0]),
                SIMD4<Float>(columns[1]),
                SIMD4<Float>(columns[2]),
                SIMD4<Float>(columns[3])
            )
        )
    }
}
