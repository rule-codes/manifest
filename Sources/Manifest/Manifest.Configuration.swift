public import Kernel_File
public import Path

extension Manifest {

    public struct Configuration: Swift::Hashable, Swift::Sendable {

        public let root: Swift::String

        public let filename: Path::Path.Component

        public let binding: Swift::String

        public let dependencies: [Dependency]

        public let toolchain: Swift::String?

        public init(
            root: Swift::String,
            filename: Path::Path.Component,
            binding: Swift::String,
            dependencies: [Dependency],
            toolchain: Swift::String? = nil
        ) {
            self.root = root
            self.filename = filename
            self.binding = binding
            self.dependencies = dependencies
            self.toolchain = toolchain
        }
    }
}
