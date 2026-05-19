export default {
    // Resolve APIs against the same host serving the browser so this config
    // works on localhost, VM IPs, and custom domains.
    catalogUrl: () => `${window.location.protocol}//${window.location.hostname}:8081`,
    catalogTitle: "eoAPI STAC Browser",
    catalogImage: null,
    allowExternalAccess: true, // Must be true if catalogUrl is not given
    allowedDomains: [],
    enforcedColorMode: "auto",
    detectLocaleFromBrowser: true,
    storeLocale: true,
    locale: "en",
    fallbackLocale: "en",
    supportedLocales: [
        "de",
        "es",
        "en",
        "fr",
        "it",
        "ro",
        "ja",
        "pt",
        "id",
        "pl"
    ],
    apiCatalogPriority: null,
    useTileLayerAsFallback: false,
    displayGeoTiffByDefault: false,
    displayPreview: true,
    displayOverview: true,
    displayOverviewsForChildren: false,
    buildTileUrlTemplate: ({href, asset}) => {
        const base = `${window.location.protocol}//${window.location.hostname}:8082`;
        const assetUrl = asset.href.startsWith("/vsi") ? asset.href : href;
        return `${base}/cog/tiles/{z}/{x}/{y}@2x?url=${encodeURIComponent(assetUrl)}`;
    },
    getMapSourceOptions: null,
    pathPrefix: "/",
    historyMode: "history",
    cardViewMode: "cards",
    cardViewSort: "asc",
    showKeywordsInItemCards: false,
    showKeywordsInCatalogCards: false,
    showThumbnailsAsAssets: false,
    searchResultsPerPage: 12,
    itemsPerPage: 12,
    collectionsPerPage: 12,
    maxEntriesPerPage: 1000,
    defaultThumbnailSize: null,
    crossOriginMedia: null,
    requestHeaders: {},
    requestQueryParameters: {},
    socialSharing: ["email", "bsky", "mastodon", "x"],
    preprocessSTAC: null,
    authConfig: null,
    crs: {},
    footerLinks: null
};
