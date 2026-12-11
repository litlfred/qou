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

/-! ## Positivity of the co-Casimir sum (added 2026-12-11)

The sign lemmas above need the predicted sum `p = Σ_λ y_λ χ^λ(β) / dim_q λ` to be
positive.  This section proves what can be proved about that step without any
evaluated number, and names the rest.

* Every co-Casimir weight `Δ_λ = 1/dim_q λ` is positive when `dim_q λ` is a positive
  unit (`coCasimirWeight_pos`).
* The one-row block `λ = (n)` contributes a positive term: its quantum dimension
  is `1`, its representation sends every generator to `q`, so its character on a
  braid word is a product of `q`'s and `q⁻¹`'s and is positive for `q > 0`
  (`trivialCharacter_pos`); with a positive Markov weight `y_(n)` the term is
  positive (`trivialBlock_term_pos`).
* The whole sum is positive as soon as one term exceeds the total size of the
  other terms (`coCasimirSum_pos_of_dominant`), and the sign lemma then applies
  (`coCasimirSum_refutes`).  At the deuteron the dominant term is the one-row
  block; that its term is positive is the necessary half of dominance and is
  proved above, for every braid word and every `q > 0`, given `y_(n) > 0`.

**Open step.** The dominance inequality
`Σ_{λ ≠ (n)} |y_λ χ^λ(β_D)| / dim_q λ < y_(n) χ^(n)(β_D)` at the deuteron braid
`β_D ∈ B₆`, and the positivity of `y_(n)`, are not proved here: they need the
`H₆(q)` Markov weights and characters of `β_D`, which are not formalised.  The
dominance is the hypothesis `hdom` below (it implies the one-row term is positive,
so it carries the whole open content); the computed witness
`computations/rho-k-h3a-co-casimir.witness.json` evaluates both sides at `q₀`. -/

section CoCasimirSum

variable {ι : Type*} [DecidableEq ι]

/-- The inverse of a positive unit is positive. -/
theorem units_inv_pos' {d : Rˣ} (hd : 0 < (d : R)) : 0 < ((d⁻¹ : Rˣ) : R) := by
  have h1 : (d : R) * ((d⁻¹ : Rˣ) : R) = 1 := by simp
  rcases lt_trichotomy ((d⁻¹ : Rˣ) : R) 0 with h | h | h
  · have : (d : R) * ((d⁻¹ : Rˣ) : R) < 0 := mul_neg_of_pos_of_neg hd h
    rw [h1] at this; exact absurd this (not_lt.mpr zero_le_one)
  · rw [h, mul_zero] at h1; exact absurd h1 zero_ne_one
  · exact h

/-- **Co-Casimir weights are positive**: `Δ_λ = 1/dim_q λ > 0` when `dim_q λ` is a
positive unit. -/
theorem coCasimirWeight_pos {d : Rˣ} (hd : 0 < (d : R)) : 0 < ((d⁻¹ : Rˣ) : R) :=
  units_inv_pos' hd

/-- The co-Casimir binding-density sum `Σ_{λ ∈ s} y_λ · χ^λ · (dim_q λ)⁻¹`. -/
def coCasimirSum (s : Finset ι) (y χ : ι → R) (d : ι → Rˣ) : R :=
  ∑ l ∈ s, y l * χ l * (((d l)⁻¹ : Rˣ) : R)

/-- The character of the one-row representation `σᵢ ↦ q` on a braid word, given as
a list of letter signs (`true` = `σᵢ`, `false` = `σᵢ⁻¹`): a product of `q` and `q⁻¹`. -/
def trivialCharacter (q : Rˣ) (w : List Bool) : R :=
  (w.map (fun b => if b then (q : R) else ((q⁻¹ : Rˣ) : R))).prod

/-- **The one-row character is positive** for `q > 0`, on every braid word. -/
theorem trivialCharacter_pos {q : Rˣ} (hq : 0 < (q : R)) (w : List Bool) :
    0 < trivialCharacter q w := by
  unfold trivialCharacter
  induction w with
  | nil => simp
  | cons b w ih =>
    rw [List.map_cons, List.prod_cons]
    refine mul_pos ?_ ih
    cases b
    · simpa using units_inv_pos' hq
    · simpa using hq

/-- **The one-row block contributes a positive term**: with `dim_q (n) = 1`, a
positive Markov weight `y_(n)` and `q > 0`, the term `y_(n) · χ^(n)(β) · 1` is
positive. -/
theorem trivialBlock_term_pos {q : Rˣ} (hq : 0 < (q : R)) (w : List Bool) {y₀ : R}
    (hy₀ : 0 < y₀) : 0 < y₀ * trivialCharacter q w * (((1 : Rˣ)⁻¹ : Rˣ) : R) := by
  simpa using mul_pos hy₀ (trivialCharacter_pos hq w)

/-- **Positivity from dominance.**  If every `dim_q λ` is a positive unit and the
term of one block `l₀ ∈ s` exceeds the total size of the other terms, the
co-Casimir sum is positive. -/
theorem coCasimirSum_pos_of_dominant (s : Finset ι) (y χ : ι → R) (d : ι → Rˣ)
    {l₀ : ι} (h₀ : l₀ ∈ s) (hd : ∀ l ∈ s, 0 < (d l : R))
    (hdom : ∑ l ∈ s.erase l₀, |y l * χ l| * (((d l)⁻¹ : Rˣ) : R) <
      y l₀ * χ l₀ * (((d l₀)⁻¹ : Rˣ) : R)) :
    0 < coCasimirSum s y χ d := by
  unfold coCasimirSum
  rw [← Finset.add_sum_erase s _ h₀]
  have hbound : -(∑ l ∈ s.erase l₀, |y l * χ l| * (((d l)⁻¹ : Rˣ) : R)) ≤
      ∑ l ∈ s.erase l₀, y l * χ l * (((d l)⁻¹ : Rˣ) : R) := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_le_sum fun l hl => ?_
    have hpos := units_inv_pos' (hd l (Finset.mem_of_mem_erase hl))
    have := neg_abs_le (y l * χ l)
    nlinarith
  linarith

/-- Combined with the sign lemma: if one block dominates the others, then for a
negative target `t` and any positive normalisation `ρ`, `ρ · p ≠ t` and the miss is
at least `|t|`. -/
theorem coCasimirSum_refutes (s : Finset ι) (y χ : ι → R) (d : ι → Rˣ) {l₀ : ι}
    (h₀ : l₀ ∈ s) (hd : ∀ l ∈ s, 0 < (d l : R))
    (hdom : ∑ l ∈ s.erase l₀, |y l * χ l| * (((d l)⁻¹ : Rˣ) : R) <
      y l₀ * χ l₀ * (((d l₀)⁻¹ : Rˣ) : R))
    {t ρ : R} (ht : t < 0) (hρ : 0 < ρ) :
    ρ * coCasimirSum s y χ d ≠ t ∧ -t ≤ |ρ * coCasimirSum s y χ d - t| :=
  (coCasimir_wrong_sign (coCasimirSum_pos_of_dominant s y χ d h₀ hd hdom) ht hρ).2

end CoCasimirSum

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
