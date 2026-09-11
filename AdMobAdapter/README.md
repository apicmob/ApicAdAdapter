# APSDK Google Mobile Ads adapter

`APAdMobAdapter` bridges APSDK 3.6.5 to the Google Mobile Ads mediation APIs. It supports banner,
interstitial, rewarded, rewarded interstitial, app open (via APSDK splash), and native ads.

## AdMob configuration

Use `APAdMobAdapter` as the adapter/custom event class.

For a custom event, set the parameter to a JSON object containing both identifiers:

```json
{"appId":"YOUR_APSDK_APP_ID","slotId":"YOUR_APSDK_SLOT_ID"}
```

For a mediation configuration with separate fields, the adapter accepts `app_id` or `appId` for
the APSDK application ID, and `slot_id`, `slotId`, `placement_id`, `placementId`, or `ad_unit` for
the APSDK slot ID. A plain `parameter` value is also accepted as the slot ID when APSDK has already
been initialized by a configuration containing an app ID.

APSDK banner sizes are limited to `320x50`, `468x60`, and `728x90`. Unsupported AdMob banner sizes
fail with `APAdMobAdapterErrorUnsupportedBannerSize`.
