import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.framework(module: Module.flow, 
                                dependencies: [Module.domain.project]
                                + [.snapKit, .kingfisher
                                  ]
                                ,
                                resources: .default)
