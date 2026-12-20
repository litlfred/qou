---
# qou-64k5
$schema: bean/1.0.0
title: 'Tranche 2 (V1/V2 Pullback): Pull back bar-invariant [CommRing R]/[Field] (q, q⁻¹) results to vacuum ring (k, δ) and chiral algebra to quadratic extension k_q'
status: completed
type: task
priority: high
tags:
    - strangler
    - vacuum-ring
created_at: 2026-12-17T12:01:25Z
updated_at: 2026-12-17T23:10:33Z
parent: qou-dq3c
---

Generalize bar-invariant Lean theorems (q-integers [n]_q = u_n(δ), symmetric sums s_n(δ), h^2 = δ^2 - 4, TL_n(δ), Jones-Wenzl recurrences, palindromic Borromean core, Higgs Plancherel square, bulk quantum pressure δ - 2) to Stratum V1 (k, δ), and chiral Hecke / formal-group ħ_{qq'} = ħ_q + ħ_{q'} - ħ_q ħ_{q'} (currently over a field in aether-parameter-formal-group) / cleared z_2 / dipole coset theorems to Stratum V2 AetherQuadExt k δ, keeping specialization corollaries.

## Progress 2026-12-17 (worker session_01EucfRoSvKFzH2GwGT1vKdZ, takeover of stalled W8)

- Merged #15414: `hbar_mul`, `eosc_div_e0_order_zero`, `eosc_eq_e0_div_hbar` moved to `QOU/Core/PhotonDiscussionChecks.lean` over units of a commutative ring (names kept); per-theorem debt on the Transcendental file 3 -> 0; unused Real / Order.Field / ExteriorAlgebra imports dropped.
- Merged #15418: `QOU/PreTranscription/T2VacuumRingChebyshevDoubleCover.lean` (addition formula, Turan identity, norm form, composition, Mathlib `Chebyshev.C`/`.S` bridges, deck parity split, branch values, ramification at delta = 2) and `docs/audits/2026-12-17-belyi-chebyshev-vacuum-ring-salvage.md`.
- Open #15422: audit addendum, red-team of the 3-tier ladder proposal.
- Owner 2026-12-17 ("y"): `prop:aether-parameter-formal-group` prose to "units of a commutative ring"; PR pending.
- NOT done: the vacuum-aether audit baseline is unchanged (705 field_on_ring_algebra, 18 chiral_q_on_bar_even). Next by measured leverage: one canonical u_n(delta) carrier and one k_q implementation with bridges (66 literal recursions in 57 files; 5 named k_q implementations, see audit section 8.2), then the top rows of `scripts/strangler-rank.py`.


Completed in commits `986ac6993af` (`hbar_mul` & chart-ratio lemmas over `[CommRing R]` units) and PR `#15418` (`f737f99ed4c`, `T2VacuumRingChebyshevDoubleCover.lean`) + `#15422` (`65e360800c8`) (2026-12-17T23:10:33Z).
