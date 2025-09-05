//
//  Test.swift
//  FeedKit
//
//  Created by Anthony Egerton on 4/9/2025.
//

import Testing
import Foundation
import FeedKit

struct PodcastTests {
  static func podcastFeeds() throws -> [URL] {
    try #require(Bundle.module.urls(forResourcesWithExtension: "feed", subdirectory: nil))
  }
  
  @Test("Can parse podcast feed", arguments: try podcastFeeds())
  func parsePodcastFeed(fileUrl: URL) throws {
    _ = try Feed(fileURL: fileUrl)
  }
}
