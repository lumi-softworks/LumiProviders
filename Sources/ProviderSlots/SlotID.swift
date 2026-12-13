import Foundation

/// 语义槽位标识。
///
/// 插件只面向语义槽位贡献内容（"我是一个入口"、"我是一个工具项"），
/// 不面向物理区块（ActivityBar / 底部标签 / 窗口工具栏）。物理落位由
/// 宿主的布局描述决定，因此同一个槽位在不同平台可以渲染成不同区块。
///
/// 核心槽位见 `SlotID` 的扩展；App 私有的槽位用 `SlotID("自定义名")` 声明，
/// 不需要改动本模块。
public struct SlotID: RawRepresentable, Hashable, Sendable, CustomStringConvertible {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public init(_ rawValue: String) {
        self.rawValue = rawValue
    }

    public var description: String { rawValue }
}

public extension SlotID {
    /// 功能入口：macOS 渲染成 ActivityBar 竖栏入口，iOS 渲染成底部标签页。
    static let entry = SlotID("entry")

    /// 顶栏工具项：macOS 渲染成窗口工具栏项，iOS 渲染成导航栏项。
    static let toolbarItem = SlotID("toolbarItem")

    /// 底部状态栏项。
    static let statusItem = SlotID("statusItem")

    /// 侧栏（Rail）标签页。
    static let railTab = SlotID("railTab")

    /// 侧栏（Rail）分类区。
    static let railSection = SlotID("railSection")

    /// 侧栏（Rail）底部项。
    static let railBottomItem = SlotID("railBottomItem")

    /// 主内容区。
    static let content = SlotID("content")

    /// 根视图包裹层（把已组装的内容包一层，如 Toast 浮层）。
    static let rootOverlay = SlotID("rootOverlay")

    /// 设置页入口。
    static let settingEntry = SlotID("settingEntry")

    /// 关于 / 手册入口。
    static let docEntry = SlotID("docEntry")
}
