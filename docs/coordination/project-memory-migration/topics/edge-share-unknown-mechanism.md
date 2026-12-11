---
name: edge-share-unknown-mechanism
description: 2026-12-06 z_D^sqrt2 near-match wired as unknown-mechanism Conditional row; nil effect; PR 12515, issue 12514
---
- PR 12515, issue 12514, probe computations/probes/edge_share_unknown_mechanism/ (prereg first), audit docs/audits/2026-12-06-edge-share-unknown-mechanism-column.md, Lean QOU/Core/BulkShareUnknownMechanism.lean (lean-direct exit 0, class no instance; x(q)=log_zD(1/2) is a definition; (1/2)^sqrt2<1/2 so no classical limit).
- Owner 2026-12-06: restate analytic claims as located cuts, no reals assumed. Class now: share^n < zD^p when p^2<2n^2, zD^p < share^n when p^2>2n^2, over [CommRing R][LinearOrder R] (a Field class trips the base-ring ratchet; Real.rpow/sqrt trip transcendental-per-theorem). Strangler diff clean on 9 ratchets. q0-anchor 1 unstamped witness is pre-existing on main.
- Row binding_edge_share_unknown_mechanism = one-cell row +0.004 points (2.907->2.908 %). Bulk exponent scan optimum 1.47 (weighted), 1.44 (mean); decoy 1.5 beats sqrt2 weighted. Grammar null 5.7 %. Gain is from the one-cell jump, not the exponent. Alpha-multiple excess worsens under one-cell share (D(16O) 22.6 -> 27.8 MeV).
- Lean setup on bare container: bash scripts/setup-lean-toolchain.sh (6.5 min), then source scripts/lean-direct-env.sh.
