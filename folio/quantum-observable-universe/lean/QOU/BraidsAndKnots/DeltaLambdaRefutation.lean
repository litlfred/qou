import Mathlib.Tactic

/-!
# QOU.BraidKnot.DeltaLambdaRefutation — formalize-the-refutation of Δ_λ closure ansätze

The per-isotope binding formula `B(K) = m_e · Σ_λ y_λ χ^λ Δ_λ` requires per-partition
`Δ_λ` values. The per-partition **VALUE is now PROVED** (2026-08-02, sorry-free,
general-n): `Δ_λ = (-1)^{n(λ)}·dim V_λ`
(`QOU.BraidsAndKnots.dtEuler_eq_deltaLambda_unconditional`). The six ansätze refuted
below (Frobenius co-Casimir, Demazure-fibre, LP-Plancherel, LP-Frobenius,
crystal-graph, augmented Markov) did **not** fail on the value — they failed to derive
the many-body **MAGNITUDE** `r* ≈ 1.585` (which no per-block `Δ_λ` can supply; the
missing term is super-pairwise, pairwise cap `ρ_A ≤ C(A,2)` proved in
`QOU.MassTheory.exchangeDet_pow_two_le_four`). So the gate rule —
**"do not propose a seventh fit-based ansatz for the magnitude"** — still stands, and
this file operationalises the *magnitude*-refutations (the value is now Lean-proved,
not merely enforced by reviewer vigilance).

This file **operationalises** that rule per the *formalize-the-refutation* discipline
(`.claude/skills/local/compute-author.md §3.4`): a refuted ansatz becomes a
machine-checked inequality `tol < |prediction − target|`, not a prose warning, so the
dead ansatz cannot be silently re-proposed and slip past review.

**Symbolic since 2026-12-11** (owner ruling, verbatim option "Symbolic + remark
(Recommended)"): no measured number appears in this file. The predicted sum `p`,
the target `t` and the tolerance `tol` are variables over any linearly ordered
commutative ring. The comparison with the measured deuteron target
(`−B_D/m_e ≈ −4.353`) and the computed co-Casimir sum (`≈ +0.173`, witness
`computations/rho-k-h3a-co-casimir.witness.json`) is the remark
`rem:frobenius-cocasimir-refuted-deuteron-measured-comparison`, outside any proof.
The former `ℚ` literals `coCasimirSum`, `targetSigned`, `closureGap`, `tol` and the
`norm_num` lemma `coCasimir_closureGap_eq` are retired (Recycle Bin).

## Lemmas

- `coCasimir_refuted_deuteron` — **magnitude** refutation, symbolic: a prediction
  `p ≥ 0` misses any target `t` with `t + tol < 0` by more than `tol`.
- `coCasimir_wrong_sign` — **sign** refutation, symbolic: for every positive
  normalisation `ρ`, a positive prediction `ρ·p` differs from a negative target, and
  the miss is at least `|t|`.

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

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A prediction of nonnegative sign misses a negative target by at least the
target's size: `0 ≤ p`, `t < 0` give `−t ≤ |p − t|`. -/
theorem miss_ge_of_wrong_sign {p t : R} (hp : 0 ≤ p) (ht : t < 0) :
    -t ≤ |p - t| := by
  rw [abs_of_nonneg (by linarith : (0 : R) ≤ p - t)]
  linarith

/-- **Refutation (magnitude), symbolic.** Let `p ≥ 0` be the binding-density sum
predicted by a `Δ_λ` closure ansatz and `t` the deuteron target. If the target lies
more than `tol` below zero (`t + tol < 0`), the prediction misses it by more than
`tol`: `tol < |p − t|`. The Frobenius co-Casimir sum is such a `p`; the comparison
with the measured target is the measured-comparison remark. -/
theorem coCasimir_refuted_deuteron {p t tol : R} (hp : 0 ≤ p) (ht : t + tol < 0) :
    tol < |p - t| := by
  rcases le_or_gt 0 tol with h0 | h0
  · have h := miss_ge_of_wrong_sign (t := t) hp (by linarith)
    linarith
  · exact lt_of_lt_of_le h0 (abs_nonneg _)

/-- **Refutation (sign), symbolic.** A positive prediction `p` against a negative
target `t` cannot be repaired by any positive overall normalisation `ρ`: `ρ·p` stays
positive, so it never equals `t`, and it misses `t` by at least `|t|`. -/
theorem coCasimir_wrong_sign {p t ρ : R} (hp : 0 < p) (ht : t < 0) (hρ : 0 < ρ) :
    0 < ρ * p ∧ ρ * p ≠ t ∧ -t ≤ |ρ * p - t| := by
  have hρp : 0 < ρ * p := mul_pos hρ hp
  exact ⟨hρp, fun h => absurd (h ▸ hρp) (not_lt.mpr ht.le),
    miss_ge_of_wrong_sign hρp.le ht⟩

/-! ## The six refuted Δ_λ closure ansätze — landscape (anti-re-walk index)

Per AGENTS.md §"Δ_λ gate", six closure ansätze are refuted, and the "no seventh
fit-based ansatz" rule depends on knowing *why* each is dead. They fail by
**structurally different** mechanisms — only the co-Casimir ansatz fails as a clean
numeric miss (the `≠` lemmas above), so the other five are catalogued here with their
mechanism + the formalisation/audit that carries each refutation, rather than forced
into a miss-shaped lemma they do not fit (which would misrepresent them).

| # | ansatz | refutation mechanism | where |
|---|--------|----------------------|-------|
| B | Frobenius co-Casimir `1/dim_q(λ)` | **wrong sign**, hence a miss beyond tolerance (pred > 0, target < 0; numbers in the measured-comparison remark) | **this file** (`coCasimir_*`, symbolic) |
| C | Demazure-fibre `y_λ·D_w/D_{w₀}` | **tautological** — `Δ_λ ~ 10⁻⁵`, reproduces `M_LO`, vortex-blind | `2026-05-18-delta-lambda-gating-context.md` row C |
| D-Plancherel | LP shadow price `min Σ\|Δ_λ\|·w_λ` | **under-determined** (not a miss) — reproduces Occam exactly, `L∞ = 1.9e-15`; shifts the freedom to the cost choice | gating-context row D-Plancherel |
| D-Frobenius | LP alt cost | under-determined — picks a different singleton (`λ=[6]`, `Δ=−47.16`); same defect | gating-context row D-Frobenius |
| E | crystal-graph (Kashiwara, `q→1`) | **KL-positivity prune** — target `Δ_λ = sgn(w₀)·dim` is mixed-sign, KL multiplicities are `≥ 0`, so no `Σ_w n^w_λ·X_w` can supply the chirality sign | Lean sorry-free `QOU.BraidsAndKnots.deltaSign_mixed`; `2026-06-16-option-e-probe4-kl-positivity-prune.md` |
| F | Wenzl-bridge augmented Markov | **ill-posed** — over-determined axiom set (closure-pickle) | gating-context row F |

The co-Casimir `≠` lemmas above are the machine-checked face of row B; rows C/D/F are
refuted by mechanism (documented, not miss-shaped); row E is independently Lean-proved.
Together these close the "no 7th ansatz" gate: a candidate must defeat **all six**
distinct mechanisms, not merely beat one number. -/

end QOU.BraidKnot.DeltaLambdaRefutation
