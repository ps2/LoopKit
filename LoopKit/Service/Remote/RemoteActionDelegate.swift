//
//  RemoteActionDelegate.swift
//  LoopKit
//
//  Created by Bill Gestrich on 3/19/23.
//  Copyright © 2023 LoopKit Authors. All rights reserved.
//

import Foundation

public protocol RemoteActionDelegate: AnyObject {
    func enactRemoteOverride(name: String, durationTime: TimeInterval?, remoteAddress: String) async throws
    func cancelRemoteOverride() async throws
    func deliverRemoteCarbs(amountInGrams: Double, absorptionTime: TimeInterval?, foodType: String?, startDate: Date?) async throws
    func deliverRemoteBolus(amountInUnits: Double, decisionId: UUID?) async throws
    /// Delivers a bolus for a remote command; the request is kept in the dose's metadata.
    func deliverRemoteBolus(amountInUnits: Double, decisionId: UUID?, request: DoseMetadata.RemoteRequest?) async throws
    /// Stops the bolus in progress for a remote command, as Loop's own Cancel does.
    /// Returns the stopped bolus (with the units delivered), or nil when none was running.
    func cancelRemoteBolus() async throws -> DoseEntry?
}

/// A remote action this Loop doesn't support.
public struct RemoteActionUnsupportedError: LocalizedError {
    public init() {}
    public var errorDescription: String? { LocalizedString("This version of Loop can't do that remotely.", comment: "Error when a remote action isn't supported") }
}

extension RemoteActionDelegate {
    public func deliverRemoteBolus(amountInUnits: Double, decisionId: UUID?, request: DoseMetadata.RemoteRequest?) async throws {
        try await deliverRemoteBolus(amountInUnits: amountInUnits, decisionId: decisionId)
    }

    public func cancelRemoteBolus() async throws -> DoseEntry? {
        throw RemoteActionUnsupportedError()
    }
}
