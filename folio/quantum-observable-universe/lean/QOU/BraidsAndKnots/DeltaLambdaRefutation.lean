-- Refuted (owner card 2026-12-25): `r* ≈ 1.585 ≈ log₂ 3` is the convention-C value at the retired literal c₃ = 0.297 MeV; at the producer's c₃ = 0.1915 MeV (convention D, canonical borromean word) r* ≈ 2.458 (owner ruling 2026-12-22). The coincidence r* ≈ log₂ 3 is recorded as refuted; statements about the literal 0.297 below are unchanged.
import Mathlib.Tactic

/-!
# QOU.BraidKnot.DeltaLambdaRefutation — formalize-the-refutation of Δ_λ closure ansätze

The per-isotope binding formula `B(K) = m_e · Σ_λ y_λ χ^λ Δ_λ` requires per-partition
`Δ_λ` values. The per-partition **VALUE is now PROVED** (2026-08-02, sorry-free,
general-n): `Δ_λ = (-1)^{n(λ)}·dim V_λ`
(`QOU.BraidsAndKnots.dtEuler_eq_deltaLambda_unconditional`). The six ansätze refuted
below (Frobenius co-Casimir, Demazure-fibre, LP-Plancherel, LP-Frobenius,
crystal-graph, augmented Markov) did **not** fail on the value — they failed to derive
-- Scope: `r* = μ₃/c₃ ≈ 1.585` in this file is the convention-C value on the `grouped` intra-nucleon word. At the convention-D Markov weights it is `1.549` on that word and `2.458` on the canonical `borromean` word (bean qou-cds5, witness classical-floor-and-rstar-d-band-80dps).
the many-body **MAGNITUDE** `r* ≈ 1.585` (which no per-block `Δ_λ` can supply; the
missing term is super-pairwise, pairwise cap `ρ_A ≤ C(A,2)` proved in
`QOU.MassTheory.exchangeDet_pow_two_le_four`). So the gate rule —
**"do not propose a seventh fit-based ansatz for the magnitude"** — still stands, and
this file operationalises the *magnitude*-refutations (the value is now Lean-proved,
not merely enforced by reviewer vigilance).

This file **operationalises** that rule: a refuted ansatz becomes a machine-checked statement, not
a prose warning.

The co-Casimir ansatz fails by its sign. Its binding-density sum is positive (`≈ +0.173` in units of
`m_e` at the substrate, witness `computations/rho-k-h3a-co-casimir.witness.json`) and the deuteron
target `−B_D/m_e ≈ −4.35` is negative. The target is a measured value, so both numbers are prose. The
statement below holds for every positive sum and every negative target.

## Lemmas

- `positive_sum_misses_negative_target` — no positive rescaling of a positive sum reaches a negative
  target, and the distance to it is larger than the target itself.

Follow-up (per compute-author §3.4): promote to a content-block triple
`rem:frobenius-cocasimir-refuted-deuteron` beside
[`conj:rho-prefactor-structural`](../../../../mass-theory/conj-rho-prefactor-structural.md)
(GAP-A-4), and add the remaining five refuted ansätze as their clean witnessed
numbers become available.

## References

- [leitner2026] `computations/rho-k-h3a-co-casimir.witness.json` (50 dps, `allPassed: true`)
- [leitner2026] `docs/audits/2026-05-18-delta-lambda-gating-context.md` (Option B; the six failed ansätze)
-/

namespace QOU.BraidKnot.DeltaLambdaRefutation

/-- **Refutation by sign.** Let `s > 0` be the sum that an ansatz predicts and `t < 0` the target.
Then no positive normalisation `ρ` repairs it: `ρ s ≠ t`, and the miss `|ρ s − t|` exceeds `|t|`.
So an ansatz with a positive binding-density sum, such as the Frobenius co-Casimir one, cannot
reproduce a bound state, whatever its overall scale. -/
theorem positive_sum_misses_negative_target {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {s t ρ : R} (hs : 0 < s) (ht : t < 0) (hρ : 0 < ρ) :
    ρ * s ≠ t ∧ |t| < |ρ * s - t| := by
  have h : 0 < ρ * s := mul_pos hρ hs
  refine ⟨fun e => absurd (e ▸ h) (not_lt.mpr ht.le), ?_⟩
  rw [abs_of_neg ht, abs_of_pos (by linarith)]
  linarith

/-! ## The six refuted Δ_λ closure ansätze — landscape (anti-re-walk index)

Per AGENTS.md §"Δ_λ gate", six closure ansätze are refuted, and the "no seventh
fit-based ansatz" rule depends on knowing *why* each is dead. They fail by
**structurally different** mechanisms — only the co-Casimir ansatz fails as a clean
miss (the lemma above), so the other five are catalogued here with their
mechanism + the formalisation/audit that carries each refutation, rather than forced
into a miss-shaped lemma they do not fit (which would misrepresent them).

| # | ansatz | refutation mechanism | where |
|---|--------|----------------------|-------|
| B | Frobenius co-Casimir `1/dim_q(λ)` | clean numeric **miss + wrong sign** (gap ≈ 4.526 m_e; pred > 0, target < 0) | **this file** (`positive_sum_misses_negative_target`) |
| C | Demazure-fibre `y_λ·D_w/D_{w₀}` | **tautological** — `Δ_λ ~ 10⁻⁵`, reproduces `M_LO`, vortex-blind | `2026-05-18-delta-lambda-gating-context.md` row C |
| D-Plancherel | LP shadow price `min Σ\|Δ_λ\|·w_λ` | **under-determined** (not a miss) — reproduces Occam exactly, `L∞ = 1.9e-15`; shifts the freedom to the cost choice | gating-context row D-Plancherel |
| D-Frobenius | LP alt cost | under-determined — picks a different singleton (`λ=[6]`, `Δ=−47.16`); same defect | gating-context row D-Frobenius |
| E | crystal-graph (Kashiwara, `q→1`) | **KL-positivity prune** — target `Δ_λ = sgn(w₀)·dim` is mixed-sign, KL multiplicities are `≥ 0`, so no `Σ_w n^w_λ·X_w` can supply the chirality sign | Lean sorry-free `QOU.BraidsAndKnots.deltaSign_mixed`; `2026-06-16-option-e-probe4-kl-positivity-prune.md` |
| F | Wenzl-bridge augmented Markov | **ill-posed** — over-determined axiom set (closure-pickle) | gating-context row F |

The lemma above is the machine-checked face of row B; rows C/D/F are
refuted by mechanism (documented, not miss-shaped); row E is independently Lean-proved.
Together these close the "no 7th ansatz" gate: a candidate must defeat **all six**
distinct mechanisms, not merely beat one number. -/

end QOU.BraidKnot.DeltaLambdaRefutation
