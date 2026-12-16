import Foundation

enum PlaybackState: String, CaseIterable {
    case neverPlayed, inProgress, completed, skipped
}

struct EpisodeSummary: Identifiable, Equatable {
    let id: UUID
    let podcastID: UUID
    let title: String
    var publicationDate: Date?
    var importedAt: Date?
    var episodeNumber: Int?
    var seasonNumber: Int?
    var duration: TimeInterval?
    var playbackState: PlaybackState = .neverPlayed
    var isLocallyAvailable = false
}

struct EpisodeQuery {
    enum Sort {
        case oldestFirst, newestFirst, episodeNumber, title, duration, dateImported
    }

    static let unfinished: Set<PlaybackState> = [.neverPlayed, .inProgress]

    var podcastID: UUID?
    var includedStates = Set(PlaybackState.allCases)
    var locallyAvailableOnly = false
    var sort: Sort = .oldestFirst

    func apply(to episodes: [EpisodeSummary]) -> [EpisodeSummary] {
        episodes.filter { episode in
            (podcastID == nil || podcastID == episode.podcastID)
                && includedStates.contains(episode.playbackState)
                && (!locallyAvailableOnly || episode.isLocallyAvailable)
        }.sorted { left, right in
            let order: ComparisonResult
            switch sort {
            case .oldestFirst:
                order = compare(left.publicationDate, right.publicationDate)
            case .newestFirst:
                order = compare(left.publicationDate, right.publicationDate, descending: true)
            case .episodeNumber:
                let seasonOrder = compare(left.seasonNumber ?? 0, right.seasonNumber ?? 0)
                if left.episodeNumber != nil && right.episodeNumber != nil && seasonOrder != .orderedSame {
                    order = seasonOrder
                } else {
                    order = compare(left.episodeNumber, right.episodeNumber)
                }
            case .title:
                order = left.title.compare(right.title, options: [.caseInsensitive, .numeric],
                                           locale: Locale(identifier: "en_US_POSIX"))
            case .duration:
                order = compare(left.duration.flatMap { $0.isFinite ? $0 : nil },
                                right.duration.flatMap { $0.isFinite ? $0 : nil })
            case .dateImported:
                order = compare(left.importedAt, right.importedAt, descending: true)
            }
            if order == .orderedSame {
                return left.id.uuidString < right.id.uuidString
            }
            return order == .orderedAscending
        }
    }

    private func compare<Value: Comparable>(
        _ left: Value?, _ right: Value?, descending: Bool = false
    ) -> ComparisonResult {
        switch (left, right) {
        case (nil, nil): return .orderedSame
        case (nil, _): return .orderedDescending
        case (_, nil): return .orderedAscending
        case let (left?, right?):
            if left == right { return .orderedSame }
            return (descending ? left > right : left < right) ? .orderedAscending : .orderedDescending
        }
    }
}
