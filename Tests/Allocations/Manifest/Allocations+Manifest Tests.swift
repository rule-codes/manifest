#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kernel_File
    import Manifest
    import Path
    import Testing

    extension Allocations {
        @Test
        func `Manifest Dependency init`() {
            let path: Path = "/tmp/package"
            let imports = ["Module"]
            Self.record("Manifest.Dependency.init(path:name:product:imports:)", expected: 0) {
                Benchmark.consume(Manifest.Dependency(path: path, name: "package", product: "Product", imports: imports))
            }
        }

        @Test
        func `Manifest Configuration init`() throws {
            let filename = try Path.Component("Lint.swift")
            let dependencies = [Manifest.Dependency(path: "/tmp/package", name: "package", product: "Product", imports: [])]
            Self.record("Manifest.Configuration.init(root:filename:binding:dependencies:toolchain:)", expected: 0) {
                Benchmark.consume(
                    Manifest.Configuration(root: "/tmp", filename: filename, binding: "manifest", dependencies: dependencies)
                )
            }
        }
    }
#endif
