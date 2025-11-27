//
//  AblyService.swift
//  RollerDerbyApp
//
//  Created by Fiona Barron on 11/27/25.
//

// AblyService.swift
// (Swift file)

import Foundation
import Ably
import UIKit

final class AblyService: ObservableObject {
    static let shared = AblyService()

    private(set) var realtime: ARTRealtime
    private var channels: [String: ARTRealtimeChannel] = [:]

    @Published var isConnected: Bool = false

    private init() {
        let options = ARTClientOptions()
        options.key = "Prmy6A.pJ_Uzw:03zRo8QHX8Bb-avEW_-Nyh_iZ4scvkMte8v653blVYY" // << Replace with your Ably API Key (use token auth in prod)
        options.clientId = UIDevice.current.identifierForVendor?.uuidString ?? UUID().uuidString

        realtime = ARTRealtime(options: options)

        realtime.connection.on { [weak self] stateChange in
            DispatchQueue.main.async {
                self?.isConnected = (stateChange.current == .connected)
                print("Ably connection state: \(stateChange.current)")
            }
        }
    }

    func channel(_ name: String) -> ARTRealtimeChannel {
        if let ch = channels[name] { return ch }
        let ch = realtime.channels.get(name)
        channels[name] = ch
        return ch
    }

    func subscribe(channelName: String, eventName: String? = nil, callback: @escaping (ARTMessage) -> Void) {
        let ch = channel(channelName)
        if let event = eventName {
            ch.subscribe(event, callback: callback)
        } else {
            ch.subscribe(callback)
        }
    }

    func publish(channelName: String, eventName: String, data: Any, callback: ((ARTErrorInfo?) -> Void)? = nil) {
        let ch = channel(channelName)
        ch.publish(eventName, data: data, callback: callback)
    }
}
