import Foundation

/// `SlotProviding` 的默认实现：内存注册表 + 观察者通知。
///
/// 排序规则：`order` 升序，同 `order` 保持登记先后（稳定排序），
/// 覆盖同 id 贡献时沿用原登记位置，避免插件刷新内容导致条目跳动。
@MainActor
public final class DefaultSlotProviding: SlotProviding {
    private struct Entry {
        let contribution: SlotContribution
        let sequence: Int
    }

    private var entries: [Entry] = []
    private var nextSequence = 0
    private var observers: [UUID: (SlotEvent) -> Void] = [:]

    public init() {}

    public var allContributions: [SlotContribution] {
        entries
            .sorted { lhs, rhs in
                if lhs.contribution.slot.rawValue != rhs.contribution.slot.rawValue {
                    return lhs.contribution.slot.rawValue < rhs.contribution.slot.rawValue
                }
                if lhs.contribution.order != rhs.contribution.order {
                    return lhs.contribution.order < rhs.contribution.order
                }
                return lhs.sequence < rhs.sequence
            }
            .map(\.contribution)
    }

    public func contributions(in slot: SlotID) -> [SlotContribution] {
        entries
            .filter { $0.contribution.slot == slot && $0.contribution.platforms.isAvailableOnCurrentPlatform }
            .sorted { lhs, rhs in
                if lhs.contribution.order != rhs.contribution.order {
                    return lhs.contribution.order < rhs.contribution.order
                }
                return lhs.sequence < rhs.sequence
            }
            .map(\.contribution)
    }

    public func contribute(_ contribution: SlotContribution) {
        if let index = entries.firstIndex(where: {
            $0.contribution.slot == contribution.slot && $0.contribution.id == contribution.id
        }) {
            entries[index] = Entry(contribution: contribution, sequence: entries[index].sequence)
        } else {
            entries.append(Entry(contribution: contribution, sequence: nextSequence))
            nextSequence += 1
        }
        notify(.changed(contribution.slot))
    }

    public func withdraw(owner: String) {
        let affected = Set(entries.filter { $0.contribution.ownerPluginID == owner }.map(\.contribution.slot))
        guard !affected.isEmpty else { return }
        entries.removeAll { $0.contribution.ownerPluginID == owner }
        for slot in affected {
            notify(.changed(slot))
        }
    }

    public func withdraw(id: String, owner: String) {
        guard let index = entries.firstIndex(where: {
            $0.contribution.id == id && $0.contribution.ownerPluginID == owner
        }) else { return }
        let slot = entries[index].contribution.slot
        entries.remove(at: index)
        notify(.changed(slot))
    }

    @discardableResult
    public func addSlotObserver(
        _ callback: @escaping (SlotEvent) -> Void
    ) -> any SlotObserverHandle {
        let id = UUID()
        observers[id] = callback
        return Handle { [weak self] in
            self?.observers.removeValue(forKey: id)
        }
    }

    private func notify(_ event: SlotEvent) {
        for callback in observers.values {
            callback(event)
        }
    }

    @MainActor
    private final class Handle: SlotObserverHandle {
        private let onCancel: () -> Void

        init(onCancel: @escaping () -> Void) {
            self.onCancel = onCancel
        }

        func cancel() {
            onCancel()
        }
    }
}
