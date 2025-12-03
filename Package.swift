// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "FeedKit",
  platforms: [
    .macOS(.v12),
    .iOS(.v15),
    .watchOS(.v8),
    .tvOS(.v15),
    .visionOS(.v1)
  ],
  products: [
    .library(
      name: "FeedKit",
      targets: [
        "FeedKit"
      ]
    ),
    .library(
      name: "XMLKit",
      targets: [
        "XMLKit"
      ]
    )
  ],
  targets: [
    .target(
      name: "XMLKit"
    ),
    .testTarget(
      name: "XMLKitTests",
      dependencies: ["XMLKit"],
      resources: [
        .process("Resources/xml/Sample.xml")
      ]
    ),
    .target(
      name: "FeedKit",
      dependencies: [
        "XMLKit"
      ]
    ),
    .testTarget(
      name: "FeedKitTests",
      dependencies: [
        "FeedKit"
      ],
      resources: [
        .process("Resources/json/feed.json"),
        .process("Resources/xml/Ampersand.xml"),
        .process("Resources/xml/Atom + XHTML.xml"),
        .process("Resources/xml/Atom.xml"),
        .process("Resources/xml/AtomMedia.xml"),
        .process("Resources/xml/Content.xml"),
        .process("Resources/xml/FeedNotFound.xml"),
        .process("Resources/xml/RSS.xml"),
        .process("Resources/xml/RSSDC.xml"),
        .process("Resources/xml/AtomDC.xml"),
        .process("Resources/xml/RSSAtom.xml"),
        .process("Resources/xml/Media.xml"),
        .process("Resources/xml/Syndication.xml"),
        .process("Resources/xml/iTunes.xml"),
        .process("Resources/xml/YouTube.xml")
      ]
    ),
    .testTarget(
      name: "PodcastFeedTests",
      dependencies: [
        "FeedKit"
      ],
      resources: [
        .process("Resources/Feeds/http-feed-launchedfm-com.feed"),
        .process("Resources/Feeds/http-feeds-codenewbie-org-cnpodcast-xml.feed"),
        .process("Resources/Feeds/http-mp3s-nashownotes-com-pc20rss-xml.feed"),
        .process("Resources/Feeds/http-scripting-com-podcast-xml.feed"),
        .process("Resources/Feeds/https-1evriw-podcaster-de-software-architektur-im-stream-rss.feed"),
        .process("Resources/Feeds/https-anchor-fm-s-572fc68-podcast-rss.feed"),
        .process("Resources/Feeds/https-anchor-fm-s-ee484c90-podcast-rss.feed"),
        .process("Resources/Feeds/https-anchor-fm-s-f6ff6c24-podcast-rss.feed"),
        .process("Resources/Feeds/https-anchor-fm-s-f6891d6c-podcast-rss.feed"),
        .process("Resources/Feeds/https-anchor-fm-s-fa967918-podcast-rss.feed"),
        .process("Resources/Feeds/https-anchor-fm-s-ff1a8d58-podcast-rss.feed"),
        .process("Resources/Feeds/https-api-substack-com-feed-podcast-458709-rss.feed"),
        .process("Resources/Feeds/https-api-substack-com-feed-podcast-1744395-rss.feed"),
        .process("Resources/Feeds/https-atp-fm-bootleg-rlqrk9rtte7t.feed"),
        .process("Resources/Feeds/https-atp-fm-rss-rlqrk9rtte7t.feed"),
        .process("Resources/Feeds/https-atp-fm-specials-rlqrk9rtte7t.feed"),
        .process("Resources/Feeds/https-audioboom-com-channels-5128892-rss.feed"),
        .process("Resources/Feeds/https-changelog-fm-rss.feed"),
        .process("Resources/Feeds/https-coder-show-rss.feed"),
        .process("Resources/Feeds/https-coreint-org-podcast-xml.feed"),
        .process("Resources/Feeds/https-feed-podbean-com-helloqg-feed-xml.feed"),
        .process("Resources/Feeds/https-feed-podbean-com-killjamesbondpod-feed-xml.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-64e387653cabbc001153a5a5.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-664fde3eda02bb0012bad909.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-669e841060b0ed46da3b1441.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-6414da1f9a87fc0011e7a8ee.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-7894440f-2fdd-4df7-99d8-031def936196.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-burnoutadifferentkindofgapyear.feed"),
        .process("Resources/Feeds/https-feeds-acast-com-public-shows-no-wrong-answers.feed"),
        .process("Resources/Feeds/https-feeds-blubrry-com-feeds-raywenderlich-xml.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-276133-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-1411126-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-1501960-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-1714721-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-2040953-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-2105583-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-2222783-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-2246914-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-2396236-rss.feed"),
        .process("Resources/Feeds/https-feeds-buzzsprout-com-2441752-rss.feed"),
        .process("Resources/Feeds/https-feeds-castos-com-kdjw1.feed"),
        .process("Resources/Feeds/https-feeds-libsyn-com-469701-rss.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-20k.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-australian-retirement-podcast.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-ESP3981692856.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-lateralcast.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-LI3617121267.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-NETFLIX2608127680.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-search-engine.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-severance-ben-adam.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-SIXMSB5088139739.feed"),
        .process("Resources/Feeds/https-feeds-megaphone-fm-wwo4842114073.feed"),
        .process("Resources/Feeds/https-feeds-redcircle-com-ac5e79a4-0405-49a3-af2c-02c37f0b3879.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-0T4plG50.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-9wMig-EC.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-82FI35Px.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-A7fI4ltj.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-ASAdCBih.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-dHoohVNH.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-ksGYZ-Z3.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-l2i9YnTd.feed"),
        .process("Resources/Feeds/https-feeds-simplecast-com-pLQIKaZZ.feed"),
        .process("Resources/Feeds/https-feeds-soundcloud-com-users-soundcloud-users-215740450-sounds-rss.feed"),
        .process("Resources/Feeds/https-feeds-soundcloud-com-users-soundcloud-users-258266127-sounds-rss.feed"),
        .process("Resources/Feeds/https-feeds-transistor-fm-compile-swift.feed"),
        .process("Resources/Feeds/https-feeds-transistor-fm-empowerapps-show.feed"),
        .process("Resources/Feeds/https-feeds-transistor-fm-going-indie-with-antoine-van-der-lee.feed"),
        .process("Resources/Feeds/https-feeds-transistor-fm-ios-dev-break.feed"),
        .process("Resources/Feeds/https-feeds-transistor-fm-oxide-and-friends.feed"),
        .process("Resources/Feeds/https-feeds-transistor-fm-swift-package-indexing.feed"),
        .process("Resources/Feeds/https-feeds-us-east-1-linodeobjects-com-office-office-xml.feed"),
        .process("Resources/Feeds/https-feeds-zencastr-com-f-oSn1i316-rss.feed"),
        .process("Resources/Feeds/https-files-wezm-net-atprewind-rss.feed"),
        .process("Resources/Feeds/https-gkeenan-co-avgab-format-rss.feed"),
        .process("Resources/Feeds/https-indiedevpodcast-podomatic-com-rss2-xml.feed"),
        .process("Resources/Feeds/https-itshipped-fm-feed.feed"),
        .process("Resources/Feeds/https-jellystyle-com-rss.feed"),
        .process("Resources/Feeds/https-justin-searls-co-podcasts-breaking-change-xml.feed"),
        .process("Resources/Feeds/https-lexfridman-com-feed-podcast.feed"),
        .process("Resources/Feeds/https-link-chtbl-com-corecursive-id-corecursive-platform-rss.feed"),
        .process("Resources/Feeds/https-maxfrequency-libsyn-com-rss.feed"),
        .process("Resources/Feeds/https-museapp-com-podcast-rss.feed"),
        .process("Resources/Feeds/https-musicforprogramming-net-rss-xml.feed"),
        .process("Resources/Feeds/https-omny-fm-shows-prime-timewithbecwilson-playlists-podcast-rss.feed"),
        .process("Resources/Feeds/https-onj-me-media-stroongecast-feed-xml.feed"),
        .process("Resources/Feeds/https-overtiredpod-com-feed-podcast.feed"),
        .process("Resources/Feeds/https-photoactive-fireside-fm-rss.feed"),
        .process("Resources/Feeds/https-pinecast-com-feed-slices-the-deep-dish-swift-pod.feed"),
        .process("Resources/Feeds/https-podcast-play-date-index-xml.feed"),
        .process("Resources/Feeds/https-podcasts-files-bbci-co-uk-w13xttx2-rss.feed"),
        .process("Resources/Feeds/https-podfeet-com-ccatp-ccatp-rss-xml.feed"),
        .process("Resources/Feeds/https-rss-acast-com-the-chaser-report.feed"),
        .process("Resources/Feeds/https-rss-art19-com-brooklyn-nine-nine-the-podcast.feed"),
        .process("Resources/Feeds/https-rss-art19-com-factually-with-adam-conover.feed"),
        .process("Resources/Feeds/https-rss-art19-com-foundation-the-official-podcast.feed"),
        .process("Resources/Feeds/https-rss-art19-com-rad-80s-90s-history.feed"),
        .process("Resources/Feeds/https-rss-art19-com-the-expanse.feed"),
        .process("Resources/Feeds/https-rss-art19-com-the-good-place-the-podcast.feed"),
        .process("Resources/Feeds/https-rss-art19-com-the-rebound.feed"),
        .process("Resources/Feeds/https-selfhosted-show-rss.feed"),
        .process("Resources/Feeds/https-shipit-show-rss.feed"),
        .process("Resources/Feeds/https-softwaremisadventures-libsyn-com-rss.feed"),
        .process("Resources/Feeds/https-stacktracepodcast-fm-feed-rss.feed"),
        .process("Resources/Feeds/https-swiftbysundell-com-podcast-rss.feed"),
        .process("Resources/Feeds/https-swifttoolkit-dev-dev-conversations-feed-rss.feed"),
        .process("Resources/Feeds/https-techmeme-com-techmeme-ride-home-feed.feed"),
        .process("Resources/Feeds/https-timetable-manton-org-podcast-xml.feed"),
        .process("Resources/Feeds/https-www-babylonpodcast-com-feed-podcast.feed"),
        .process("Resources/Feeds/https-www-kodeco-com-443-feed-podcast.feed"),
        .process("Resources/Feeds/https-www-localfirst-fm-feed.feed"),
        .process("Resources/Feeds/https-www-omnycontent-com-d-playlist-e73c998e-6e60-432f-8610-ae210140c5b1-45294c.feed"),
        .process("Resources/Feeds/https-www-omnycontent-com-d-playlist-e73c998e-6e60-432f-8610-ae210140c5b1-cf0c25.feed"),
        .process("Resources/Feeds/https-www-relay-fm-mpu-feed.feed"),
        .process("Resources/Feeds/https-www-relay-fm-radar-feed.feed"),
        .process("Resources/Feeds/https-www-relay-fm-tc-feed.feed"),
        .process("Resources/Feeds/https-www-spreaker-com-show-6019906-episodes-feed.feed"),
        .process("Resources/Feeds/https-www-unmade-fm-episodes-format-rss.feed"),
        .process("Resources/Feeds/https-www-waitingforreview-com-rss.feed"),
        .process("Resources/Feeds/https-www-groovelectric-com-groovelectric-xml.feed"),
        .process("Resources/Feeds/https-www-podrunner-com-podrunner-xml.feed"),
        .process("Resources/Feeds/https-feeds-listennotes-com-listen-the-pod-luck-club-RV5g9NISeoB-rss.feed"),
      ]
    )
  ]
)
