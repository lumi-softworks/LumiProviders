import SwiftUI

/// 槽位内的落位方向（工具项 / 状态项等有左右之分的区块使用）。
public enum SlotPlacement: String, Sendable, Hashable {
    case leading
    case center
    case trailing
}

/// 贡献内容的三种形态。
///
/// 形态决定宿主如何渲染它，槽位决定它出现在哪里：
/// - `item`：一个视图（工具项、状态项、侧栏项…）；
/// - `entry`：一个带标题图标的入口，激活后展示 `makeContent` 的内容；
/// - `wrapper`：把已组装的内容整体包一层（根视图浮层、Toast 等）。
public enum SlotPayload {
    case item(makeView: @MainActor () -> AnyView)
    case entry(
        title: String,
        systemImage: String,
        makeContent: @MainActor () -> AnyView,
        activate: (@MainActor () -> Void)?,
        deactivate: (@MainActor () -> Void)?
    )
    case wrapper(wrap: @MainActor (AnyView) -> AnyView)
}

/// 一条槽位贡献。
///
/// 插件唯一需要理解的数据结构：声明「我往哪个语义槽位、以什么身份、
/// 在哪些平台、贡献什么」。物理落位、排序渲染、激活切换全部由宿主布局负责。
@MainActor
public struct SlotContribution: Identifiable {
    /// 稳定标识；同一槽位内重复贡献同 id 会覆盖旧贡献。
    public let id: String

    /// 目标语义槽位。
    public let slot: SlotID

    /// 贡献方插件 id；宿主据此在插件停用时批量撤回。
    public let ownerPluginID: String

    /// 槽位内排序权重（升序）。
    public var order: Int

    /// 生效平台；默认全平台。
    public var platforms: SlotPlatforms

    /// 左右落位；仅工具项 / 状态项等区块使用。
    public var placement: SlotPlacement?

    /// 分类标识；宿主可按分类过滤（例如工具栏只展示某些分类）。
    public var category: String?

    /// 入口激活时是否保留主内容区顶部的 Content Header（文件标签条）。
    public var preservesContentHeader: Bool

    /// 入口激活时是否保留主内容区底部的 Content Footer。
    public var preservesContentFooter: Bool

    /// 贡献内容。
    public let payload: SlotPayload

    public init(
        id: String,
        slot: SlotID,
        ownerPluginID: String,
        order: Int = 0,
        platforms: SlotPlatforms = .all,
        placement: SlotPlacement? = nil,
        category: String? = nil,
        preservesContentHeader: Bool = false,
        preservesContentFooter: Bool = false,
        payload: SlotPayload
    ) {
        self.id = id
        self.slot = slot
        self.ownerPluginID = ownerPluginID
        self.order = order
        self.platforms = platforms
        self.placement = placement
        self.category = category
        self.preservesContentHeader = preservesContentHeader
        self.preservesContentFooter = preservesContentFooter
        self.payload = payload
    }
}

public extension SlotContribution {
    /// 贡献一个视图项（工具项 / 状态项 / 侧栏项）。
    static func item(
        id: String,
        slot: SlotID,
        ownerPluginID: String,
        order: Int = 0,
        platforms: SlotPlatforms = .all,
        placement: SlotPlacement? = nil,
        category: String? = nil,
        makeView: @escaping @MainActor () -> AnyView
    ) -> SlotContribution {
        SlotContribution(
            id: id,
            slot: slot,
            ownerPluginID: ownerPluginID,
            order: order,
            platforms: platforms,
            placement: placement,
            category: category,
            payload: .item(makeView: makeView)
        )
    }

    /// 贡献一个入口（ActivityBar 入口 / 底部标签 / 侧栏标签）。
    static func entry(
        id: String,
        slot: SlotID = .entry,
        ownerPluginID: String,
        order: Int = 0,
        platforms: SlotPlatforms = .all,
        title: String,
        systemImage: String,
        preservesContentHeader: Bool = false,
        preservesContentFooter: Bool = false,
        makeContent: @escaping @MainActor () -> AnyView,
        activate: (@MainActor () -> Void)? = nil,
        deactivate: (@MainActor () -> Void)? = nil
    ) -> SlotContribution {
        SlotContribution(
            id: id,
            slot: slot,
            ownerPluginID: ownerPluginID,
            order: order,
            platforms: platforms,
            preservesContentHeader: preservesContentHeader,
            preservesContentFooter: preservesContentFooter,
            payload: .entry(
                title: title,
                systemImage: systemImage,
                makeContent: makeContent,
                activate: activate,
                deactivate: deactivate
            )
        )
    }

    /// 贡献一层根视图包裹。
    static func wrapper(
        id: String,
        slot: SlotID = .rootOverlay,
        ownerPluginID: String,
        order: Int = 0,
        platforms: SlotPlatforms = .all,
        wrap: @escaping @MainActor (AnyView) -> AnyView
    ) -> SlotContribution {
        SlotContribution(
            id: id,
            slot: slot,
            ownerPluginID: ownerPluginID,
            order: order,
            platforms: platforms,
            payload: .wrapper(wrap: wrap)
        )
    }
}
