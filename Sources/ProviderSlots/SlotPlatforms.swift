import Foundation

/// 槽位贡献在哪些平台生效。
///
/// 插件用它在**不写 `#if os(...)`** 的前提下声明平台可见性：贡献一次登记，
/// 各平台布局按自己的认识决定是否渲染。
public struct SlotPlatforms: OptionSet, Sendable, Hashable {
    public let rawValue: Int

    public init(rawValue: Int) {
        self.rawValue = rawValue
    }

    public static let macOS = SlotPlatforms(rawValue: 1 << 0)
    public static let iOS = SlotPlatforms(rawValue: 1 << 1)
    public static let visionOS = SlotPlatforms(rawValue: 1 << 2)

    public static let all: SlotPlatforms = [.macOS, .iOS, .visionOS]

    /// 当前编译目标对应的平台。
    public static var current: SlotPlatforms {
        #if os(macOS)
        return .macOS
        #elseif os(iOS)
        return .iOS
        #elseif os(visionOS)
        return .visionOS
        #else
        return []
        #endif
    }

    /// 是否在当前编译目标上生效。
    public var isAvailableOnCurrentPlatform: Bool {
        !isDisjoint(with: .current)
    }
}
