public import Package
public import Path
import Product_Macro

extension Manifest {

    @Memberwise
    public struct Dependency: Swift::Hashable, Swift::Sendable {

        public let path: Path::Path

        public let name: Swift::String

        public let product: Package::Package.Product.Name

        public let imports: [Swift::String]

        @Default([])
        public let traits: [Swift::String]
    }
}
