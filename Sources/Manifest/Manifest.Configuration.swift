public import Kernel_File
public import Path
import Product_Macro

extension Manifest {

    @Memberwise
    public struct Configuration: Swift::Hashable, Swift::Sendable {

        public let root: Swift::String

        public let filename: Path::Path.Component

        public let binding: Swift::String

        public let dependencies: [Dependency]

        @Default(nil)
        public let toolchain: Swift::String?
    }
}
