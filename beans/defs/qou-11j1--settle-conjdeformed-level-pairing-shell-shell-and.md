---
# qou-11j1
$schema: bean/1.0.0
title: 'Settle conj:deformed-level-pairing-shell: Shell and pairing energy on the $\Delta N \le 2$ deformed oscillator levels'
status: in-progress
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:35Z
updated_at: 2026-12-26T21:00:00Z
parent: qou-0uga
targets:
    - 'conj:deformed-level-pairing-shell'
---

Tracking bean for the conjecture block conj:deformed-level-pairing-shell in the nuclear-interactions chapter of the QOU paper (block status on main 2026-12-22: verified). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

## 2026-12-22 drain lane D3: re-measured on main 7411057e3ee

The conjecture block is live on main, still `conjecture`, with no `provedIn` or `refutedBy`, and no merged PR settles it. Its statement is a modelling identification, not a statement the algebra alone decides, so it stays open; no claim taken.
Possible duplicate: the block also names qou-dn2m (open) as its tracker.

## 2026-12-22 duplicate check against qou-dn2m (thread "Prove the 3D binding network conjectures")

Not a duplicate; both stay. The block `nuclear-interactions/deformed-level-pairing-shell-conjecture.ts` says "Tracked by bean qou-dn2m", but qou-dn2m is one compute route ("Done when. A preregistered arm with a converged (< 1 keV) shell correction is scored on all 1,051 Q_α, 2,548 B and 1,009 Q_β⁻ against arm_4"). This item tracks settling the conjecture itself (prove, refute or supersede). Related: qou-dn2m.

## 2026-12-25 claim (thread "Diagonalise the ΔN=2 deformed oscillator")

Part taken: remove the numerical premises c1bP inherits from production's LN rule (the 8/10 damped iteration counts and the ±10-doublet window). LN will be iterated to its fixed point, and a window scan preregistered, to report whether c1bP and production move. The pairing strength G and 3w/√A stay with qou-r6r0.

## 2026-12-26 part done: LN step counts and window (thread "Diagonalise the ΔN=2 deformed oscillator")

- Step counts removed: LN at its fixed point. Stage 20 (#19525); production on Carl's tap "Fixed point, and derive the window" (#19636).
- Window: stage 21 (#19693) found no limit under the uniform-ladder renormalisation. Stage 22 (#19757) used a density-following (quantile) reference, which makes the drift 2–10× smaller (≈ 0.005 Δ̄ per step at mw 40–128). Stage 23 (#19782) tested the derived 1/mw tail law, which failed narrowly (outcome X). The window stays a named constant (±10) in production. The limit is recorded as it stands.
- Still open in this bean: G and the 3w/√A pairing term (qou-r6r0), and the modelling identification itself.

## 2026-12-26 stage 24 (owner card "Try deriving the window again")

Smooth cutoff one shell period wide (PR #20115): outcome X. The edge oscillation is gone, but a smooth log-like drift of ~0.01 Δ̄ per step remains, from a density mismatch far from λ. The window stays a named constant. Also: a labelled He-4-dropped Q_α row (owner card, PR #20042).

- 2026-12-26 21:4xZ: restated conj:deformed-level-pairing-shell as Conditional on premises W (±10 window), G (window-renormalised strength), Δ (3w/√A gap), on the owner tap 21:11:49Z. PR litlfred/qou#20153 (ready).
- 2026-12-27: stage 25 (order-6 quantile reference) outcome N: the order-0 offset (~2 spacings, near and far alike) is removed, but the per-entry window drift stays at 0.71x. The drift is shell fluctuation, not far-level bias. PR litlfred/qou#20304 (records). Premise W stays named (#20153 merged).
- 2026-12-27: stage 26 (gap-premise sensitivity; Möller–Nix r_mac labelled input, not derivable) outcome I: c1bP Qα −0.99 pt (edge), B −0.013, Qβ dom −0.59. PR litlfred/qou#20315. Premise Δ stays named.
