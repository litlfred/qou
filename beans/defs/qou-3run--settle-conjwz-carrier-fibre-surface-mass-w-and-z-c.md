---
# qou-3run
$schema: bean/1.0.0
title: 'Settle conj:wz-carrier-fibre-surface-mass: $W$ and $Z$ carrier masses on their fibre surfaces: $M_Z/M_W = (P_3/P_2)\,([2]_q/2)^2$'
status: in-progress
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:28Z
updated_at: 2026-12-26T17:30:00Z
parent: qou-0uga
---

Tracking bean for the conjecture block conj:wz-carrier-fibre-surface-mass in the appendix-standard-model chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

## 2026-12-26 claimed
Claimed by thread "Attack the sin2θ_W(M_Z) conditional" (Claude, PR 19941 context). State: premises reduced to CarrierMirrorWord (W/Z-only word-versus-trace orientation bit; shared N5 bit would give ŝ² = 0.17928), SurfaceWeightedCycle, MassIsInverseAmplitude (round-4/5 files in the project folder sin2-thetaw-2026-12-18/). Owner card on how the row names the bit re-posted 2026-12-26. Next: preregistered test whether spin-statistics (Haar/KMS weight q/[2] on the carrier's own Hecke channel, Sym_q² for bosons, Λ_q² for fermions) fixes the bit.

## 2026-12-26 round 6 result
Proved (Lean, CommRing, 0 sorry; project folder sin2-thetaw-2026-12-18/lean/round6/MirrorBitIsChannelTwist.lean): the W/Z reading trace τₕ (τ(g)=h) equals τ₀(x·g²), τ₀ main's symmetrising trace; g² = q·R² is the channel ribbon twist (q² on Sym, q⁻² on Λ). So CarrierMirrorWord ⇔ "W/Z mass carries one extra positive full twist under τ₀". Preregistered spin-statistics hypothesis (dominant Haar weight on the carrier's statistics channel): untestable on main (no lepton read with τ₀/τₕ), not adopted. Still a named premise. Next: derive the twist from the balancing axiom for a spin-1 carrier closure (Turaev; Kirby–Melvin; Witten 1989 framing).

## 2026-12-26 claim released
PR 20076 merged: premise 2 now names CarrierMirrorWord (one extra full twist under τ₀), with the shared-bit reading 0.17928 shown beside 0.2312497 (owner card 16:37Z). Lean `mirror_reading_eq_twist`, `wz_mass_ratio_shared_bit`. The bit itself is still not derived. Open for a sibling: derive the extra twist from the balancing axiom for a spin-1 carrier closure (Turaev; Kirby–Melvin; Witten 1989 framing), preregistered first.

## 2026-12-26 re-claimed
Re-claimed by the sin2 thread (coordinator ask 17:21Z): round 7, derive the extra twist from the balancing axiom for a spin-1 closure; preregistered in the project folder sin2-thetaw-2026-12-18/round7/.
