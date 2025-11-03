// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import ProjectDescription

    let packageSettings = PackageSettings(
        productTypes: [
            "Alamofire": .framework,
            "Moya": .framework,
//            "RxMoya": .framework,
            "SnapKit": .framework,
            "Kingfisher": .framework,
            "Lottie": .framework,
            "RIBs": .framework,
            "RxSwift": .framework,
            "RxCocoa": .framework,
            "RxRelay": .framework
        ],
        baseSettings: .settings(
            configurations: [
                .debug(name: "dev"),
                .release(name: "prod")
            ])
    )
#endif

let package = Package(
    name: "Projects",
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.10.0"),
        .package(url: "https://github.com/Moya/Moya.git", from: "15.0.0"),
        .package(url: "https://github.com/SnapKit/SnapKit", from: "5.0.1"),
        .package(url: "https://github.com/onevcat/Kingfisher", from: "5.15.6"),
        .package(url: "https://github.com/airbnb/lottie-ios.git", from: "3.2.1"),
        .package(url: "https://github.com/uber/RIBs-iOS.git", from: "1.0.0"),
        .package(url: "https://github.com/ReactiveX/RxSwift.git", .upToNextMajor(from: "6.0.0"))
    ]
)

