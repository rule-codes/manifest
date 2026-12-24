# manifest

Use this package when a tool reads a Swift source file as its configuration manifest, such as a Lint.swift at a package root whose value is bound to a name like manifest, and needs to describe where that file lives, which packages it may import, and which toolchain compiles it.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/manifest", branch: "main")`
- `.product(name: "Manifest", package: "manifest")`

## Products

- `Manifest` (library)

## Traits

- `Parser`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Manifest

- `Manifest` (enum)
- `Manifest.Configuration` (struct)
- `Manifest.Dependency` (struct)
- `Manifest.Parent` (enum)
