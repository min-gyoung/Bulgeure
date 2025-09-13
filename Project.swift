import ProjectDescription

let project = Project(
  name: "Bulgeure",
  targets: [
    .target(
      name: "Bulgeure",
      destinations: .iOS,
      product: .app,
      bundleId: "dev.tuist.Bulgeure",
      infoPlist: .extendingDefault(
        with: [
          "UILaunchScreen": [
            "UIColorName": "",
            "UIImageName": "",
          ],
        ]
      ),
      sources: ["App/Sources/**"],
      resources: ["App/Resources/**"],
      dependencies: []
    ),
    .target(
      name: "BulgeureTests",
      destinations: .iOS,
      product: .unitTests,
      bundleId: "dev.tuist.BulgeureTests",
      infoPlist: .default,
      sources: ["Tests/Sources/**"],
      dependencies: [.target(name: "Bulgeure")]
    ),
    .target(
      name: "BulgeureUITests",
      destinations: .iOS,
      product: .uiTests,
      bundleId: "dev.tuist.BulgeureUITests",
      infoPlist: .default,
      sources: ["UITests/Sources/**"],
      dependencies: [.target(name: "Bulgeure")]
    )
  ]
)
