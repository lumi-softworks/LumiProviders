import SwiftUI
import Testing
@testable import ProviderSlots

@Suite("ProviderSlots")
@MainActor
struct DefaultSlotProvidingTests {

    private func item(
        _ id: String,
        slot: SlotID = .toolbarItem,
        owner: String = "plugin.a",
        order: Int = 0,
        platforms: SlotPlatforms = .all
    ) -> SlotContribution {
        .item(
            id: id,
            slot: slot,
            ownerPluginID: owner,
            order: order,
            platforms: platforms,
            makeView: { AnyView(EmptyView()) }
        )
    }

    @Test("按 order 排序，同 order 保持登记先后")
    func contributionsAreSortedStably() {
        let provider = DefaultSlotProviding()

        provider.contribute(item("c", order: 20))
        provider.contribute(item("a", order: 10))
        provider.contribute(item("b", order: 10))

        #expect(provider.contributions(in: .toolbarItem).map(\.id) == ["a", "b", "c"])
    }

    @Test("同槽位同 id 覆盖旧贡献并保持原位置")
    func sameIDOverridesInPlace() {
        let provider = DefaultSlotProviding()

        provider.contribute(item("a", order: 10))
        provider.contribute(item("b", order: 10))
        provider.contribute(item("a", owner: "plugin.b", order: 10))

        let contributions = provider.contributions(in: .toolbarItem)
        #expect(contributions.map(\.id) == ["a", "b"])
        #expect(contributions.first?.ownerPluginID == "plugin.b")
    }

    @Test("不同槽位的同 id 互不覆盖")
    func sameIDInDifferentSlotsCoexist() {
        let provider = DefaultSlotProviding()

        provider.contribute(item("a", slot: .toolbarItem))
        provider.contribute(item("a", slot: .statusItem))

        #expect(provider.contributions(in: .toolbarItem).count == 1)
        #expect(provider.contributions(in: .statusItem).count == 1)
    }

    @Test("按 owner 批量撤回并通知受影响的槽位")
    func withdrawByOwnerNotifiesAffectedSlots() {
        let provider = DefaultSlotProviding()
        var events: [SlotEvent] = []
        let handle = provider.addSlotObserver { events.append($0) }

        provider.contribute(item("a", slot: .toolbarItem, owner: "plugin.a"))
        provider.contribute(item("b", slot: .statusItem, owner: "plugin.a"))
        provider.contribute(item("c", slot: .toolbarItem, owner: "plugin.b"))
        events.removeAll()

        provider.withdraw(owner: "plugin.a")

        #expect(provider.contributions(in: .toolbarItem).map(\.id) == ["c"])
        #expect(provider.contributions(in: .statusItem).isEmpty)
        #expect(Set(events) == Set([.changed(.toolbarItem), .changed(.statusItem)]))
        handle.cancel()
    }

    @Test("撤回不存在的 owner 不发事件")
    func withdrawingUnknownOwnerIsSilent() {
        let provider = DefaultSlotProviding()
        var events: [SlotEvent] = []
        let handle = provider.addSlotObserver { events.append($0) }

        provider.withdraw(owner: "plugin.missing")

        #expect(events.isEmpty)
        handle.cancel()
    }

    @Test("按 id 与 owner 精确撤回")
    func withdrawSingleContribution() {
        let provider = DefaultSlotProviding()

        provider.contribute(item("a", owner: "plugin.a"))
        provider.contribute(item("b", owner: "plugin.a"))
        provider.withdraw(id: "a", owner: "plugin.a")

        #expect(provider.contributions(in: .toolbarItem).map(\.id) == ["b"])
    }

    @Test("当前平台不生效的贡献不出现在槽位结果里")
    func platformFilteredContributionsAreHidden() {
        let provider = DefaultSlotProviding()
        let otherPlatform: SlotPlatforms = SlotPlatforms.current == .macOS ? .iOS : .macOS

        provider.contribute(item("hidden", platforms: otherPlatform))
        provider.contribute(item("visible", platforms: .all))

        #expect(provider.contributions(in: .toolbarItem).map(\.id) == ["visible"])
        #expect(provider.allContributions.count == 2)
    }

    @Test("观察者句柄取消后不再收到事件")
    func cancelledObserverStopsReceiving() {
        let provider = DefaultSlotProviding()
        var events: [SlotEvent] = []
        let handle = provider.addSlotObserver { events.append($0) }

        handle.cancel()
        provider.contribute(item("a"))

        #expect(events.isEmpty)
    }
}
