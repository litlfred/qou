---
# foxn
$schema: bean/1.0.0
title: 'Integration: detangler watcher - forward-ref (3 items)'
status: completed
type: task
priority: normal
created_at: 2026-06-21T21:46:07Z
updated_at: 2026-07-05T22:50:00Z
---


> **Resolved 2026-07-05 (swarm 3, PR #3372).** The new fluid-dynamics forward-ref (prop:two-vortex-channel-algebra → def:van-der-waals-hopf-channel) was a false L-dependency: the prop is proved abstractly over generic R from self-contained axioms; the Hopf-channel ref was motivational only. Dropped the spurious uses[] edge, kept the prose cross-ref. forward_ref_classifier: 0 matches.
