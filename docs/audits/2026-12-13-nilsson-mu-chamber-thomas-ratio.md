# The Thomas ratio μ = 1/2 is outside the 7/7 magic chamber (N43 (d), N50) — 2026-12-13

Thread "Close mass-tower and nuclear named choices", epic qou-4iop. Preregistration
[`computations/probes/nilsson_mu_chamber/PREREGISTRATION.md`](../../computations/probes/nilsson_mu_chamber/PREREGISTRATION.md),
committed alone first (`31899e644`). Lean
[`QOU/Nuclear/NilssonMuChamberWindow.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NilssonMuChamberWindow.lean)
(sorry-free). No measured value enters any statement; nothing is wired; no register row changes.

## Literature first
Nilsson (1955): V = −2κ ħω₀ l·s − κμ ħω₀ (l² − ⟨l²⟩_N). Thomas precession gives the factor ½ in the
spin–orbit reduction. Raychev–Roussev–Lo Iudice–Terziev (1998, nucl-th/9709034, not held in `library/`;
arxiv not reachable): the u_q(3) ⊃ so_q(3) oscillator reproduces the Nilsson l² term with τ ≈ 0.022.
Corpus: audits 2026-12-06 spin-orbit surface-D and ratio-window (the closure window spans C/D ≈ 2.2–22
on a grid; C = q₀−1, D = (q₀−1)/4 gives 6 of 7, missing 126), 2026-12-12 N50 audit (the two unchecked
items: sign and unit).

## 1. Sign and unit (P1 held)
`twiceNilssonCentroidEnergy` (chamber convention) is 2Nω − D(2ℓ(ℓ+1) − N(N+3)) − 2ℓC (aligned), i.e.
C = κ and D = κμ, both positive and in units of ω = ħω₀. `nilssonCentroidLevel` (Dirac-scale convention)
has C_dirac = −2κ, D_dirac = −κμ. So C = −C_dirac/2 and D = −D_dirac. The hypothesis pair
(C_dirac, D_dirac) = (−(q−1), −(q−1)/4) is (C, D) = ((q−1)/2, (q−1)/4) in the chamber, as the belt-scale
block already writes. The N50 comparison was in the right sign and unit.

## 2. The μ window of the chamber (P2 held, proved)
`InZeroFPSevenMagicGapChamber.mu_window`: every chamber point has C < 4D and 41D < 17C, i.e.
**1/4 < μ < 17/41 ≈ 0.4146**. Facets 1 and 6 give the lower bound, facets 3 and 4 the upper. The exact
hexagon vertices at ω = 1 (`vertices.py`, fractions) have μ ∈ {17/41, 6/17, 3/10, 11/29, 4/13, 1/4}, so
both bounds are attained at vertices and cannot be improved.

## 3. The Thomas ray (P3 held, scope (b))
`not_chamber_of_thomas_ratio`, `not_chamber_of_thomas_ratio_scaled`: μ = 1/2 (C = 2D) meets the chamber
for no ω and under no common normalisation n of (C, D). So N43 (d) with any one radial normalisation for
both coefficients (raw q⁻²(q−1), kinetic q−1, or ρ-dressed) cannot give all seven magic gaps, at every q.
The invariant is the proved facet pair (3, 4); this is the exact form of the 6-of-7 result of the
2026-12-06 grid. Scope: the 7/7 zero-false-positive chamber with q-independent (C, D) across shells; an
N- or A-dependent μ (as in fitted Nilsson tables) is not covered.

## 4. What this does to the N50 candidate link (P4 held, scope (a))
At the proton q₀ (illustration, `n50_mu.py`): the candidate D = q⁻²(q−1)/4 sits in the chamber only
paired with C_K = ρ(q−1)/2, giving μ = 1/(2ρq²) ≈ 0.3325; N50 itself gives μ = (11/500)/C_K ≈ 0.3278.
Both are inside (1/4, 17/41). But the candidate reads C and D at two different normalisations; if the
Thomas reduction is applied to the same C, μ = 1/2 and the point is excluded. So the candidate link is
**not** the N43 (d) reading: N50 cannot be merged into N43 (b)(d) as a Thomas relation. What the chamber
needs is μ strictly between 1/4 and 17/41, and no corpus quantity supplies a μ in that range yet.

## Consequences for the register (no change made)
- N43 clause (d) as written (D = −(q−1)/4 with C = −(q−1)) is outside the chamber for every q.
- N50 stays counted; its candidate link to N43 (b)(d) is weakened to a coincidence of D alone.
- A derivation of D needs a source for μ ∈ (1/4, 17/41), not the Thomas ½.

## Checks
Lean: `lean -DautoImplicit=false -s 65536` exit 0 against freshly built `MathlibExt.MagicNumbers` and
`RibbonTwistSpinOrbitShapeAndWindow`; `#print axioms` shows only propext, Classical.choice, Quot.sound.
Python: exact fractions for the vertices; mpmath at `set_compute_dps()` for the q₀ illustration.
