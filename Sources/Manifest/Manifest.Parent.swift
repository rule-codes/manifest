extension Manifest {

    public enum Parent: Swift::Sendable {}
}

#if Parser
    extension Manifest.Parent {

        public static func scan(
            in source: borrowing Swift::String
        ) -> [Swift::UInt8]? {
            let bytes = source.utf8Span.span
            var index = 0
            for _ in 0..<30 {
                if let value = parse(bytes, from: index) { return value }
                var byte: Swift::UInt8
                repeat {
                    guard index < bytes.count else { return nil }
                    byte = bytes[index]
                    index += 1
                } while byte != 0x0A
            }
            return nil
        }

        @inline(__always)
        private static func parse(
            _ bytes: Swift::Span<Swift::UInt8>,
            from start: Swift::Int
        ) -> [Swift::UInt8]? {
            var index = start
            while index < bytes.count, isBlank(bytes[index]) { index += 1 }
            for expected in "// parent:".utf8 {
                guard index < bytes.count, bytes[index] == expected else { return nil }
                index += 1
            }
            while index < bytes.count, isBlank(bytes[index]) { index += 1 }
            var end = index
            while end < bytes.count, !isEnd(bytes[end]) { end += 1 }
            guard index < end, end <= bytes.count else { return nil }
            var value: [Swift::UInt8] = []
            value.reserveCapacity(end - index)
            for position in index..<end { value.append(bytes[position]) }
            return value
        }

        @inline(__always)
        private static func isBlank(_ byte: Swift::UInt8) -> Swift::Bool {
            byte == 0x20 || byte == 0x09
        }

        @inline(__always)
        private static func isEnd(_ byte: Swift::UInt8) -> Swift::Bool {
            isBlank(byte) || byte == 0x0D || byte == 0x0A
        }
    }
#endif
