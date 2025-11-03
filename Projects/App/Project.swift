import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.app(module: Module.app,
                          dependencies: [
                            Module.data,
                            Module.domain,
                            Module.flow
                          ].map(\.project),
                          resources: .default)
