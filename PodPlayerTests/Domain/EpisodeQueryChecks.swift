import Foundation

@main
struct EpisodeQueryChecks {
    static func main() {
        let podcastID = UUID()
        let dated = EpisodeSummary(id: id(1), podcastID: podcastID, title: "Episode 2",
                                   publicationDate: Date(timeIntervalSince1970: 100),
                                   episodeNumber: 2, isLocallyAvailable: true)
        let undated = EpisodeSummary(id: id(2), podcastID: podcastID, title: "Episode 10",
                                     playbackState: .inProgress, isLocallyAvailable: true)
        let completed = EpisodeSummary(id: id(3), podcastID: podcastID, title: "Completed",
                                   playbackState: .completed, isLocallyAvailable: true)
        let skipped = EpisodeSummary(id: id(4), podcastID: podcastID, title: "Skipped",
                                     playbackState: .skipped, isLocallyAvailable: true)
        let remote = EpisodeSummary(id: id(5), podcastID: podcastID, title: "Remote")
        let other = EpisodeSummary(id: id(6), podcastID: UUID(), title: "Other",
                                    isLocallyAvailable: true)
        let episodes = [undated, completed, skipped, remote, other, dated]
        var query = EpisodeQuery(podcastID: podcastID, includedStates: EpisodeQuery.unfinished,
                                 locallyAvailableOnly: true)
        for sort in [EpisodeQuery.Sort.oldestFirst, .newestFirst, .episodeNumber, .title] {
            query.sort = sort
            precondition(query.apply(to: episodes).map(\.id) == [dated.id, undated.id])
        }
        query.sort = .dateImported
        precondition(query.apply(to: episodes.reversed()).map(\.id) == [dated.id, undated.id])
        print("Episode query checks passed")
    }

    private static func id(_ suffix: UInt8) -> UUID {
        UUID(uuid: (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, suffix))
    }
}
