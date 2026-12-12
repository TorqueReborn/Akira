# Syncing MKissa Crypto Parameters

When `mkissa` deploys a new frontend build, its obfuscated client-crypto parameters (`buildId`, `mask`, `bootPrefix`, `joinDelimiter`, `parts`, `epochMs`) can change. If `AkiraFlutter` uses outdated parameters, episode loading fails with:

```
Bootstrap HTTP 403: {"error":"invalid_boot_token"}
```

## Files in AkiraFlutter

- `lib/core/config/mkissa_config_provider.dart`: Holds `MkissaClientConfig` defaults, `fallback()`, `fromJson()` defaults, `currentBuildId`, `_discoverFromNetwork()`, and `_prefKey` (bump `_prefKey` whenever parameters change so cached `SharedPreferences` configs are invalidated).
- `lib/features/player/services/decryptor.dart`: Implements `deriveSeed`, `deriveMask`, `generateXAaBoot`, `getBootstrap`, `deriveKey`, and `generateAaReq`.

## Step 1: Locate the MKissa JS Chunk

In the built `mkissa` static directory (or from `https://mkissa.to/_app/immutable/chunks/`), find the `.js` chunk containing `x-aa-boot`:

```powershell
Get-ChildItem -Path "<mkissa_dir>\all\mk\_app\immutable\chunks" -Filter "*.js" | Select-String -Pattern "x-aa-boot"
```

Check `https://mkissa.to/_app/version.json` to confirm the active `buildId`.

## Step 2: Extract `buildId`, `mask`, `bootPrefix`, `joinDelimiter`, and `parts`

Strip ES module `import`/`export` statements and `import.meta` from the chunk, mock browser globals (`window`, `document`, `localStorage`, `URLSearchParams`, `TextEncoder`, `TextDecoder`, and imported Svelte symbols via a `Proxy`), and hook `crypto.subtle.importKey` and `crypto.subtle.sign` in a Node.js `vm` context:

- **`buildId`**: `dd` / `Pr`
- **`mask`** (32-byte hex): first `importKey` argument
- **`bootPrefix`**: `sign` stage 1 message before `<buildId>` (e.g. `5QBMvTG:194` -> `5QBMvTG:`)
- **`parts` & `joinDelimiter`**: `sign` stage 2 message (e.g. `k7/mkissa/5/194/mkissa.to` -> `joinDelimiter: '/'`, `parts: ['lane', 'group', 'epoch', 'buildId', 'host']`)
- **`hT({ buildId, epoch, keyGroup: 'mkissa', refererHost: 'mkissa.to', contentLane: 'k7' })`**: returns the exact expected `x-aa-boot` hex string.

## Step 3: Compute `fragments` for `MkissaClientConfig`

`Decryptor.deriveSeed` in `decryptor.dart` computes `seed[i] = buildId.codeUnitAt(i % buildId.length) ^ ((i * saltMul + saltAdd) & 0xFF)`.

With `saltMul = 0`, `saltAdd = 0`, `fragMul = 0`, `fragAdd = 0`, compute the 4 base64 fragments directly from the 32-byte `mask` and `buildId`:

```js
const mask = Buffer.from('<32_BYTE_MASK_HEX>', 'hex');
const buildId = '<BUILD_ID>';
const frags = [];
for (let lane = 0; lane < 4; lane++) {
  const buf = Buffer.alloc(8);
  for (let pos = 0; pos < 8; pos++) {
    const idx = lane * 8 + pos;
    buf[pos] = mask[idx] ^ buildId.charCodeAt(idx % buildId.length);
  }
  frags.push(buf.toString('base64'));
}
console.log(JSON.stringify(frags));
```

## Step 4: Verify `epochMs` and Bootstrap Endpoint

Test against `https://api.mkissa.net/client-crypto/v1/bootstrap?buildId=<BUILD_ID>&k=k7` with `curl`:

```powershell
curl.exe -s -i "https://api.mkissa.net/client-crypto/v1/bootstrap?buildId=<BUILD_ID>&k=k7" `
  -H "Origin: https://mkissa.to" `
  -H "Referer: https://mkissa.to/" `
  -H "x-build-id: <BUILD_ID>" `
  -H "x-aa-boot: <X_AA_BOOT>"
```

A `200 OK` response returns `epoch`, `epochMs`, `graceMs`, `switchAt`, `partB`, and `k`. Ensure `epochMs` in `MkissaClientConfig` matches the returned `epochMs`.
