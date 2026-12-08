# Methodology

## Study design

Use 26 November 2026 as a proposed pre-announcement baseline, December as the transition period and January 2027 as the post-implementation period. Confirm legal dates against the primary determination. Repeat at comparable UTC times. Include non-Pacific control networks and both IP address families. Historical data is limited to available collector observations.

## Collection

Verify each ASN against RIR records and update the inventory source and verification date. Market labels are not legal jurisdictions. Collect neighbour and prefix inventories, then per-prefix BGP state. Preserve raw responses, request URLs, timestamps and failures in manifests. Check API-reported effective timestamps, prefix coverage and collector availability. PeeringDB records are self-reported and current only; shared exchange membership is not evidence of a session. No pagination is implemented in this release.

## Analysis

Count exact-prefix paths ending in the expected origin ASN. Exclude non-integer AS path elements and other origins. Count each returned observation once, including repeated paths from different collectors. Target presence anywhere in the AS path is not proof of a direct adjacency. Percent = target observations / eligible observations × 100. Zero eligible observations produces a blank percentage. Failed requests remain blank. Comparison joins ASN, prefix and target and reports percentage-point changes, not traffic changes.

Compare the same collector peers across dates before making causal claims; the supplied comparison does not perform peer matching. Inspect raw source_id fields for this additional analysis. Prefix additions and withdrawals require separate examination. A limited pilot may select different prefixes on different dates.

## Interpretation

BGP observations cannot establish traffic volume, contractual relationships, physical routes, spare capacity, citizenship or legal jurisdiction. Supplement with RIPE Atlas measurements, operator confirmation and physical infrastructure records. Distinguish physical, routing, commercial, corporate and jurisdictional diversity and domestic interconnection. Do not infer an outage from a missing route collector observation. Attribute changes to RETN only with corroborating evidence.
