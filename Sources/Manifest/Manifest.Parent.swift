extension Manifest {

    public enum Parent: Swift::Sendable {}
}

#if Parser
    extension Manifest.Parent {

        public static func scan(
            in source: borrowing Swift::String
        ) -> [Swift::UInt8]? {
            let utf8 = source.utf8
            var lineStart = utf8.startIndex
            var lineCount = 0
            while lineStart < utf8.endIndex {
                var lineEnd = lineStart
                while lineEnd < utf8.endIndex, utf8[lineEnd] != 0x0A {
                    utf8.formIndex(after: &lineEnd)
                }
                if let urlBytes = parse(utf8[lineStart..<lineEnd]) {
                    return urlBytes
                }
                guard lineEnd < utf8.endIndex else { return nil }
                lineCount += 1
                if lineCount >= 30 { return nil }
                lineStart = utf8.index(after: lineEnd)
            }
            return nil
        }

        @inline(__always)
        private static func parse(
            _ line: Swift::Substring.UTF8View
        ) -> [Swift::UInt8]? {
            var index = line.startIndex
            func skipBlanks() {
                while index < line.endIndex, line[index] == 0x20 || line[index] == 0x09 {
                    line.formIndex(after: &index)
                }
            }
            skipBlanks()
            for expected in "// parent:".utf8 {
                guard index < line.endIndex, line[index] == expected else { return nil }
                line.formIndex(after: &index)
            }
            skipBlanks()
            let start = index
            while index < line.endIndex {
                let byte = line[index]
                if byte == 0x20 || byte == 0x09 || byte == 0x0D { break }
                line.formIndex(after: &index)
            }
            return start == index ? nil : [Swift::UInt8](line[start..<index])
        }
    }
#endif
