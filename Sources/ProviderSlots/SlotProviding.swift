import Foundation

/// 槽位注册表变更事件。
@MainActor
public enum SlotEvent: Hashable {
    /// 某个槽位的贡献集合发生变化（新增 / 覆盖 / 撤回）。
    case changed(SlotID)
}

@MainActor
public protocol SlotObserverHandle: AnyObject {
    func cancel()
}

/// 槽位注册表：插件贡献的唯一入口。
///
/// 插件在 `onBoot` / `onEnable` 里 `contribute(_:)`，在 `onDisable` /
/// `onShutdown` 里 `withdraw(owner:)`；宿主布局观察本注册表，把贡献
/// 渲染到各平台对应的物理区块。注册表本身不渲染任何视图。
@MainActor
public protocol SlotProviding: AnyObject {
    /// 登记（或覆盖）一条贡献。同一槽位内同 id 覆盖旧贡献。
    func contribute(_ contribution: SlotContribution)

    /// 撤回某个插件登记的全部贡献。
    func withdraw(owner: String)

    /// 撤回某个插件登记的指定贡献。
    func withdraw(id: String, owner: String)

    /// 当前平台上某个槽位的贡献，按 `order` 升序（同 order 保持登记先后）。
    func contributions(in slot: SlotID) -> [SlotContribution]

    /// 全部已登记贡献（含当前平台不生效的），按槽位与 `order` 升序。
    var allContributions: [SlotContribution] { get }

    /// 注册变更观察者。调用方必须持有返回的句柄。
    @discardableResult
    func addSlotObserver(
        _ callback: @escaping (SlotEvent) -> Void
    ) -> any SlotObserverHandle
}

public extension SlotProviding {
    @discardableResult
    func addSlotObserver(
        _ callback: @escaping (SlotEvent) -> Void
    ) -> any SlotObserverHandle {
        NoopSlotObserverHandle()
    }
}

@MainActor
private final class NoopSlotObserverHandle: SlotObserverHandle {
    func cancel() {}
}
