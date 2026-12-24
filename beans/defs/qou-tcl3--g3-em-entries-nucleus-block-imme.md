---
# qou-tcl3
$schema: bean/1.0.0
title: 'G3: EM ranks 0,1,2 on the nucleus block (Coulomb)'
status: todo
type: task
priority: high
tags:
    - compute-accuracy
    - term-completeness
created_at: 2026-11-27T20:25:00Z
updated_at: 2026-12-05T09:45:00Z
parent: qou-tcl0
---

No binding formula on record has em entries: no Z²-type term. Rank cap 2 for a two-body operator gives a + b T_z + c T_z² inside a multiplet (derived from the cap, not imported). Feeds B, Q_β, Q_α (ΔB constant 9.5366 MeV along the alpha line, #9653), mirror nuclei.

RESULT: PR #9691, EM channel a=A(A-2)/8, b=(A-1)/2, c=1/2 derived; r_rms open

## 2026-11-27T23:59Z — ring-valued ledger (PR #9839)
EM channel put on the ring mass as one factor μ per proton pair (`QOU/Nuclear/CoulombRingLedger.lean`, sorry-free). Any additive reading (log, or energy `−q∂ log`) gives the IMME ledger with derived a, b, c and ε = reading(μ); ratios reading-independent; log and energy pair weights are two readings of one μ. Open: which μ (same open scale as r_rms). Audit `docs/audits/2026-11-27-coulomb-ring-ledger.md`.
PR #9839 merged 2026-11-27T23:53Z. Remaining open item: derive μ (the EM ring factor) — same scale gap as r_rms.

## 2026-11-28 — μ from the vertex pair (PR #9854)
Pre-registered μ₁ = 1 − αh² (one photon vertex pair, #9841). ε_log 1.349 keV, ε_U 1.262 keV; ~570× below ³H/³He, and needed ε ∝ A^{-1/3}. Scope (a): the open piece is the energy-to-length map (qou-mbfv).

## 2026-11-28 — size law (PR #9859)
Under homogeneity + additive volume: ε³A = const (Lean CoulombBlockSize). Mirror max/min 2.10 → 1.24. One length κ³/v left, shared with qou-mbfv.

## 2026-11-28 — Coulomb length reduces to cell radius c (PR #9866)
Unit CAL-3 λ̄_π, A^(1/3) derived (#9859); only c selected. Arms c=1 and c³=3/2 recorded, none adopted (owner card). Next lever: derived p-shell shape (A≥5) replacing the imported ball.

## 2026-11-28 — derived p-shell shape (PR #9870)
ν = 3/2 q-Hankel, f 0.514→0.509 for Z 3..8 (index alternates ≤0.5%); A=5 jump gone. Comparison (c=1): misses one-signed +7..+28%; lever is c (owner card). Not wired (17 witnesses).

2026-11-28: owner ruling. c stays open with two labelled arms (c = 1, c³ = 3/2); neither is adopted. Recorded in owner-rulings.md (PR #9905).

2026-11-28 (merge-steward): Division-free Arm A / Arm B cubic isobaric Coulomb step + composite beta^- benchmark probe landed on `origin/main` in PR #10000; cell radius `c` remains open per 2026-11-28 ruling.

## 2026-12-03 — shared cell length (PR #10962, issue #10960)
Criterion N: sector normalisation (q=1 limit −1/3); [2]^3 row (E07 −0.757) fails. H-cell (Lean SharedCellCoulomb, no instance): EM(n−p)/ΔE_C(3He−3H) = −3^(1/3)/3, c-free. Arms −0.456 / −0.398 MeV; c-free × measured split −0.367 MeV, short of −0.58..−1.30. Scope (a). Open: strand self-energy, magnetic term. Audit docs/audits/2026-12-03-np-em-shared-cell-length.md.


## 2026-12-03 — EM energy unit length class (PR #11060, issue #11059)
The pion length class λ̄_π in α·ħc/(c·λ̄) is not forced by the word. GAP 1(a) of the 2026-07-13 audit predates the Hopf electron: Δ = σ₀σ₁σ₀ is a cyclic rotation of σ₀²σ₁ (Markov stabilisation of π⁺ = σ₀²); exact D traces equal q³(q⁴+1)/(q²+1)². Fork {m_e, m_π} closed only by data (m_e arm ×270 off). Surviving route: module (colour) data, a reading. Lean trace_aba_eq_aab / aba_isConj_aab. Scope (a). Audit docs/audits/2026-12-03-em-energy-unit-scale-class.md.


## 2026-12-05 — status (PR #11758)
EM ranks derived (#9691, #9839); open item unchanged: the cell c / r_rms (owner: two arms, none adopted). The strong partner of m_n − m_p cannot be enlarged by the weak-current loop (unit change, scope a). Audit docs/audits/2026-12-05-np-current-loop-is-a-unit-change.md.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Open item unchanged since PR #11758: the cell c / r_rms; site-sum Coulomb branch is the live route. Grouped under Theme C (Coulomb radius and shape).

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
