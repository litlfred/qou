---
# qou-sihb
$schema: bean/1.0.0
title: Faddeev Phi_b state-integral holomorphic blocks, qou-values MPFR binary splitting & Huygens-Abel-Catalan bridge
status: completed
type: task
priority: high
created_at: 2026-11-28T17:02:20Z
updated_at: 2026-11-29T16:44:57Z
parent: qou-dk7p
---

## Summary
Formalize Faddeev $\Phi_b$ state-integral pole residues = Hahn–Exton $q$-Bessel holomorphic blocks, `crates/qou-values` 250-dps MPFR binary splitting for $\mathrm{Vol}(4_1)$ and Catalan $G$, and `HuygensTautochroneAndAbelCatalanBridge.lean`.

- **2026-11-28 (completed)**: Landed PR `#10065` (`cabd5bcf90a2` -> `9eb571ce75ea2ed078c028d0413a3b733202e4b2`): Faddeev $\Phi_b$ state-integral pole residues = Hahn–Exton $q$-Bessel holomorphic blocks (`StateIntegralResidueHolomorphicBlocks.lean` + 85-dps probe), `crates/qou-values` `< 300 µs` 250-dps MPFR bit-identical `vol_4_1` & `catalan_g` binary splitting, and `HuygensTautochroneAndAbelCatalanBridge.lean` ($B(X)(1 - 2X C(X)) = 1$ over `[CommRing R]` + cycloid evolute self-duality).
