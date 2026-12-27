public import Package
public import Path

extension Manifest {

    public struct Dependency: Swift::Hashable, Swift::Sendable {

        public let path: Path::Path

        public let name: Swift::String

        public let product: Package::Package.Product.Name

        public let imports: [Swift::String]

        public let traits: [Swift::String]

        public init(
            path: Path::Path,
            name: Swift::String,
            product: Package::Package.Product.Name,
            imports: [Swift::String],
            traits: [Swift::String] = []
        ) {
            self.path = path
            self.name = name
            self.product = product
            self.imports = imports
            self.traits = traits
        }
    }
}
