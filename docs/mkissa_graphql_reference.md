# MKissa GraphQL Operations Reference

## Profile & Cosmetics (7)

| Operation | Type | Arguments |
|---|---|---|
| EquipAvatarFrame | mutation | $uploadId, $clear |
| EquipBadge | mutation | $key, $clear |
| SyncAvatarFrameUnlocks | mutation | $format, $showId |
| DecorationAchievements | query | $enabledOnly |
| UpsertDecorationAchievement | mutation | $input |
| CreateProfileImageUploadUrl | mutation | $purpose |
| ApplyProfileImageUpload | mutation | $uploadId, $width, $height, $bytesOptimized, $stagingPath, $originalName, $mime |

### EquipAvatarFrame (mutation)

```graphql
mutation EquipAvatarFrame($uploadId: String, $clear: Boolean) {
  equipAvatarFrame(uploadId: $uploadId, clear: $clear) {
    success
    message
    pDec
    livePath
    uploadId
  }
}
```

### EquipBadge (mutation)

```graphql
mutation EquipBadge($key: String, $clear: Boolean) {
  equipBadge(key: $key, clear: $clear) {
    success
    message
    equippedBadgeKey
    equippedBadge {
      ${y}
    }
  }
}
```

### SyncAvatarFrameUnlocks (mutation)

```graphql
mutation SyncAvatarFrameUnlocks($format: String, $showId: String) {
  syncAvatarFrameUnlocks(format: $format, showId: $showId) {
    success
    message
    granted {
      uploadId
      purpose
      livePath
      badgeName
      frameRarity
      title
    }
    grantedAchievements {
      key
      label
      badgeRank
      iconPath
    }
    pDec
    decorationUnlocks {
      uploadId
      purpose
      unlockedAt
    }
    equippedBadgeKey
    equippedBadge {
      ${y}
    }
  }
}
```

### DecorationAchievements (query)

```graphql
query DecorationAchievements($enabledOnly: Boolean) {
  decorationAchievements(enabledOnly: $enabledOnly) {
    ${_}
  }
}
```

### UpsertDecorationAchievement (mutation)

```graphql
mutation UpsertDecorationAchievement($input: UpsertDecorationAchievementInput!) {
  upsertDecorationAchievement(input: $input) {
    success
    message
    achievement {
      ${_}
    }
  }
}
```

### CreateProfileImageUploadUrl (mutation)

```graphql
mutation CreateProfileImageUploadUrl($purpose: UgcUploadPurpose!) {
  createUgcUploadUrl(purpose: $purpose) {
    uploadId
    uploadUrl
    expiresAt
    maxBytes
    allowedMime
  }
}
```

### ApplyProfileImageUpload (mutation)

```graphql
mutation ApplyProfileImageUpload(
  $uploadId: String!
  $width: Int
  $height: Int
  $bytesOptimized: Int
  $stagingPath: String
  $originalName: String
  $mime: String
) {
  applyProfileImageUpload(
    uploadId: $uploadId
    width: $width
    height: $height
    bytesOptimized: $bytesOptimized
    stagingPath: $stagingPath
    originalName: $originalName
    mime: $mime
  ) {
    success
    message
    liveUrl
    field
    picture
    coverImg
  }
}
```

## UGC & Media Edits (46)

| Operation | Type | Arguments |
|---|---|---|
| CreateUgcUploadUrl | mutation | $purpose, $context |
| ConfirmUgcUpload | mutation | $uploadId, $width, $height, $bytesOptimized, $stagingPath, $originalName, $mime |
| LinkUgcAsset | mutation | $uploadId, $moduleKind, $docId, $field |
| SubmitWorldMapArtForReview | mutation | $mapId, $uploadId |
| PublicUgcAssets | query | $search, $page, $size |
| MyUgcAssets | query | $search, $page, $size |
| UgcAsset | query | $uploadId |
| UgcAssetsWithIds | query | $uploadIds |
| UgcAssetPickerBundle | query | $publicSearch, $mySearch, $page, $size |
| SubmitUgcAssetForReview | mutation | $uploadId, $tags, $width, $height, $bytesOptimized, $stagingPath, $originalName, $mime |
| LinkWorldMapToUgcAsset | mutation | $mapId, $uploadId |
| UgcLibraryModReviews | query | $page, $size, $filter |
| UgcLibraryModReviewsByPurpose | query | $page, $size, $filter, $purpose |
| PendingUgcLibraryReviews | query | $page, $size |
| ReviewUgcAsset | mutation | $uploadId, $approve, $reviewNote |
| UnpublishUgcLibraryAsset | mutation | $uploadId, $reviewNote |
| MediaEditTargetBaseline | query | $targetType, $targetId |
| MediaEditEditorBootstrap | query | $targetType, $targetId |
| MediaEditSuggestEditGate | query | $targetType, $targetId |
| MediaEditCharacterVaSuggestions | query | $characterId, $excludePlayId, $excludeFormat, $limit |
| UgcSubmission | query | $_id |
| UgcSubmissions | query | $search, $page, $size |
| MyUgcSubmissions | query | $search, $page, $size |
| CreateUgcSubmission | mutation | $input |
| EditUgcSubmission | mutation | $_id, $input |
| SubmitUgcSubmissionForReview | mutation | $_id, $input |
| WithdrawUgcSubmission | mutation | $_id |
| CreateUgcSubmissionArtOnly | mutation | $input |
| EditUgcSubmissionArtOnly | mutation | $_id, $input |
| EditUgcSubmissionMetadataOnly | mutation | $_id, $input |
| PendingUgcSubmissions | query | $search, $page, $size |
| ModUgcSubmissions | query | $search, $page, $size |
| PendingUgcSubmissionsAdmin | query | $search, $page, $size |
| PendingWorldMapArtReviews | query | $page, $size |
| WorldMapArtModReviews | query | $page, $size, $filter |
| ReviewWorldMapArt | mutation | $mapId, $uploadId, $approve, $reviewNote |
| MediaEditModReviewSubmission | query | $_id, $targetType, $targetId |
| FailedUgcSubmissions | query | $search, $page, $size |
| RetryUgcSubmissionApply | mutation | $_id |
| ReviewUgcSubmission | mutation | $_id, $approve, $reviewNote, $proposedAction, $candidateIndex, $candidateId |
| DiscardUgcSubmission | mutation | $_id |
| WorldMap | query | $_id, $arcId, $allowSpoiler, $includeLocationId |
| WorldMapWithLocationCast | query | $_id, $arcId, $allowSpoiler, $includeLocationId |
| WorldMaps | query | $search, $page, $size |
| CreateWorldMap | mutation | $title, $description, $privacy, $scopeShowId, $scopeWorkId, $scopeFranchiseKey, $scopeTitle, $spoilerGate, $introMarkdown, $parentMapId, $parentLocationId, $baseMapImage, $baseMapImageMobile, $baseMapLiveAssetId, $mapBounds, $locations, $markers, $arcs |
| EditWorldMap | mutation | $mapId, $title, $description, $privacy, $scopeShowId, $scopeWorkId, $scopeFranchiseKey, $scopeTitle, $spoilerGate, $introMarkdown, $parentMapId, $parentLocationId, $baseMapImage, $baseMapImageMobile, $baseMapLiveAssetId, $mapBounds, $locations, $markers, $arcs |

### CreateUgcUploadUrl (mutation)

```graphql
mutation CreateUgcUploadUrl($purpose: UgcUploadPurpose!, $context: UgcUploadContextInput) {
  createUgcUploadUrl(purpose: $purpose, context: $context) {
    uploadId
    uploadUrl
    expiresAt
    maxBytes
    allowedMime
  }
}
```

### ConfirmUgcUpload (mutation)

```graphql
mutation ConfirmUgcUpload(
  $uploadId: String!
  $width: Int
  $height: Int
  $bytesOptimized: Int
  $stagingPath: String
  $originalName: String
  $mime: String
) {
  confirmUgcUpload(
    uploadId: $uploadId
    width: $width
    height: $height
    bytesOptimized: $bytesOptimized
    stagingPath: $stagingPath
    originalName: $originalName
    mime: $mime
  ) {
    success
    message
    asset {
      uploadId
      purpose
      status
      stagingPath
      width
      height
      bytesOptimized
      previewUrl
    }
  }
}
```

### LinkUgcAsset (mutation)

```graphql
mutation LinkUgcAsset(
  $uploadId: String!
  $moduleKind: String!
  $docId: String!
  $field: String!
) {
  linkUgcAsset(
    uploadId: $uploadId
    moduleKind: $moduleKind
    docId: $docId
    field: $field
  ) {
    success
    message
    asset {
      uploadId
      status
      previewUrl
    }
  }
}
```

### SubmitWorldMapArtForReview (mutation)

```graphql
mutation SubmitWorldMapArtForReview($mapId: String!, $uploadId: String!) {
  submitWorldMapArtForReview(mapId: $mapId, uploadId: $uploadId) {
    success
    message
    worldMap {
      _id
      ugcArtReviewStatus
      artWorkflowStatus
      stagingUgcAssetId
      pendingBaseMapAssetId
      pendingArtPreviewUrl
      mapBounds {
        width
        height
      }
      canEdit
    }
  }
}
```

### PublicUgcAssets (query)

```graphql
query PublicUgcAssets($search: UgcAssetSearch, $page: Int, $size: Int) {
  publicUgcAssets(search: $search, page: $page, size: $size) {
    edges {
      ${s}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### MyUgcAssets (query)

```graphql
query MyUgcAssets($search: UgcAssetSearch, $page: Int, $size: Int) {
  myUgcAssets(search: $search, page: $page, size: $size) {
    edges {
      ${d}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### UgcAsset (query)

```graphql
query UgcAsset($uploadId: String!) {
  ugcAsset(uploadId: $uploadId) {
    ${s}
    status
  }
}
```

### UgcAssetsWithIds (query)

```graphql
query UgcAssetsWithIds($uploadIds: [String!]!) {
  ugcAssetsWithIds(uploadIds: $uploadIds) {
    ${s}
    status
  }
}
```

### UgcAssetPickerBundle (query)

```graphql
query UgcAssetPickerBundle(
  $publicSearch: UgcAssetSearch
  $mySearch: UgcAssetSearch
  $page: Int
  $size: Int
) {
  publicUgcAssets(search: $publicSearch, page: $page, size: $size) {
    edges {
      ${s}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
  myUgcAssets(search: $mySearch, page: $page, size: $size) {
    edges {
      ${s}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### SubmitUgcAssetForReview (mutation)

```graphql
mutation SubmitUgcAssetForReview(
  $uploadId: String!
  $tags: UgcAssetTagsInput
  $width: Int
  $height: Int
  $bytesOptimized: Int
  $stagingPath: String
  $originalName: String
  $mime: String
) {
  submitUgcAssetForReview(
    uploadId: $uploadId
    tags: $tags
    width: $width
    height: $height
    bytesOptimized: $bytesOptimized
    stagingPath: $stagingPath
    originalName: $originalName
    mime: $mime
  ) {
    success
    message
    asset {
      ${d}
    }
  }
}
```

### LinkWorldMapToUgcAsset (mutation)

```graphql
mutation LinkWorldMapToUgcAsset($mapId: String!, $uploadId: String!) {
  linkWorldMapToUgcAsset(mapId: $mapId, uploadId: $uploadId) {
    success
    message
    worldMap {
      _id
      baseMapImage
      baseMapImageLive
      ugcArtLivePath
      ugcArtReviewStatus
      artWorkflowStatus
      baseMapLiveAssetId
      mapBounds {
        width
        height
      }
      canEdit
    }
  }
}
```

### UgcLibraryModReviews (query)

```graphql
query UgcLibraryModReviews(
  $page: Int
  $size: Int
  $filter: UgcLibraryModReviewFilter!
) {
  ugcLibraryModReviews(page: $page, size: $size, filter: $filter) {
    edges {
      ${o}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### UgcLibraryModReviewsByPurpose (query)

```graphql
query UgcLibraryModReviewsByPurpose(
  $page: Int
  $size: Int
  $filter: UgcLibraryModReviewFilter!
  $purpose: UgcUploadPurpose!
) {
  ugcLibraryModReviews(page: $page, size: $size, filter: $filter, purpose: $purpose) {
    edges {
      ${o}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### PendingUgcLibraryReviews (query)

```graphql
query PendingUgcLibraryReviews($page: Int, $size: Int) {
  pendingUgcLibraryReviews(page: $page, size: $size) {
    edges {
      ${o}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### ReviewUgcAsset (mutation)

```graphql
mutation ReviewUgcAsset($uploadId: String!, $approve: Boolean!, $reviewNote: String) {
  reviewUgcAsset(uploadId: $uploadId, approve: $approve, reviewNote: $reviewNote) {
    success
    message
    asset {
      ${d}
    }
  }
}
```

### UnpublishUgcLibraryAsset (mutation)

```graphql
mutation UnpublishUgcLibraryAsset($uploadId: String!, $reviewNote: String) {
  unpublishUgcLibraryAsset(uploadId: $uploadId, reviewNote: $reviewNote) {
    success
    message
    asset {
      ${d}
    }
  }
}
```

### MediaEditTargetBaseline (query)

```graphql
query MediaEditTargetBaseline($targetType: String!, $targetId: String!) {
  mediaEditTargetBaseline(targetType: $targetType, targetId: $targetId) {
${l}
  }
}
```

### MediaEditEditorBootstrap (query)

```graphql
query MediaEditEditorBootstrap($targetType: String!, $targetId: String!) {
  mediaEditEditorBootstrap(targetType: $targetType, targetId: $targetId) {
    suggestEditGate {
      allowed
      canEdit
      code
      message
    }
    baseline {
${l}
    }
    resumeSubmission {
      ${i}
    }
    stagingArtPreviews {
      uploadId
      previewUrl
    }
  }
}
```

### MediaEditSuggestEditGate (query)

```graphql
query MediaEditSuggestEditGate($targetType: String!, $targetId: String!) {
  mediaEditSuggestEditGate(targetType: $targetType, targetId: $targetId) {
    allowed
    canEdit
    code
    message
  }
}
```

### MediaEditCharacterVaSuggestions (query)

```graphql
query MediaEditCharacterVaSuggestions(
  $characterId: String!
  $excludePlayId: String
  $excludeFormat: String
  $limit: Int
) {
  mediaEditCharacterVaSuggestions(
    characterId: $characterId
    excludePlayId: $excludePlayId
    excludeFormat: $excludeFormat
    limit: $limit
  ) {
    staffId
    aniListId
    name
    language
    sourcePlayId
    sourceFormat
    sourceRole
    image
  }
}
```

### UgcSubmission (query)

```graphql
query UgcSubmission($_id: String!) {
  ugcSubmission(_id: $_id) {
    ${i}
  }
}
```

### UgcSubmissions (query)

```graphql
query UgcSubmissions($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  ugcSubmissions(search: $search, page: $page, size: $size) {
    edges {
      ${i}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### MyUgcSubmissions (query)

```graphql
query MyUgcSubmissions($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  myUgcSubmissions(search: $search, page: $page, size: $size) {
    edges {
      ${i}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### CreateUgcSubmission (mutation)

```graphql
mutation CreateUgcSubmission($input: CreateMediaEditInput!) {
  createUgcSubmission(input: $input) {
    success
    message
    submission {
      ${i}
    }
  }
}
```

### EditUgcSubmission (mutation)

```graphql
mutation EditUgcSubmission($_id: String!, $input: EditMediaEditInput!) {
  editUgcSubmission(_id: $_id, input: $input) {
    success
    message
    submission {
      ${i}
    }
  }
}
```

### SubmitUgcSubmissionForReview (mutation)

```graphql
mutation SubmitUgcSubmissionForReview($_id: String!, $input: EditMediaEditInput) {
  submitUgcSubmissionForReview(_id: $_id, input: $input) {
    success
    message
    submissionId
    workflowStatus
    canEdit
  }
}
```

### WithdrawUgcSubmission (mutation)

```graphql
mutation WithdrawUgcSubmission($_id: String!) {
  withdrawUgcSubmission(_id: $_id) {
    success
    message
    submissionId
    workflowStatus
    canEdit
  }
}
```

### CreateUgcSubmissionArtOnly (mutation)

```graphql
mutation CreateUgcSubmissionArtOnly($input: CreateMediaEditInput!) {
  createUgcSubmission(input: $input) {
    success
    message
    submissionId
  }
}
```

### EditUgcSubmissionArtOnly (mutation)

```graphql
mutation EditUgcSubmissionArtOnly($_id: String!, $input: EditMediaEditInput!) {
  editUgcSubmission(_id: $_id, input: $input) {
    success
    message
    submissionId
  }
}
```

### EditUgcSubmissionMetadataOnly (mutation)

```graphql
mutation EditUgcSubmissionMetadataOnly($_id: String!, $input: EditMediaEditInput!) {
  editUgcSubmission(_id: $_id, input: $input) {
    success
    message
    submissionId
  }
}
```

### PendingUgcSubmissions (query)

```graphql
query PendingUgcSubmissions($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  pendingUgcSubmissions(search: $search, page: $page, size: $size) {
    edges {
${C}
      creator {
        ${g}
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### ModUgcSubmissions (query)

```graphql
query ModUgcSubmissions($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  modUgcSubmissions(search: $search, page: $page, size: $size) {
    edges {
${ne}
      creator {
        ${g}
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### PendingUgcSubmissionsAdmin (query)

```graphql
query PendingUgcSubmissionsAdmin($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  pendingUgcSubmissions(search: $search, page: $page, size: $size) {
    edges {
${C}
      creator {
        ${g}
        ${N}
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### PendingWorldMapArtReviews (query)

```graphql
query PendingWorldMapArtReviews($page: Int, $size: Int) {
  pendingWorldMapArtReviews(page: $page, size: $size) {
    edges {
      ${R}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### WorldMapArtModReviews (query)

```graphql
query WorldMapArtModReviews($page: Int, $size: Int, $filter: WorldMapArtModReviewFilter!) {
  worldMapArtModReviews(page: $page, size: $size, filter: $filter) {
    edges {
      ${R}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### ReviewWorldMapArt (mutation)

```graphql
mutation ReviewWorldMapArt(
  $mapId: String!
  $uploadId: String!
  $approve: Boolean!
  $reviewNote: String
) {
  reviewWorldMapArt(
    mapId: $mapId
    uploadId: $uploadId
    approve: $approve
    reviewNote: $reviewNote
  ) {
    success
    message
    worldMap {
      _id
      artWorkflowStatus
      baseMapImageLive
    }
  }
}
```

### MediaEditModReviewSubmission (query)

```graphql
query MediaEditModReviewSubmission($_id: String!, $targetType: String!, $targetId: String!) {
  ugcSubmission(_id: $_id) {
    ${i}
    linkedProviderIds {
      malId
      aniListId
    }
    sourceReviewHints {
      label
      url
      provider
      parsedId
      matchStatus
      hint
    }
    mediaEditModArtPreviews {
      uploadId
      slot
      previewUrl
      galleryIndex
      galleryTotal
      tags
    }
      mediaEditModChangeLines {
        kind
        changeAction
        label
        fromText
        toText
        textDiffBefore
        textDiffAfter
        artSlot
        previewUrl
        galleryIndex
        galleryTotal
        fromTags
        toTags
      }
      mediaEditModRelationPreviews {
        kind
        changeAction
        refId
        characterId
        playId
        format
        relation
        role
        title
        thumbnail
      }
      mediaEditModValidationHints {
      field
      severity
      code
      message
      values
    }
    mediaEditTargetMergeBlock {
      blocked
      blockingSubmissionId
      blockingWorkflowStatus
      message
    }
    creator {
      ${g}
    }
  }
  mediaEditTargetBaseline(targetType: $targetType, targetId: $targetId) {
    ${l}
  }
}
```

### FailedUgcSubmissions (query)

```graphql
query FailedUgcSubmissions($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  failedUgcSubmissions(search: $search, page: $page, size: $size) {
    edges {
${$e}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### RetryUgcSubmissionApply (mutation)

```graphql
mutation RetryUgcSubmissionApply($_id: String!) {
  retryUgcSubmissionApply(_id: $_id) {
    success
    message
    submission {
      _id
      workflowStatus
    }
  }
}
```

### ReviewUgcSubmission (mutation)

```graphql
mutation ReviewUgcSubmission(
  $_id: String!
  $approve: Boolean!
  $reviewNote: String
  $proposedAction: String
  $candidateIndex: Int
  $candidateId: String
) {
  reviewUgcSubmission(
    _id: $_id
    approve: $approve
    reviewNote: $reviewNote
    proposedAction: $proposedAction
    candidateIndex: $candidateIndex
    candidateId: $candidateId
  ) {
    success
    message
    submission {
      _id
      workflowStatus
      reviewedAt
      reviewNote
    }
  }
}
```

### DiscardUgcSubmission (mutation)

```graphql
mutation DiscardUgcSubmission($_id: String!) {
  discardUgcSubmission(_id: $_id) {
    success
    message
    submissionId
  }
}
```

### WorldMap (query)

```graphql
query WorldMap($_id: String!, $arcId: String, $allowSpoiler: Boolean, $includeLocationId: String) {
  worldMap(
    _id: $_id
    arcId: $arcId
    allowSpoiler: $allowSpoiler
    includeLocationId: $includeLocationId
  ) {
    ${yo}
  }
}
```

### WorldMapWithLocationCast (query)

```graphql
query WorldMapWithLocationCast($_id: String!, $arcId: String, $allowSpoiler: Boolean, $includeLocationId: String) {
  worldMap(
    _id: $_id
    arcId: $arcId
    allowSpoiler: $allowSpoiler
    includeLocationId: $includeLocationId
  ) {
    ${ko}
  }
}
```

### WorldMaps (query)

```graphql
query WorldMaps($search: WorldMapSearch!, $page: Int, $size: Int) {
  worldMaps(search: $search, page: $page, size: $size) {
    edges {
      ${_o}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### CreateWorldMap (mutation)

```graphql
mutation CreateWorldMap(
  $title: String!
  $description: String
  $privacy: VaildPrivacyEnumType
  $scopeShowId: String
  $scopeWorkId: String
  $scopeFranchiseKey: String
  $scopeTitle: String
  $spoilerGate: Boolean
  $introMarkdown: String
  $parentMapId: String
  $parentLocationId: String
  $baseMapImage: String
  $baseMapImageMobile: String
  $baseMapLiveAssetId: String
  $mapBounds: WorldMapBoundsInput
  $locations: [WorldMapLocationInput]
  $markers: [WorldMapMarkerInput]
  $arcs: [WorldMapArcInput]
) {
  createWorldMap(
    title: $title
    description: $description
    privacy: $privacy
    scopeShowId: $scopeShowId
    scopeWorkId: $scopeWorkId
    scopeFranchiseKey: $scopeFranchiseKey
    scopeTitle: $scopeTitle
    spoilerGate: $spoilerGate
    introMarkdown: $introMarkdown
    parentMapId: $parentMapId
    parentLocationId: $parentLocationId
    baseMapImage: $baseMapImage
    baseMapImageMobile: $baseMapImageMobile
    baseMapLiveAssetId: $baseMapLiveAssetId
    mapBounds: $mapBounds
    locations: $locations
    markers: $markers
    arcs: $arcs
  ) {
    success
    message
    worldMap {
      ${Yr}
    }
  }
}
```

### EditWorldMap (mutation)

```graphql
mutation EditWorldMap(
  $mapId: String!
  $title: String
  $description: String
  $privacy: VaildPrivacyEnumType
  $scopeShowId: String
  $scopeWorkId: String
  $scopeFranchiseKey: String
  $scopeTitle: String
  $spoilerGate: Boolean
  $introMarkdown: String
  $parentMapId: String
  $parentLocationId: String
  $baseMapImage: String
  $baseMapImageMobile: String
  $baseMapLiveAssetId: String
  $mapBounds: WorldMapBoundsInput
  $locations: [WorldMapLocationInput]
  $markers: [WorldMapMarkerInput]
  $arcs: [WorldMapArcInput]
) {
  editWorldMap(
    mapId: $mapId
    title: $title
    description: $description
    privacy: $privacy
    scopeShowId: $scopeShowId
    scopeWorkId: $scopeWorkId
    scopeFranchiseKey: $scopeFranchiseKey
    scopeTitle: $scopeTitle
    spoilerGate: $spoilerGate
    introMarkdown: $introMarkdown
    parentMapId: $parentMapId
    parentLocationId: $parentLocationId
    baseMapImage: $baseMapImage
    baseMapImageMobile: $baseMapImageMobile
    baseMapLiveAssetId: $baseMapLiveAssetId
    mapBounds: $mapBounds
    locations: $locations
    markers: $markers
    arcs: $arcs
  ) {
    success
    message
    worldMap {
      ${Yr}
    }
  }
}
```

## Polls, Chat & Community (26)

| Operation | Type | Arguments |
|---|---|---|
| Poll | query | $pollId, $threadId |
| CreatePoll | mutation | $title, $description, $options, $allowMultiple, $privacy, $closesAt |
| VotePoll | mutation | $pollId, $optionIds, $threadId |
| ClosePoll | mutation | $pollId |
| CaseFile | query | $caseId |
| CaseFiles | query | $search, $page, $size |
| MyCaseFiles | query | $search, $page, $size |
| CaseFileCastSuggestions | query | $targetType, $targetId, $page, $size, $query |
| CaseFileCastSuggestionsForTargets | query | $targets, $page, $size, $query |
| CaseFileEvidenceSuggestions | query | $targetType, $targetId, $kind, $query |
| CreateCaseFile | mutation | $title, $description, $privacy, $playKind, $targetType, $targetId, $cast, $evidence, $beats, $profiles, $resultLead, $communityLabel, $groupTag, $lives, $flowMs, $hitBonusSec, $waveSec, $difficultyLabel, $topicTags, $tags, $sampleCoverRefs |
| EditCaseFile | mutation | $caseId, $title, $description, $privacy, $targetType, $targetId, $cast, $evidence, $beats, $profiles, $resultLead, $communityLabel, $groupTag, $lives, $flowMs, $hitBonusSec, $waveSec, $difficultyLabel, $topicTags, $tags, $sampleCoverRefs |
| CloseCaseFile | mutation | $caseId |
| SubmitCaseAttempt | mutation | $caseId, $answers, $livesLeft |
| CaseFileLeaderboard | query | $caseId, $sortBy, $size |
| CaseFileGlobalLeaderboard | query | $sortBy, $size |
| CaseFileRecentPlays | query | $caseId, $size |
| PresentCaseShot | mutation | $caseId, $beatId, $claimId, $side |
| CommunityRecommendRail | query | $size, $allowAdult, $denyEcchi |
| CommunityRecommendRailUpdate | query | $size |
| CommunityRecommendStatus | query | $format, $id |
| PageChat | query | $room, $revision, $offset, $size |
| PageChatPoll | query | $room |
| PostPageChat | mutation | $room, $content |
| DeletePageChat | mutation | $room, $messageId |
| AddOrUpdateVote | mutation | $listId, $rankedItems |

### Poll (query)

```graphql
query Poll($pollId: String!, $threadId: String) {
  poll(pollId: $pollId, threadId: $threadId) {
    ${r}
  }
}
```

### CreatePoll (mutation)

```graphql
mutation CreatePoll(
  $title: String!
  $description: String
  $options: [String!]!
  $allowMultiple: Boolean
  $privacy: VaildPrivacyEnumType
  $closesAt: DateTime
) {
  createPoll(
    title: $title
    description: $description
    options: $options
    allowMultiple: $allowMultiple
    privacy: $privacy
    closesAt: $closesAt
  ) {
    success
    message
    poll {
      ${r}
    }
  }
}
```

### VotePoll (mutation)

```graphql
mutation VotePoll($pollId: String!, $optionIds: [String!]!, $threadId: String) {
  votePoll(pollId: $pollId, optionIds: $optionIds, threadId: $threadId) {
    success
    message
    poll {
      ${r}
    }
  }
}
```

### ClosePoll (mutation)

```graphql
mutation ClosePoll($pollId: String!) {
  closePoll(pollId: $pollId) {
    success
    message
    poll {
      ${r}
    }
  }
}
```

### CaseFile (query)

```graphql
query CaseFile($caseId: String!) {
  caseFile(caseId: $caseId) {
    ${Ao}
  }
}
```

### CaseFiles (query)

```graphql
query CaseFiles($search: CaseFileSearch, $page: Int, $size: Int) {
  caseFiles(search: $search, page: $page, size: $size) {
    edges {
      ${Tl}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### MyCaseFiles (query)

```graphql
query MyCaseFiles($search: CaseFileSearch, $page: Int, $size: Int) {
  myCaseFiles(search: $search, page: $page, size: $size) {
    edges {
      ${Tl}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### CaseFileCastSuggestions (query)

```graphql
query CaseFileCastSuggestions(
  $targetType: String!
  $targetId: String!
  $page: Int
  $size: Int
  $query: String
) {
  caseFileCastSuggestions(
    targetType: $targetType
    targetId: $targetId
    page: $page
    size: $size
    query: $query
  ) {
    edges {
      ${Qa}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### CaseFileCastSuggestionsForTargets (query)

```graphql
query CaseFileCastSuggestionsForTargets(
  $targets: [CaseFileCastTargetInput!]!
  $page: Int
  $size: Int
  $query: String
) {
  caseFileCastSuggestionsForTargets(
    targets: $targets
    page: $page
    size: $size
    query: $query
  ) {
    edges {
      ${Qa}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### CaseFileEvidenceSuggestions (query)

```graphql
query CaseFileEvidenceSuggestions(
  $targetType: String!
  $targetId: String!
  $kind: String!
  $query: String
) {
  caseFileEvidenceSuggestions(
    targetType: $targetType
    targetId: $targetId
    kind: $kind
    query: $query
  ) {
    ${Qa}
  }
}
```

### CreateCaseFile (mutation)

```graphql
mutation CreateCaseFile(
  $title: String!
  $description: String
  $privacy: VaildPrivacyEnumType
  $playKind: String
  $targetType: String!
  $targetId: String!
  $cast: [CaseFileCastInput!]!
  $evidence: [CaseFileEvidenceInput!]
  $beats: [CaseFileBeatInput!]!
  $profiles: [CaseFileProfileInput!]
  $resultLead: String
  $communityLabel: String
  $groupTag: String
  $lives: Int
  $flowMs: Int
  $hitBonusSec: Int
  $waveSec: Int
  $difficultyLabel: String
  $topicTags: [String!]
  $tags: [String]
  $sampleCoverRefs: [CaseFileSampleCoverInput!]
) {
  createCaseFile(
    title: $title
    description: $description
    privacy: $privacy
    playKind: $playKind
    targetType: $targetType
    targetId: $targetId
    cast: $cast
    evidence: $evidence
    beats: $beats
    profiles: $profiles
    resultLead: $resultLead
    communityLabel: $communityLabel
    groupTag: $groupTag
    lives: $lives
    flowMs: $flowMs
    hitBonusSec: $hitBonusSec
    waveSec: $waveSec
    difficultyLabel: $difficultyLabel
    topicTags: $topicTags
    tags: $tags
    sampleCoverRefs: $sampleCoverRefs
  ) {
    ${Pl}
  }
}
```

### EditCaseFile (mutation)

```graphql
mutation EditCaseFile(
  $caseId: String!
  $title: String
  $description: String
  $privacy: VaildPrivacyEnumType
  $targetType: String
  $targetId: String
  $cast: [CaseFileCastInput!]
  $evidence: [CaseFileEvidenceInput!]
  $beats: [CaseFileBeatInput!]
  $profiles: [CaseFileProfileInput!]
  $resultLead: String
  $communityLabel: String
  $groupTag: String
  $lives: Int
  $flowMs: Int
  $hitBonusSec: Int
  $waveSec: Int
  $difficultyLabel: String
  $topicTags: [String!]
  $tags: [String]
  $sampleCoverRefs: [CaseFileSampleCoverInput!]
) {
  editCaseFile(
    caseId: $caseId
    title: $title
    description: $description
    privacy: $privacy
    targetType: $targetType
    targetId: $targetId
    cast: $cast
    evidence: $evidence
    beats: $beats
    profiles: $profiles
    resultLead: $resultLead
    communityLabel: $communityLabel
    groupTag: $groupTag
    lives: $lives
    flowMs: $flowMs
    hitBonusSec: $hitBonusSec
    waveSec: $waveSec
    difficultyLabel: $difficultyLabel
    topicTags: $topicTags
    tags: $tags
    sampleCoverRefs: $sampleCoverRefs
  ) {
    ${Pl}
  }
}
```

### CloseCaseFile (mutation)

```graphql
mutation CloseCaseFile($caseId: String!) {
  closeCaseFile(caseId: $caseId) {
    ${Pl}
  }
}
```

### SubmitCaseAttempt (mutation)

```graphql
mutation SubmitCaseAttempt($caseId: String!, $answers: [CaseFileAttemptAnswerInput!]!, $livesLeft: Int) {
  submitCaseAttempt(caseId: $caseId, answers: $answers, livesLeft: $livesLeft) {
    ${Pl}
  }
}
```

### CaseFileLeaderboard (query)

```graphql
query CaseFileLeaderboard($caseId: String!, $sortBy: String, $size: Int) {
  caseFileLeaderboard(caseId: $caseId, sortBy: $sortBy, size: $size) {
    ${To}
  }
}
```

### CaseFileGlobalLeaderboard (query)

```graphql
query CaseFileGlobalLeaderboard($sortBy: String, $size: Int) {
  caseFileGlobalLeaderboard(sortBy: $sortBy, size: $size) {
    ${To}
  }
}
```

### CaseFileRecentPlays (query)

```graphql
query CaseFileRecentPlays($caseId: String!, $size: Int) {
  caseFileRecentPlays(caseId: $caseId, size: $size) {
    ${su}
  }
}
```

### PresentCaseShot (mutation)

```graphql
mutation PresentCaseShot(
  $caseId: String!
  $beatId: String!
  $claimId: String!
  $side: String
) {
  presentCaseShot(caseId: $caseId, beatId: $beatId, claimId: $claimId, side: $side) {
    success
    hit
    side
    message
  }
}
```

### CommunityRecommendRail (query)

```graphql
query CommunityRecommendRail(
  $size: Int
  $allowAdult: Boolean
  $denyEcchi: Boolean
) {
  communityRecommendRail(
    size: $size
    allowAdult: $allowAdult
    denyEcchi: $denyEcchi
  ) {
    signature
    voteLimit
    votesUsed
    edges {
      ${dK}
    }
  }
}
```

### CommunityRecommendRailUpdate (query)

```graphql
query CommunityRecommendRailUpdate($size: Int) {
  communityRecommendRailUpdate(size: $size) {
    signature
    voteLimit
    votesUsed
    edges {
      format
      refId
      votes
      viewerRecommended
      latestVoterId
      recentVoterIds
    }
  }
}
```

### CommunityRecommendStatus (query)

```graphql
query CommunityRecommendStatus(
  $format: CommunityRecommendFormat!
  $id: String!
) {
  communityRecommendStatus(format: $format, id: $id) {
    votes
    viewerRecommended
    onCooldown
    onRail
  }
}
```

### PageChat (query)

```graphql
query PageChat($room: PageChatRoom!, $revision: Int, $offset: Int, $size: Int) {
  pageChat(room: $room, revision: $revision, offset: $offset, size: $size) {
    room
    limit
    revision
    offset
    size
    total
    hasMore
    edges {
      ${Ww}
    }
  }
}
```

### PageChatPoll (query)

```graphql
query PageChatPoll($room: PageChatRoom!) {
  pageChatPoll(room: $room) {
    room
    revision
    limit
  }
}
```

### PostPageChat (mutation)

```graphql
mutation PostPageChat($room: PageChatRoom!, $content: String!) {
  postPageChat(room: $room, content: $content) {
    success
    error
    revision
    message {
      ${Ww}
    }
  }
}
```

### DeletePageChat (mutation)

```graphql
mutation DeletePageChat($room: PageChatRoom!, $messageId: String!) {
  deletePageChat(room: $room, messageId: $messageId) {
    success
    error
    revision
  }
}
```

### AddOrUpdateVote (mutation)

```graphql
mutation AddOrUpdateVote($listId: String!, $rankedItems: [RankedItemInput!]!) {
  addOrUpdateVote(listId: $listId, rankedItems: $rankedItems) {
    ${Kw}
  }
}
```

## Catalog, Works & Tier Lists (23)

| Operation | Type | Arguments |
|---|---|---|
| SiteForumBoardCatalog | query | $page, $size |
| Works | query | $search, $page, $size |
| Work | query | $_id, $allowAdult, $denyEcchi |
| WorksWithIds | query | $ids, $search |
| CharactersForPlaylistId | query | $playlistId, $page, $offset, $limit, $visitor |
| TierLists | query | $search |
| MyTierLists | query | $search |
| TierListWithId | query | $listId, $creatorId, $search |
| CatalogEntities | query | $search, $page, $size |
| CatalogEntity | query | $_id |
| SiteRankSnapshots | query | $format, $slot, $period, $limit |
| CreateTierList | mutation | $format, $title, $description, $privacy, $creatorOnlyRanking, $votingOpensAt, $votingClosesAt, $itemLimit, $rankedItems, $sampleItems, $tierLabels, $scopeWorkId, $scopeCatalogFormats |
| EditTierList | mutation | $listId, $title, $description, $privacy, $creatorOnlyRanking, $votingOpensAt, $votingClosesAt, $itemLimit, $rankedItems, $sampleItems, $removedItemIds, $tierLabels, $scopeWorkId, $scopeCatalogFormats |
| MediaWall | query | $userId, $allowAdult, $allowUnknown, $denyEcchi |
| UpsertMediaWall | mutation | $title, $privacy, $gridSize, $cells |
| workYoutubeGameplaySearch | query | $workId, $query, $page |
| workGameplayVideos | query | $workId, $page, $size, $tags, $mineOnly |
| createWorkGameplayVideo | mutation | $workId, $input |
| deleteWorkGameplayVideo | mutation | $_id |
| updateWorkGameplayVideo | mutation | $_id, $input |
| AiringSchedule | query | $weekOffset |
| ModerationTierLists | query | $search |
| ModerateTierList | mutation | $listId, $hidden, $reason |

### SiteForumBoardCatalog (query)

```graphql
query SiteForumBoardCatalog($page: Int, $size: Int) {
  siteForumBoardCatalog(page: $page, size: $size) {
    edges {
      ${$}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### Works (query)

```graphql
query Works($search: WorkSearch, $page: Int, $size: Int) {
  works(search: $search, page: $page, size: $size) {
    edges {
      ${bf}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### Work (query)

```graphql
query Work($_id: String!, $allowAdult: Boolean, $denyEcchi: Boolean) {
  work(_id: $_id, allowAdult: $allowAdult, denyEcchi: $denyEcchi) {
    ${$j}
  }
}
```

### WorksWithIds (query)

```graphql
query WorksWithIds($ids: [String!]!, $search: SearchInput) {
  worksWithIds(ids: $ids, search: $search) {
    ${bf}
  }
}
```

### CharactersForPlaylistId (query)

```graphql
query CharactersForPlaylistId(
  $playlistId: String!
  $page: Int
  $offset: Int
  $limit: Int
  $visitor: Int
) {
  charactersWithPlaylistId(
    playlistId: $playlistId
    page: $page
    offset: $offset
    limit: $limit
    visitor: $visitor
  ) {
    pageInfo {
      total
    }
    edges {
      ${sf(!1)}
    }
  }
}
```

### TierLists (query)

```graphql
query TierLists($search: UserTierListsSearch) {
  tierLists(search: $search) {
    edges {
      ${tx}
    }
    ${qw}
  }
}
```

### MyTierLists (query)

```graphql
query MyTierLists($search: UserTierListsSearch) {
  myTierLists(search: $search) {
    edges {
      ${tx}
    }
    ${qw}
  }
}
```

### TierListWithId (query)

```graphql
query TierListWithId($listId: String!, $creatorId: String, $search: SearchInput) {
  tierListWithId(listId: $listId, creatorId: $creatorId, search: $search) {
    ${rx}
  }
}
```

### CatalogEntities (query)

```graphql
query CatalogEntities($search: CatalogEntitySearch!, $page: Int, $size: Int) {
  catalogEntities(search: $search, page: $page, size: $size) {
    edges {
      ${sK}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### CatalogEntity (query)

```graphql
query CatalogEntity($_id: String!) {
  catalogEntity(_id: $_id) {
    ${oK}
  }
}
```

### SiteRankSnapshots (query)

```graphql
query SiteRankSnapshots(
  $format: String!
  $slot: String!
  $period: SiteRankHistoryPeriod!
  $limit: Int
) {
  siteRankSnapshots(format: $format, slot: $slot, period: $period, limit: $limit) {
    ${SK}
  }
}
```

### CreateTierList (mutation)

```graphql
mutation CreateTierList(
  $format: ValidTierListEnumType!
  $title: String!
  $description: String
  $privacy: VaildPrivacyEnumType
  $creatorOnlyRanking: Boolean
  $votingOpensAt: String
  $votingClosesAt: String
  $itemLimit: Int
  $rankedItems: [RankedItemInput!]
  $sampleItems: [SampleItemInput!]
  $tierLabels: [TierLabelInput!]
  $scopeWorkId: String
  $scopeCatalogFormats: [String]
) {
  createTierList(
    format: $format
    title: $title
    description: $description
    privacy: $privacy
    creatorOnlyRanking: $creatorOnlyRanking
    votingOpensAt: $votingOpensAt
    votingClosesAt: $votingClosesAt
    itemLimit: $itemLimit
    rankedItems: $rankedItems
    sampleItems: $sampleItems
    tierLabels: $tierLabels
    scopeWorkId: $scopeWorkId
    scopeCatalogFormats: $scopeCatalogFormats
  ) {
    ${AK}
  }
}
```

### EditTierList (mutation)

```graphql
mutation EditTierList(
  $listId: String!
  $title: String
  $description: String
  $privacy: VaildPrivacyEnumType
  $creatorOnlyRanking: Boolean
  $votingOpensAt: String
  $votingClosesAt: String
  $itemLimit: Int
  $rankedItems: [RankedItemInput!]
  $sampleItems: [SampleItemInput!]
  $removedItemIds: [String!]
  $tierLabels: [TierLabelInput!]
  $scopeWorkId: String
  $scopeCatalogFormats: [String]
) {
  editTierList(
    listId: $listId
    title: $title
    description: $description
    privacy: $privacy
    creatorOnlyRanking: $creatorOnlyRanking
    votingOpensAt: $votingOpensAt
    votingClosesAt: $votingClosesAt
    itemLimit: $itemLimit
    rankedItems: $rankedItems
    sampleItems: $sampleItems
    removedItemIds: $removedItemIds
    tierLabels: $tierLabels
    scopeWorkId: $scopeWorkId
    scopeCatalogFormats: $scopeCatalogFormats
  ) {
    ${Kw}
  }
}
```

### MediaWall (query)

```graphql
query MediaWall(
  $userId: String!
  $allowAdult: Boolean
  $allowUnknown: Boolean
  $denyEcchi: Boolean
) {
  mediaWall(
    userId: $userId
    allowAdult: $allowAdult
    allowUnknown: $allowUnknown
    denyEcchi: $denyEcchi
  ) {
    ${I_}
  }
}
```

### UpsertMediaWall (mutation)

```graphql
mutation UpsertMediaWall(
  $title: String
  $privacy: VaildPrivacyEnumType
  $gridSize: Int
  $cells: [MediaWallCellInput!]!
) {
  upsertMediaWall(title: $title, privacy: $privacy, gridSize: $gridSize, cells: $cells) {
    success
    message
    mediaWall {
      ${I_}
    }
  }
}
```

### workYoutubeGameplaySearch (query)

```graphql
query workYoutubeGameplaySearch($workId: String!, $query: String!, $page: Int) {
    workYoutubeGameplaySearch(workId: $workId, query: $query, page: $page) {
      edges {
        videoId
        title
        channelTitle
      }
      page
      hasNextPage
    }
  }
```

### workGameplayVideos (query)

```graphql
query workGameplayVideos($workId: String!, $page: Int, $size: Int, $tags: [String!], $mineOnly: Boolean) {
    workGameplayVideos(workId: $workId, page: $page, size: $size, tags: $tags, mineOnly: $mineOnly) {
      edges {
        ${O_}
      }
      pageInfo {
        total
        hasNextPage
        page
        limit
      }
      availableTags
    }
  }
```

### createWorkGameplayVideo (mutation)

```graphql
mutation createWorkGameplayVideo($workId: String!, $input: WorkGameplayVideoInput!) {
    createWorkGameplayVideo(workId: $workId, input: $input) {
      success
      message
      video {
        ${O_}
      }
    }
  }
```

### deleteWorkGameplayVideo (mutation)

```graphql
mutation deleteWorkGameplayVideo($_id: String!) {
    deleteWorkGameplayVideo(_id: $_id) {
      success
      message
    }
  }
```

### updateWorkGameplayVideo (mutation)

```graphql
mutation updateWorkGameplayVideo($_id: String!, $input: WorkGameplayVideoUpdateInput!) {
    updateWorkGameplayVideo(_id: $_id, input: $input) {
      success
      message
      video {
        ${O_}
      }
    }
  }
```

### AiringSchedule (query)

```graphql
query AiringSchedule($weekOffset: Int) {
  airingSchedule(weekOffset: $weekOffset) {
    fetchedAt
    weekStartUnix
    weekEndUnix
    weekLabel
    timezone
    source
    sourceNote
    totalEntries
    matchedShows
    days {
      dayKey
      dayIndex
      entries {
        scheduleId
        aniListId
        airingAt
        episode
        source
        matchedInDb
        media {
          id
          format
          title
          coverImage
        }
        show {
          _id
          name
          englishName
          thumbnail
          ${Vt}
          score
          availableEpisodes
          lastEpisodeTimestamp
        }
        siteEstimates {
          translationType
          state
          availableCount
          estimatedAt
          estimatedDate
          intervalMs
          label
        }
      }
    }
  }
}
```

### ModerationTierLists (query)

```graphql
query ModerationTierLists($search: ModerationTierListSearch) {
  moderationTierLists(search: $search) {
    edges {
      _id
      title
      format
      privacy
      hidden
      deleteFlag
      deleteReason
      itemCount
      voteCount
      views
      createdDate
      lastActionDate
      creatorId
      creator {
        ${jS}
      }
      sampleItems
    }
    pageInfo {
      total
      hasNextPage
      nextPage
    }
  }
}
```

### ModerateTierList (mutation)

```graphql
mutation ModerateTierList($listId: String!, $hidden: Boolean!, $reason: String) {
  moderateTierList(listId: $listId, hidden: $hidden, reason: $reason) {
    success
    error
  }
}
```

## Moderation & Admin (20)

| Operation | Type | Arguments |
|---|---|---|
| ModerateGuideThreadByStaff | mutation | $threadId, $hidden, $reason |
| ModerateGuideCommentByStaff | mutation | $commentId, $hidden, $reason |
| ApplyGuideBannerUpload | mutation | $guideId, $uploadId, $width, $height, $bytesOptimized, $stagingPath, $originalName, $mime |
| ModerateReport | mutation | $reportIds, $action, $note, $banDuration, $targetUserId, $targetIp, $removeContent, $targetType, $targetId, $flagOverrides |
| ModerationGuides | query | $search |
| ModerationGuideThreads | query | $search |
| ModerateGuideCommunity | mutation | $guideId, $hidden, $reason |
| ModerateGuideThread | mutation | $threadId, $hidden, $reason |
| ModerateGuideCommunityBanner | mutation | $guideId, $hidden, $reason |
| PurgeGuideCommunity | mutation | $guideId, $reason |
| PurgeGuideThread | mutation | $threadId, $reason |
| NearbyPresenceMonitor | query | $page, $limit |
| AdminBannedIps | query | $page, $limit, $ip, $banSource |
| AdminAaCryptoViolations | query | $page, $limit, $ip |
| AdminGraphqlTrafficLive | query | $windowSec, $limit |
| AdminGraphqlTrafficLiveExtended | query | $windowSec, $limit |
| AdminGraphqlTrafficViolations | query | $page, $limit, $ip, $userId, $kind |
| AdminBanIp | mutation | $ip, $reason, $permanent |
| AdminUnbanIp | mutation | $ip |
| AdminSetGraphqlTrafficAutoBan | mutation | $enabled |

### ModerateGuideThreadByStaff (mutation)

```graphql
mutation ModerateGuideThreadByStaff($threadId: String!, $hidden: Boolean!, $reason: String) {
  moderateGuideThreadByStaff(threadId: $threadId, hidden: $hidden, reason: $reason) {
    success
    message
    thread {
      ${S}
    }
  }
}
```

### ModerateGuideCommentByStaff (mutation)

```graphql
mutation ModerateGuideCommentByStaff($commentId: String!, $hidden: Boolean!, $reason: String) {
  moderateGuideCommentByStaff(commentId: $commentId, hidden: $hidden, reason: $reason) {
    success
    message
  }
}
```

### ApplyGuideBannerUpload (mutation)

```graphql
mutation ApplyGuideBannerUpload(
  $guideId: String!
  $uploadId: String!
  $width: Int
  $height: Int
  $bytesOptimized: Int
  $stagingPath: String
  $originalName: String
  $mime: String
) {
  applyGuideBannerUpload(
    guideId: $guideId
    uploadId: $uploadId
    width: $width
    height: $height
    bytesOptimized: $bytesOptimized
    stagingPath: $stagingPath
    originalName: $originalName
    mime: $mime
  ) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### ModerateReport (mutation)

```graphql
mutation ModerateReport(
    $reportIds: [String!]
    $action: ModerationActionEnum!
    $note: String
    $banDuration: Int
    $targetUserId: String
    $targetIp: String
    $removeContent: Boolean
    $targetType: ValidModTargetType
    $targetId: String
    $flagOverrides: [ContentFlagInput!] 
  ) {
    moderateReport(
      reportIds: $reportIds
      action: $action
      note: $note
      banDuration: $banDuration
      targetUserId: $targetUserId
      targetIp: $targetIp
      removeContent: $removeContent
      targetType: $targetType
      flagOverrides: $flagOverrides  
      targetId: $targetId
    ) {
    success
    error
    fields
  }
}
```

### ModerationGuides (query)

```graphql
query ModerationGuides($search: ModerationGuideSearch) {
  moderationGuides(search: $search) {
    edges {
      _id
      title
      brief
      description
      privacy
      hidden
      contentFlags
      deleteFlag
      deleteReason
      memberCount
      threadCount
      views
      createdDate
      lastActionDate
      creatorId
      creator {
        _id
        displayName
        picture
        reputation
      }
      themeConfig {
        bannerUrl
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
    }
  }
}
```

### ModerationGuideThreads (query)

```graphql
query ModerationGuideThreads($search: ModerationGuideThreadSearch) {
  moderationGuideThreads(search: $search) {
    edges {
      _id
      guideId
      kind
      title
      excerpt
      postImagePath
      hidden
      deleteFlag
      deleteReason
      replyCount
      createdDate
      lastActionDate
      creatorId
      creator {
        _id
        displayName
        picture
        reputation
      }
      guide {
        _id
        title
        containerKind
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
    }
  }
}
```

### ModerateGuideCommunity (mutation)

```graphql
mutation ModerateGuideCommunity($guideId: String!, $hidden: Boolean!, $reason: String) {
  moderateGuideCommunity(guideId: $guideId, hidden: $hidden, reason: $reason) {
    success
    error
  }
}
```

### ModerateGuideThread (mutation)

```graphql
mutation ModerateGuideThread($threadId: String!, $hidden: Boolean!, $reason: String) {
  moderateGuideThread(threadId: $threadId, hidden: $hidden, reason: $reason) {
    success
    error
  }
}
```

### ModerateGuideCommunityBanner (mutation)

```graphql
mutation ModerateGuideCommunityBanner($guideId: String!, $hidden: Boolean!, $reason: String) {
  moderateGuideCommunityBanner(guideId: $guideId, hidden: $hidden, reason: $reason) {
    success
    error
  }
}
```

### PurgeGuideCommunity (mutation)

```graphql
mutation PurgeGuideCommunity($guideId: String!, $reason: String) {
  purgeGuideCommunity(guideId: $guideId, reason: $reason) {
    success
    error
  }
}
```

### PurgeGuideThread (mutation)

```graphql
mutation PurgeGuideThread($threadId: String!, $reason: String) {
  purgeGuideThread(threadId: $threadId, reason: $reason) {
    success
    error
  }
}
```

### NearbyPresenceMonitor (query)

```graphql
query NearbyPresenceMonitor($page: Int, $limit: Int) {
  nearbyPresenceMonitor(page: $page, limit: $limit) {
    optedInCount
    liveCount
    geoMemberCount
    stalePurgedCount
    presenceTtlSec
    generatedAt
    edges {
      lastStampedAt
      optedIn
      user {
        ${jS}
      }
    }
    pageInfo {
      page
      limit
      total
      hasNextPage
    }
  }
}
```

### AdminBannedIps (query)

```graphql
query AdminBannedIps($page: Int, $limit: Int, $ip: String, $banSource: String) {
  adminBannedIps(page: $page, limit: $limit, ip: $ip, banSource: $banSource) {
    edges {
      _id
      ip
      bannedBy
      userId
      reason
      permanent
      violationType
      banSource
      banSourceLabel
      expectedKeyGroup
      actualKeyGroup
      refererHost
      buildId
      country
      date
      createdAt
      updatedAt
    }
    pageInfo {
      page
      limit
      total
      hasMore
    }
  }
}
```

### AdminAaCryptoViolations (query)

```graphql
query AdminAaCryptoViolations($page: Int, $limit: Int, $ip: String) {
  adminAaCryptoViolations(page: $page, limit: $limit, ip: $ip) {
    edges {
      _id
      ip
      code
      expectedKeyGroup
      actualKeyGroup
      referer
      origin
      refererHost
      buildId
      country
      banned
      date
      createdAt
    }
    pageInfo {
      page
      limit
      total
      hasMore
    }
  }
}
```

### AdminGraphqlTrafficLive (query)

```graphql
query AdminGraphqlTrafficLive($windowSec: Int, $limit: Int) {
  adminGraphqlTrafficLive(windowSec: $windowSec, limit: $limit) {
    windowSec
    threshold
    bucketSec
    generatedAt
    rows {
      ip
      userId
      requestCount
      country
      lastOperationName
      lastRoutes
      topRoutes {
        route
        count
      }
      rateLimitRoutes
      rateLimitHits
      whitelisted
      suspicionLevel
      suspicionLabel
    }
  }
}
```

### AdminGraphqlTrafficLiveExtended (query)

```graphql
query AdminGraphqlTrafficLiveExtended($windowSec: Int, $limit: Int) {
  adminGraphqlTrafficLive(windowSec: $windowSec, limit: $limit) {
    autoBanEnabled
    rows {
      ip
      banHintLevel
      banHint
    }
  }
}
```

### AdminGraphqlTrafficViolations (query)

```graphql
query AdminGraphqlTrafficViolations(
  $page: Int
  $limit: Int
  $ip: String
  $userId: String
  $kind: String
) {
  adminGraphqlTrafficViolations(
    page: $page
    limit: $limit
    ip: $ip
    userId: $userId
    kind: $kind
  ) {
    edges {
      _id
      ip
      userId
      kind
      requestCount
      windowSec
      fieldName
      operationName
      country
      retryAfterSec
      limit
      duration
      date
      createdAt
    }
    pageInfo {
      page
      limit
      total
      hasMore
    }
  }
}
```

### AdminBanIp (mutation)

```graphql
mutation AdminBanIp($ip: String!, $reason: String, $permanent: Boolean) {
  adminBanIp(ip: $ip, reason: $reason, permanent: $permanent) {
    success
    error
    fields
  }
}
```

### AdminUnbanIp (mutation)

```graphql
mutation AdminUnbanIp($ip: String!) {
  adminUnbanIp(ip: $ip) {
    success
    error
  }
}
```

### AdminSetGraphqlTrafficAutoBan (mutation)

```graphql
mutation AdminSetGraphqlTrafficAutoBan($enabled: Boolean!) {
  adminSetGraphqlTrafficAutoBan(enabled: $enabled) {
    autoBanEnabled
    updatedAt
    updatedBy
  }
}
```

## Other (29)

| Operation | Type | Arguments |
|---|---|---|
| PendingScraperReviews | query | $search, $page, $size |
| GuideMembers | query | $guideId, $page, $size |
| Guides | query | $search, $page, $size |
| GuideCommunity | query | $guideId |
| ForumBoard | query | $guideId |
| SiteForumThreads | query | $boardId, $page, $size, $sortBy, $query, $followingOnly, $subscribedOnly, $pinnedOnly |
| UserGuideThreads | query | $creatorId, $page, $size |
| GuideThreads | query | $guideId, $page, $size, $kind |
| GuideThreadsForMedia | query | $scopeShowId, $scopeMangaId, $scopeWorkId, $scopeCharacterId, $scopeType, $page, $size |
| GuideThreadsForHome | query | $scopeType, $page, $size |
| GuideThread | query | $threadId, $replyPage, $replySize |
| CreateGuideCommunity | mutation | $title, $brief, $welcomeMessage, $description, $privacy, $layoutTheme, $themeConfig, $scopeType, $scopeShowId, $scopeMangaId, $scopeWorkId, $scopeCharacterId, $scopeFranchiseKey, $scopeTitle, $relatedShowIds, $relatedMangaIds, $relatedWorkIds, $relatedCharacterIds, $tags, $displayName, $hideProfileLink, $settings |
| JoinGuideCommunity | mutation | $guideId, $displayName, $hideProfileLink |
| LeaveGuideCommunity | mutation | $guideId |
| AcceptGuideInvite | mutation | $guideId, $displayName, $hideProfileLink |
| DeclineGuideInvite | mutation | $guideId |
| CreateGuideThread | mutation | $guideId, $title, $content, $kind, $attachments, $publishTo, $scopeShowId, $scopeMangaId, $scopeWorkId, $scopeCharacterId, $relatedShowIds, $relatedMangaIds, $relatedWorkIds, $relatedCharacterIds, $postImageUploadId, $postImageWidth, $postImageHeight, $postImageBytes, $postImageStagingPath, $postImageOriginalName, $postImageMime |
| EditGuideCommunity | mutation | $guideId, $title, $brief, $welcomeMessage, $description, $privacy, $layoutTheme, $themeConfig, $settings, $scopeType, $scopeShowId, $scopeMangaId, $scopeWorkId, $scopeCharacterId, $scopeFranchiseKey, $scopeTitle, $relatedShowIds, $relatedMangaIds, $relatedWorkIds, $relatedCharacterIds, $tags |
| InviteToGuide | mutation | $guideId, $userId |
| KickGuideMember | mutation | $guideId, $userId |
| SetGuideMemberRole | mutation | $guideId, $userId, $role |
| SetGuideMemberRoles | mutation | $guideId, $updates, $removeUserIds |
| UpdateGuideMemberDisplayName | mutation | $guideId, $displayName |
| UpdateGuideMemberHideProfileLink | mutation | $guideId, $hideProfileLink |
| EditGuideThread | mutation | $threadId, $title, $content, $kind, $locked, $attachments, $scopeShowId, $scopeMangaId, $scopeWorkId, $scopeCharacterId, $relatedShowIds, $relatedMangaIds, $relatedWorkIds, $relatedCharacterIds, $postImageUploadId, $postImageWidth, $postImageHeight, $postImageBytes, $postImageStagingPath, $postImageOriginalName, $postImageMime, $clearPostImage |
| PinGuideThread | mutation | $guideId, $threadId, $pinned |
| SetGuideAttachments | mutation | $guideId, $attachments |
| ToggleGuideSubscribe | mutation | $targetType, $targetId, $subscribed |
| RecommendToCommunity | mutation | $format, $id |

### PendingScraperReviews (query)

```graphql
query PendingScraperReviews($search: UgcSubmissionSearch!, $page: Int, $size: Int) {
  pendingUgcSubmissions(search: $search, page: $page, size: $size) {
    edges {
      _id
      moduleKind
      origin
      title
      summary
      targetType
      targetId
      scopeTitle
      workflowStatus
      lastActionDate
      payload {
        proposedAction
        reviewReason
        mudaeName
        dbCandidateName
        mudaeId
        playId
        format
        stagingEntityId
        stagingRef
      }
      targetCard {
        _id
        title
        thumbnail
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### GuideMembers (query)

```graphql
query GuideMembers($guideId: String!, $page: Int, $size: Int) {
  guideMembers(guideId: $guideId, page: $page, size: $size) {
    edges {
      userId
      role
      joinedDate
      displayName
      hideProfileLink
      user {
        ${t}
      }
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### Guides (query)

```graphql
query Guides($search: GuideSearch!, $page: Int, $size: Int) {
  guides(search: $search, page: $page, size: $size) {
    edges {
      ${m}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### GuideCommunity (query)

```graphql
query GuideCommunity($guideId: String!) {
  guideCommunity(guideId: $guideId) {
    ${e}
  }
}
```

### ForumBoard (query)

```graphql
query ForumBoard($guideId: String!) {
  guideCommunity(guideId: $guideId) {
    ${$}
  }
}
```

### SiteForumThreads (query)

```graphql
query SiteForumThreads($boardId: String, $page: Int, $size: Int, $sortBy: SortByForumThreads, $query: String, $followingOnly: Boolean, $subscribedOnly: Boolean, $pinnedOnly: Boolean) {
  siteForumThreads(boardId: $boardId, page: $page, size: $size, sortBy: $sortBy, query: $query, followingOnly: $followingOnly, subscribedOnly: $subscribedOnly, pinnedOnly: $pinnedOnly) {
    edges {
      ${a}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### UserGuideThreads (query)

```graphql
query UserGuideThreads($creatorId: String!, $page: Int, $size: Int) {
  userGuideThreads(creatorId: $creatorId, page: $page, size: $size) {
    edges {
      ${a}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### GuideThreads (query)

```graphql
query GuideThreads($guideId: String!, $page: Int, $size: Int, $kind: GuideThreadKind) {
  guideThreads(guideId: $guideId, page: $page, size: $size, kind: $kind) {
    edges {
      ${a}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### GuideThreadsForMedia (query)

```graphql
query GuideThreadsForMedia(
  $scopeShowId: String
  $scopeMangaId: String
  $scopeWorkId: String
  $scopeCharacterId: String
  $scopeType: GuideScopeType
  $page: Int
  $size: Int
) {
  guideThreadsForMedia(
    scopeShowId: $scopeShowId
    scopeMangaId: $scopeMangaId
    scopeWorkId: $scopeWorkId
    scopeCharacterId: $scopeCharacterId
    scopeType: $scopeType
    page: $page
    size: $size
  ) {
    edges {
      ${a}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### GuideThreadsForHome (query)

```graphql
query GuideThreadsForHome($scopeType: GuideScopeType!, $page: Int, $size: Int) {
  guideThreadsForMedia(scopeType: $scopeType, page: $page, size: $size) {
    edges {
      ${F}
    }
    pageInfo {
      total
      hasNextPage
      nextPage
      limit
    }
  }
}
```

### GuideThread (query)

```graphql
query GuideThread($threadId: String!, $replyPage: Int, $replySize: Int) {
  guideThread(threadId: $threadId, replyPage: $replyPage, replySize: $replySize) {
    ${h}
  }
}
```

### CreateGuideCommunity (mutation)

```graphql
mutation CreateGuideCommunity(
  $title: String!
  $brief: String
  $welcomeMessage: String
  $description: String
  $privacy: VaildPrivacyEnumType
  $layoutTheme: GuideLayoutTheme
  $themeConfig: GuideThemeConfigInput
  $scopeType: GuideScopeType
  $scopeShowId: String
  $scopeMangaId: String
  $scopeWorkId: String
  $scopeCharacterId: String
  $scopeFranchiseKey: String
  $scopeTitle: String
  $relatedShowIds: [String]
  $relatedMangaIds: [String]
  $relatedWorkIds: [String]
  $relatedCharacterIds: [String]
  $tags: [String]
  $displayName: String
  $hideProfileLink: Boolean
  $settings: GuideSettingsInput
) {
  createGuideCommunity(
    title: $title
    brief: $brief
    welcomeMessage: $welcomeMessage
    description: $description
    privacy: $privacy
    layoutTheme: $layoutTheme
    themeConfig: $themeConfig
    scopeType: $scopeType
    scopeShowId: $scopeShowId
    scopeMangaId: $scopeMangaId
    scopeWorkId: $scopeWorkId
    scopeCharacterId: $scopeCharacterId
    scopeFranchiseKey: $scopeFranchiseKey
    scopeTitle: $scopeTitle
    relatedShowIds: $relatedShowIds
    relatedMangaIds: $relatedMangaIds
    relatedWorkIds: $relatedWorkIds
    relatedCharacterIds: $relatedCharacterIds
    tags: $tags
    displayName: $displayName
    hideProfileLink: $hideProfileLink
    settings: $settings
  ) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### JoinGuideCommunity (mutation)

```graphql
mutation JoinGuideCommunity($guideId: String!, $displayName: String, $hideProfileLink: Boolean) {
  joinGuideCommunity(guideId: $guideId, displayName: $displayName, hideProfileLink: $hideProfileLink) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### LeaveGuideCommunity (mutation)

```graphql
mutation LeaveGuideCommunity($guideId: String!) {
  leaveGuideCommunity(guideId: $guideId) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### AcceptGuideInvite (mutation)

```graphql
mutation AcceptGuideInvite($guideId: String!, $displayName: String, $hideProfileLink: Boolean) {
  acceptGuideInvite(guideId: $guideId, displayName: $displayName, hideProfileLink: $hideProfileLink) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### DeclineGuideInvite (mutation)

```graphql
mutation DeclineGuideInvite($guideId: String!) {
  declineGuideInvite(guideId: $guideId) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### CreateGuideThread (mutation)

```graphql
mutation CreateGuideThread(
  $guideId: String!
  $title: String!
  $content: String!
  $kind: GuideThreadKind
  $attachments: [GuideAttachmentInput!]
  $publishTo: ForumPublishTo
  $scopeShowId: String
  $scopeMangaId: String
  $scopeWorkId: String
  $scopeCharacterId: String
  $relatedShowIds: [String]
  $relatedMangaIds: [String]
  $relatedWorkIds: [String]
  $relatedCharacterIds: [String]
  $postImageUploadId: String
  $postImageWidth: Int
  $postImageHeight: Int
  $postImageBytes: Int
  $postImageStagingPath: String
  $postImageOriginalName: String
  $postImageMime: String
) {
  createGuideThread(
    guideId: $guideId
    title: $title
    content: $content
    kind: $kind
    attachments: $attachments
    publishTo: $publishTo
    scopeShowId: $scopeShowId
    scopeMangaId: $scopeMangaId
    scopeWorkId: $scopeWorkId
    scopeCharacterId: $scopeCharacterId
    relatedShowIds: $relatedShowIds
    relatedMangaIds: $relatedMangaIds
    relatedWorkIds: $relatedWorkIds
    relatedCharacterIds: $relatedCharacterIds
    postImageUploadId: $postImageUploadId
    postImageWidth: $postImageWidth
    postImageHeight: $postImageHeight
    postImageBytes: $postImageBytes
    postImageStagingPath: $postImageStagingPath
    postImageOriginalName: $postImageOriginalName
    postImageMime: $postImageMime
  ) {
    success
    message
    thread {
      ${h}
    }
    guide {
      _id
      threadCount
      pinnedThreadIds
    }
  }
}
```

### EditGuideCommunity (mutation)

```graphql
mutation EditGuideCommunity(
  $guideId: String!
  $title: String
  $brief: String
  $welcomeMessage: String
  $description: String
  $privacy: VaildPrivacyEnumType
  $layoutTheme: GuideLayoutTheme
  $themeConfig: GuideThemeConfigInput
  $settings: GuideSettingsInput
  $scopeType: GuideScopeType
  $scopeShowId: String
  $scopeMangaId: String
  $scopeWorkId: String
  $scopeCharacterId: String
  $scopeFranchiseKey: String
  $scopeTitle: String
  $relatedShowIds: [String]
  $relatedMangaIds: [String]
  $relatedWorkIds: [String]
  $relatedCharacterIds: [String]
  $tags: [String]
) {
  editGuideCommunity(
    guideId: $guideId
    title: $title
    brief: $brief
    welcomeMessage: $welcomeMessage
    description: $description
    privacy: $privacy
    layoutTheme: $layoutTheme
    themeConfig: $themeConfig
    settings: $settings
    scopeType: $scopeType
    scopeShowId: $scopeShowId
    scopeMangaId: $scopeMangaId
    scopeWorkId: $scopeWorkId
    scopeCharacterId: $scopeCharacterId
    scopeFranchiseKey: $scopeFranchiseKey
    scopeTitle: $scopeTitle
    relatedShowIds: $relatedShowIds
    relatedMangaIds: $relatedMangaIds
    relatedWorkIds: $relatedWorkIds
    relatedCharacterIds: $relatedCharacterIds
    tags: $tags
  ) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### InviteToGuide (mutation)

```graphql
mutation InviteToGuide($guideId: String!, $userId: String!) {
  inviteToGuide(guideId: $guideId, userId: $userId) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### KickGuideMember (mutation)

```graphql
mutation KickGuideMember($guideId: String!, $userId: String!) {
  kickGuideMember(guideId: $guideId, userId: $userId) {
    success
    message
    guide {
      ${c}
    }
  }
}
```

### SetGuideMemberRole (mutation)

```graphql
mutation SetGuideMemberRole($guideId: String!, $userId: String!, $role: GuideMemberRole!) {
  setGuideMemberRole(guideId: $guideId, userId: $userId, role: $role) {
    success
    message
    guide {
      ${c}
    }
  }
}
```

### SetGuideMemberRoles (mutation)

```graphql
mutation SetGuideMemberRoles(
  $guideId: String!
  $updates: [GuideMemberRoleUpdateInput!]
  $removeUserIds: [String!]
) {
  setGuideMemberRoles(guideId: $guideId, updates: $updates, removeUserIds: $removeUserIds) {
    success
    message
    guide {
      ${c}
    }
  }
}
```

### UpdateGuideMemberDisplayName (mutation)

```graphql
mutation UpdateGuideMemberDisplayName($guideId: String!, $displayName: String) {
  updateGuideMemberDisplayName(guideId: $guideId, displayName: $displayName) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### UpdateGuideMemberHideProfileLink (mutation)

```graphql
mutation UpdateGuideMemberHideProfileLink($guideId: String!, $hideProfileLink: Boolean!) {
  updateGuideMemberHideProfileLink(guideId: $guideId, hideProfileLink: $hideProfileLink) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### EditGuideThread (mutation)

```graphql
mutation EditGuideThread(
  $threadId: String!
  $title: String
  $content: String
  $kind: GuideThreadKind
  $locked: Boolean
  $attachments: [GuideAttachmentInput!]
  $scopeShowId: String
  $scopeMangaId: String
  $scopeWorkId: String
  $scopeCharacterId: String
  $relatedShowIds: [String]
  $relatedMangaIds: [String]
  $relatedWorkIds: [String]
  $relatedCharacterIds: [String]
  $postImageUploadId: String
  $postImageWidth: Int
  $postImageHeight: Int
  $postImageBytes: Int
  $postImageStagingPath: String
  $postImageOriginalName: String
  $postImageMime: String
  $clearPostImage: Boolean
) {
  editGuideThread(
    threadId: $threadId
    title: $title
    content: $content
    kind: $kind
    locked: $locked
    attachments: $attachments
    scopeShowId: $scopeShowId
    scopeMangaId: $scopeMangaId
    scopeWorkId: $scopeWorkId
    scopeCharacterId: $scopeCharacterId
    relatedShowIds: $relatedShowIds
    relatedMangaIds: $relatedMangaIds
    relatedWorkIds: $relatedWorkIds
    relatedCharacterIds: $relatedCharacterIds
    postImageUploadId: $postImageUploadId
    postImageWidth: $postImageWidth
    postImageHeight: $postImageHeight
    postImageBytes: $postImageBytes
    postImageStagingPath: $postImageStagingPath
    postImageOriginalName: $postImageOriginalName
    postImageMime: $postImageMime
    clearPostImage: $clearPostImage
  ) {
    success
    message
    thread {
      ${S}
    }
  }
}
```

### PinGuideThread (mutation)

```graphql
mutation PinGuideThread($guideId: String!, $threadId: String!, $pinned: Boolean!) {
  pinGuideThread(guideId: $guideId, threadId: $threadId, pinned: $pinned) {
    success
    message
    thread {
      ${a}
    }
    guide {
      _id
      pinnedThreadIds
      threadCount
    }
  }
}
```

### SetGuideAttachments (mutation)

```graphql
mutation SetGuideAttachments($guideId: String!, $attachments: [GuideAttachmentInput!]!) {
  setGuideAttachments(guideId: $guideId, attachments: $attachments) {
    success
    message
    guide {
      ${e}
    }
  }
}
```

### ToggleGuideSubscribe (mutation)

```graphql
mutation ToggleGuideSubscribe(
  $targetType: GuideSubscribeTarget!
  $targetId: String!
  $subscribed: Boolean!
) {
  toggleGuideSubscribe(
    targetType: $targetType
    targetId: $targetId
    subscribed: $subscribed
  ) {
    success
    message
    subscribed
    targetType
    targetId
  }
}
```

### RecommendToCommunity (mutation)

```graphql
mutation RecommendToCommunity(
  $format: CommunityRecommendFormat!
  $id: String!
) {
  recommendToCommunity(format: $format, id: $id) {
    success
    message
    code
    votes
    onRail
    voteLimit
    votesUsed
  }
}
```
