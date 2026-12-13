// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "LumiProviders",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "ProviderActivityBar", targets: ["ProviderActivityBar"]),
        .library(name: "ProviderAppUpdate", targets: ["ProviderAppUpdate"]),
        .library(name: "ProviderAgentRules", targets: ["ProviderAgentRules"]),
        .library(name: "ProviderSkill", targets: ["ProviderSkill"]),
        .library(name: "ProviderConversationInput", targets: ["ProviderConversationInput"]),
        .library(name: "ProviderDeveloperMode", targets: ["ProviderDeveloperMode"]),
        .library(name: "ProviderOnboarding", targets: ["ProviderOnboarding"]),
        .library(name: "ProviderCommand", targets: ["ProviderCommand"]),
        .library(name: "ProviderContentView", targets: ["ProviderContentView"]),
        .library(name: "ProviderDocsView", targets: ["ProviderDocsView"]),
        .library(name: "ProviderMenuBar", targets: ["ProviderMenuBar"]),
        .library(name: "ProviderMobileTabBar", targets: ["ProviderMobileTabBar"]),
        .library(name: "MenuBarHostKit", targets: ["MenuBarHostKit"]),
        .library(name: "ProviderNetwork", targets: ["ProviderNetwork"]),
        .library(name: "ProviderProject", targets: ["ProviderProject"]),
        .library(name: "ProviderIdleTime", targets: ["ProviderIdleTime"]),
        .library(name: "ProviderRailView", targets: ["ProviderRailView"]),
        .library(name: "ProviderStatusBar", targets: ["ProviderStatusBar"]),
        .library(name: "ProviderPluginControl", targets: ["ProviderPluginControl"]),
        .library(name: "ProviderPluginManaging", targets: ["ProviderPluginManaging"]),
        .library(name: "ProviderRootView", targets: ["ProviderRootView"]),
        .library(name: "ProviderStorage", targets: ["ProviderStorage"]),
        .library(name: "ProviderDiskCache", targets: ["ProviderDiskCache"]),
        .library(name: "ProviderTheme", targets: ["ProviderTheme"]),
        .library(name: "ProviderToast", targets: ["ProviderToast"]),
        .library(name: "ProviderToolbar", targets: ["ProviderToolbar"]),
        .library(name: "PluginToolbar", targets: ["PluginToolbar"]),
        .library(name: "ProviderLogo", targets: ["ProviderLogo"]),
        .library(name: "ProviderUninstall", targets: ["ProviderUninstall"]),
        .library(name: "ProviderDiagnostics", targets: ["ProviderDiagnostics"]),
        .library(name: "ProviderPromptSuggestion", targets: ["ProviderPromptSuggestion"]),
        .library(name: "ProviderStore", targets: ["ProviderStore"]),
        .library(name: "ProviderConversation", targets: ["ProviderConversation"]),
        .library(name: "ProviderChatSection", targets: ["ProviderChatSection"]),
        .library(name: "ProviderSlots", targets: ["ProviderSlots"]),
    ],
    dependencies: [
        .package(url: "https://github.com/lumi-softworks/LumiKernel.git", from: "1.1.0"),
        .package(url: "https://github.com/lumi-softworks/LumiLogging.git", from: "1.0.1"),
        .package(url: "https://github.com/lumi-softworks/LumiLocalization.git", from: "1.0.1"),
        .package(url: "https://github.com/lumi-softworks/LumiUI.git", from: "1.11.1"),
        .package(url: "https://github.com/lumi-softworks/LumiKitLLM.git", from: "1.0.0"),
        .package(url: "https://github.com/lumi-softworks/LumiKitTestSupport.git", from: "1.0.0"),
        .package(url: "https://github.com/lumi-softworks/LumiProvidersLayout.git", from: "1.0.1"),
    ],
    targets: [
        .target(
            name: "ProviderCommand",
            path: "Sources/ProviderCommand"
        ),
        .testTarget(
            name: "ProviderCommandTests",
            dependencies: ["ProviderCommand"],
            path: "Tests/ProviderCommandTests"
        ),
        .target(
            name: "ProviderPluginControl",
            dependencies: [
                .product(name: "KernelCore", package: "LumiKernel"),
            ],
            path: "Sources/ProviderPluginControl"
        ),
        .testTarget(
            name: "ProviderPluginControlTests",
            dependencies: [
                "ProviderPluginControl",
                .product(name: "KernelCore", package: "LumiKernel"),
            ],
            path: "Tests/ProviderPluginControlTests"
        ),
        .target(
            name: "ProviderPluginManaging",
            dependencies: [
                .product(name: "KernelCore", package: "LumiKernel"),
                "ProviderPluginControl",
            ],
            path: "Sources/ProviderPluginManaging"
        ),
        .testTarget(
            name: "ProviderPluginManagingTests",
            dependencies: [
                "ProviderPluginManaging",
                "ProviderPluginControl",
                .product(name: "KernelCore", package: "LumiKernel"),
            ],
            path: "Tests/ProviderPluginManagingTests"
        ),
        .target(
            name: "ProviderRootView",
            dependencies: [
                .product(name: "LayoutRootView", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderRootView"
        ),
        .target(
            name: "ProviderContentView",
            dependencies: [
                .product(name: "LayoutContentView", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderContentView"
        ),
        .target(
            name: "ProviderDocsView",
            path: "Sources/ProviderDocsView"
        ),
        .testTarget(
            name: "ProviderDocsViewTests",
            dependencies: ["ProviderDocsView"],
            path: "Tests/ProviderDocsViewTests"
        ),
        .target(
            name: "ProviderMenuBar",
            dependencies: [
                .product(name: "LayoutMenuBar", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderMenuBar"
        ),
        .target(
            name: "ProviderMobileTabBar",
            dependencies: [
                .product(name: "LayoutMobileTabBar", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderMobileTabBar"
        ),
        .target(
            name: "MenuBarHostKit",
            path: "Sources/MenuBarHostKit"
        ),
        .testTarget(
            name: "MenuBarHostKitTests",
            dependencies: ["MenuBarHostKit"],
            path: "Tests/MenuBarHostKitTests"
        ),
        .target(
            name: "ProviderNetwork",
            path: "Sources/ProviderNetwork"
        ),
        .testTarget(
            name: "ProviderNetworkTests",
            dependencies: ["ProviderNetwork"],
            path: "Tests/ProviderNetworkTests"
        ),
        .target(
            name: "ProviderProject",
            dependencies: [
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
            ],
            path: "Sources/ProviderProject"
        ),
        .testTarget(
            name: "ProviderProjectTests",
            dependencies: ["ProviderProject"],
            path: "Tests/ProviderProjectTests"
        ),
        .target(
            name: "ProviderIdleTime",
            path: "Sources/ProviderIdleTime"
        ),
        .testTarget(
            name: "ProviderIdleTimeTests",
            dependencies: ["ProviderIdleTime"],
            path: "Tests/ProviderIdleTimeTests"
        ),
        .target(
            name: "ProviderRailView",
            dependencies: [
                .product(name: "LayoutRailView", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderRailView"
        ),
        .target(
            name: "ProviderStatusBar",
            dependencies: [
                .product(name: "LayoutStatusBar", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderStatusBar"
        ),
        .target(
            name: "ProviderStorage",
            dependencies: [
                .product(name: "KernelCore", package: "LumiKernel"),
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
            ],
            path: "Sources/ProviderStorage"
        ),
        .testTarget(
            name: "ProviderStorageTests",
            dependencies: [
                "ProviderStorage",
                .product(name: "KernelCore", package: "LumiKernel"),
            ],
            path: "Tests/ProviderStorageTests"
        ),
        .target(
            name: "ProviderDiskCache",
            dependencies: [
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
            ],
            path: "Sources/ProviderDiskCache"
        ),
        .testTarget(
            name: "ProviderDiskCacheTests",
            dependencies: ["ProviderDiskCache"],
            path: "Tests/ProviderDiskCacheTests"
        ),
        .target(
            name: "ProviderToast",
            dependencies: [
                .product(name: "LayoutToast", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderToast"
        ),
        .target(
            name: "ProviderTheme",
            path: "Sources/ProviderTheme",
            resources: [.process("../../Resources/Localizable.xcstrings")]
        ),
        .testTarget(
            name: "ProviderThemeTests",
            dependencies: ["ProviderTheme"],
            path: "Tests/ProviderThemeTests"
        ),
        .target(
            name: "ProviderToolbar",
            dependencies: [
                .product(name: "LayoutToolbar", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderToolbar"
        ),
        .target(
            name: "PluginToolbar",
            dependencies: [
                .product(name: "KernelCore", package: "LumiKernel"),
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
                "ProviderPluginManaging",
                .product(name: "LayoutToolbar", package: "LumiProvidersLayout"),
            ],
            path: "Sources/PluginToolbar"
        ),
        .testTarget(
            name: "PluginToolbarTests",
            dependencies: [
                "PluginToolbar",
                "ProviderPluginManaging",
                .product(name: "LayoutToolbar", package: "LumiProvidersLayout"),
                .product(name: "KernelCore", package: "LumiKernel"),
            ],
            path: "Tests/PluginToolbarTests"
        ),
        .target(
            name: "ProviderLogo",
            dependencies: [
                .product(name: "LayoutLogo", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderLogo"
        ),
        .target(
            name: "ProviderActivityBar",
            dependencies: [
                .product(name: "LayoutActivityBar", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderActivityBar"
        ),
        .target(
            name: "ProviderAppUpdate",
            path: "Sources/ProviderAppUpdate"
        ),
        .testTarget(
            name: "ProviderAppUpdateTests",
            dependencies: ["ProviderAppUpdate"],
            path: "Tests/ProviderAppUpdateTests"
        ),
        .target(
            name: "ProviderAgentRules",
            path: "Sources/ProviderAgentRules"
        ),
        .testTarget(
            name: "ProviderAgentRulesTests",
            dependencies: ["ProviderAgentRules"],
            path: "Tests/ProviderAgentRulesTests"
        ),
        .target(
            name: "ProviderSkill",
            dependencies: [
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
            ],
            path: "Sources/ProviderSkill"
        ),
        .testTarget(
            name: "ProviderSkillTests",
            dependencies: ["ProviderSkill"],
            path: "Tests/ProviderSkillTests"
        ),
        .target(
            name: "ProviderConversationInput",
            dependencies: [
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
            ],
            path: "Sources/ProviderConversationInput"
        ),
        .testTarget(
            name: "ProviderConversationInputTests",
            dependencies: ["ProviderConversationInput"],
            path: "Tests/ProviderConversationInputTests"
        ),
        .target(
            name: "ProviderDeveloperMode",
            path: "Sources/ProviderDeveloperMode"
        ),
        .testTarget(
            name: "ProviderDeveloperModeTests",
            dependencies: ["ProviderDeveloperMode"],
            path: "Tests/ProviderDeveloperModeTests"
        ),
        .target(
            name: "ProviderOnboarding",
            path: "Sources/ProviderOnboarding"
        ),
        .testTarget(
            name: "ProviderOnboardingTests",
            dependencies: ["ProviderOnboarding"],
            path: "Tests/ProviderOnboardingTests"
        ),
        .target(
            name: "ProviderUninstall",
            path: "Sources/ProviderUninstall"
        ),
        .testTarget(
            name: "ProviderUninstallTests",
            dependencies: ["ProviderUninstall"],
            path: "Tests/ProviderUninstallTests"
        ),
        .target(
            name: "ProviderDiagnostics",
            path: "Sources/ProviderDiagnostics"
        ),
        .testTarget(
            name: "ProviderDiagnosticsTests",
            dependencies: ["ProviderDiagnostics"],
            path: "Tests/ProviderDiagnosticsTests"
        ),
        .target(
            name: "ProviderPromptSuggestion",
            path: "Sources/ProviderPromptSuggestion"
        ),
        .testTarget(
            name: "ProviderPromptSuggestionTests",
            dependencies: ["ProviderPromptSuggestion"],
            path: "Tests/ProviderPromptSuggestionTests"
        ),
        .target(
            name: "ProviderStore",
            path: "Sources/ProviderStore"
        ),
        .testTarget(
            name: "ProviderStoreTests",
            dependencies: ["ProviderStore"],
            path: "Tests/ProviderStoreTests"
        ),
        .target(
            name: "ProviderConversation",
            dependencies: [
                .product(name: "LumiLoggingKit", package: "LumiLogging"),
                .product(name: "KitLLM", package: "LumiKitLLM"),
                .product(name: "KitTestIsolation", package: "LumiKitTestSupport"),
            ],
            path: "Sources/ProviderConversation"
        ),
        .testTarget(
            name: "ProviderConversationTests",
            dependencies: [
                "ProviderConversation",
                .product(name: "KitLLM", package: "LumiKitLLM"),
                .product(name: "KitTestSupport", package: "LumiKitTestSupport"),
            ],
            path: "Tests/ProviderConversationTests"
        ),
        .target(
            name: "ProviderChatSection",
            dependencies: [
                .product(name: "LumiUI", package: "LumiUI"),
                "ProviderConversation",
            ],
            path: "Sources/ProviderChatSection"
        ),
        .testTarget(
            name: "ProviderChatSectionTests",
            dependencies: [
                "ProviderChatSection",
                "ProviderConversation",
                .product(name: "LumiUI", package: "LumiUI"),
            ],
            path: "Tests/ProviderChatSectionTests"
        ),
        .target(
            name: "ProviderSlots",
            dependencies: [
                .product(name: "LayoutSlots", package: "LumiProvidersLayout"),
            ],
            path: "Sources/ProviderSlots"
        ),
    ]
)
