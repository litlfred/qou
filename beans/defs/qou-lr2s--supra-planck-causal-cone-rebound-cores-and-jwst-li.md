---
# qou-lr2s
$schema: bean/1.0.0
title: 'Supra-Planck causal-cone rebound cores and JWST Little Red Dots open-problem section (folio/speculative-open-problems/)'
status: todo
type: task
priority: normal
parent: qou-spm2
created_at: 2026-12-08T20:06:35Z
updated_at: 2027-01-01T05:22:00Z
targets:
    - 'conj:three-phase-balmer-cutoff'
---

Open coupled Fefferman-gravity + causal-cone `PolynomialQuantumStress` balance for supra-Planck rebound radius $R_{\mathrm{rebound}}(M, q_0) \gg \ell_P$ (barriers at row truncation, $q = \varphi$, and spiroid saddle $q = \varphi^2$) + two falsifiable JWST LRD bridges ($z > 10$ heavy seeds from local-aeon/rebound cores; suppressed hard-X-ray corona & jetlessness from thermalization at $R_{\mathrm{core}} \gtrsim r_S$ vs Compton-thick gas cocoons), citing CrossRef-verified `matthee2024` (*ApJ* 963, 129) and `greene2024` (*ApJ* 964, 39) with explicit core-vs-$30\text{--}150\,\mathrm{pc}$-cocoon scale separation (pairs with `qou-cs3t`).


## 2026-12-09 Upgrade Spec: Gabriel's-Horn Hyperbolic Cusp & Differential-q Redshift (`SRS v4 M1/M4/M9` + `GB-L3`)

Existing monograph anchor inspected: `folio/quantum-observable-universe/predicted-spectra/predicted-spectra.ts` (`sec:jwst-aeon-initiations`, lines 464-482: `jwst-aeon-initiations-intro`, `spectrahedral-phase-collapse`, `tilting-module-rigidity-context`, `gauge-conformal-invariance-interpretation`) + `folio/quantum-observable-universe/information-theory/penrose-ccc.md` (item 3: chart-local aeon horizons vs global CCC).

### Planned Stage-T2 + Stage-T5 Blocks
1. `def:q-cusp-horn-chain` (Stage T2, `[CommRing R]`, `0 ℝ/ℂ`): Chain of `K` `ThurstonShape R` simplices (`M1`) with local `QCarrier R` units `(q_j, q_j⁻¹)` composing shifts via `M9.2` cleared hyperbolic formal group `(X₁, Y₁) ⊕_hyp (X₂, Y₂) = (X₁Y₂ + X₂Y₁, Y₁Y₂ + X₁X₂)` and `cayleyMap` multiplicative `q`-spiral `∏ q_j`.
2. `thm:differential-q-redshift-lever` (Stage T2, `DualNumber R`): Under logarithmic tangent lift `q ↦ q + ε q`, `q⁻¹ ↦ q⁻¹ - ε q⁻¹`, prove `D_{ln q}(h_q) = d_loop`, `D_{ln q}(d_loop) = h_q`, `d_loop² - h_q² = 4`, giving exact multi-strand skein elasticity `d_loop / h_q = 9.61878...` at `q₀` (and `1/(q₀ - 1) = 9.09269...` on `ħ_q`), strictly amplifying `Fe II` `d`-braids and `OC-5` `δ_Z = (Z - 6) h_q` (`N/C`) relative to 1-strand `E_Ryd(q)`.
3. `conj:three-phase-balmer-cutoff` + algebraic horn-cutoff proposition (Stage T2 + T5): Three radial zones along `q(ρ)` (Phase 1 outer `Tier C0` rim at `q₀` obeying IGM `|Δα/α| < 10⁻⁵` on narrow `[O III]`; Phase 2 `Tier C1/C2` `n = 2` waveguide cutoff `< 364.6 nm` suppressing X-rays and inverting `Hβ > Hα` trough depth while leaving `n = 3` Paschen below cutoff; Phase 3 inner `q`-spiral `q`-exponential Balmer wings de-inflating virial `M_BH`).
4. `zadacha:jwst-lrd-differential-audit` (Stage T5, 95-dps `.witness.json`): Zero-fit `Δq`-eliminated slope ratios `δz_i / δz_j = κ_i(q₀) / κ_j(q₀)` across CrossRef-verified JWST NIRSpec LRD datasets (`matthee2024`, `greene2024`, plus DOI-verified 2025-2026 targets). Strictly `0` per-galaxy fitted `Δq` parameters (`CAL-1/2/3`); clean `u = √q -> q̌` notation violation in `spectrahedral-phase-collapse.md`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried a redundant `id: qou-lr2s` beside its `# qou-lr2s` line; removed the duplicate key (no other change).

## Progress 2026-12-20 (thread "Explore q phase transitions for BAO and little red dots")
- Step 2 (differential-q redshift lever) already exists in `GabrielsHornDifferentialRedshift.lean`; nothing to add. LRD throat (u ≤ 1e-3) crosses no q-ILP edge (audit `docs/audits/2026-12-15-baryon-pressure-ladder.md` §3, PR #15012).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: a solved Fefferman-gravity and quantum-stress balance that yields the rebound radius. The redshift lever is already on main.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Re-parented to `qou-spm2` under dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*) per owner directive.
