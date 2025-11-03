import ProjectDescription

extension Project {
    
    static let bundleId = "com.sanghyeon.ribs"
    static let iosVersion = "15.0"
    
    private static func createSettings(by product: Product) -> Settings {
        var configuration: [Configuration] = [
            .debug(name: "dev"),
            .release(name: "prod")
        ]
        
        if product == .app {
            return .settings(
                configurations: configuration)
        } else {
            return .settings(
//                base: [
//                    "BUILD_LIBRARY_FOR_DISTRIBUTION": "YES"
//                ],
                configurations: configuration)
        }
    }
    
    /// Helper function to create the Project for this ExampleApp
    public static func app(
        module: Module,
        dependencies: [TargetDependency] = [],
        resources: ProjectDescription.ResourceFileElements? = nil
    ) -> Project {
        return makeProject(
            module: module,
            product: .app,
            bundleId: bundleId + ".\(module.name)",
            dependencies: dependencies,
            resources: resources)
    }
    
    public static func framework(module: Module,
                                 dependencies: [TargetDependency] = [],
                                 resources: ProjectDescription.ResourceFileElements? = nil
    ) -> Project {
        return makeProject(
            module: module,
            product: .framework,
            bundleId: bundleId + ".\(module.name)",
            dependencies: dependencies,
            resources: resources)
    }

    // MARK: - Private
    private static func makeProject(
        module: Module,
        product: Product,
        bundleId: String,
        schemes: [Scheme] = [],
        dependencies: [TargetDependency] = [],
        resources: ProjectDescription.ResourceFileElements? = nil) -> Project {
            
            return Project(
                name: module.name,
                organizationName: "sanghyeon",
                settings: self.createSettings(by: product),
                targets: [
                    makeTarget(
                        module: module,
                        product: product,
                        bundleId: bundleId,
//                        sources: ["Sources/**"],
                        sources: [
                            .glob("Sources/**", excluding: []),
                        ],
                        resources: resources,
                        dependencies: dependencies
                    ),
//                    makeTarget(
//                        name: "\(name)Tests",
//                        product: .unitTests,
//                        bundleId: bundleId,
//                        sources: ["Tests/**"],
//                        resources: nil,
//                        dependencies: [
//                            .target(name: "\(name)")
//                        ]
//                    ),
                ],
                schemes: schemes)
        }
    
    private static func makeTarget(
        module: Module,
        product: Product,
        bundleId: String,
        sources: SourceFilesList?,
        resources: ProjectDescription.ResourceFileElements? = nil,
        dependencies: [TargetDependency] = []) -> Target {
            
            return .target(
                name: module.name,
                destinations: .iOS,
                product: product,
                productName: product == .app ? module.name:nil,
                bundleId: bundleId,
                deploymentTargets: .iOS(self.iosVersion),
                infoPlist: product == .app ? .file(path: "SupportingFiles/Info.plist"):.default,
                sources: sources,
                resources: resources,
                dependencies: dependencies
            )
        }
}

public extension TargetDependency {
    static let alamofire: TargetDependency       = .external(name: "Alamofire")
    static let moya: TargetDependency            = .external(name: "Moya")
    static let snapKit: TargetDependency         = .external(name: "SnapKit")
    static let kingfisher: TargetDependency      = .external(name: "Kingfisher")
    static let lottie: TargetDependency          = .external(name: "Lottie")
    static let ribs: TargetDependency            = .external(name: "RIBs")
    static let rxSwift: TargetDependency         = .external(name: "RxSwift")
    static let rxCocoa: TargetDependency         = .external(name: "RxCocoa")
//    static let rxRelay: TargetDependency         = .external(name: "RxRelay")
}
