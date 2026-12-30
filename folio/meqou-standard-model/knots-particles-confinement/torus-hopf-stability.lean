import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import QOU.Observations.CrossingEnergyBarSplit


/-!
# QOU.Archimedean.torus_hopf_stability

Crossing-count criterion for stability of a torus-knot composite linked by
a Hopf link: for `q > 0`, `E_cross = n₊ q − n₋ q⁻¹ < 0` iff `n₊ q² < n₋`
(`torus_hopf_stability`). For `q > 1` a stable composite has `n₋ > n₊`, and an
all-positive composite is never stable. The earlier binding-volume form
(`-V q⁻² + S < 0`, "Borromean volume ≈ 7.33 dominates the crossing sum")
described a claim the statement no longer makes; it is kept as
`torus_hopf_stability_volume_form`.

LaTeX label: `prop:torus-hopf-stability`

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

namespace QOU.Archimedean

/- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
   See `QOU.Archimedean.GroundRing` for the compiled definition. -/
noncomputable section
abbrev R_q := LaurentPolynomial ℤ
def q_param : R_q := LaurentPolynomial.T 1
def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- **Superseded** (formerly `torus_hopf_stability`): the binding-volume
    form `-V q⁻² + S < 0` from the hypothesis `S < V q⁻²`. This is not the
    statement of `prop:torus-hopf-stability`, which is the crossing-count
    criterion `torus_hopf_stability` below. Kept so that no declaration
    disappears; nothing uses it. -/
-- Ref: [leitner2026] Ch. 5, §torus-hopf-stability
theorem torus_hopf_stability_volume_form
    (q vol_binding crossing_sum : ℝ)
    (h_bound : crossing_sum < vol_binding * q⁻¹ ^ 2) :
    -vol_binding * q⁻¹ ^ 2 + crossing_sum < 0 := by
  nlinarith [h_bound]

end

/-! ### The crossing-count criterion (`prop:torus-hopf-stability`)

Stated over any linearly ordered commutative ring `R`, with `q` a unit
(§7c ring first: no field, nothing archimedean). The crossing energy is
`def:crossing-energy`'s `E = n₊ q − n₋ q⁻¹`, i.e.
`QOU.Observations.CrossingEnergyBarSplit.crossingEnergyR`. -/

section CrossingCount

open QOU.Observations.CrossingEnergyBarSplit

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `q · E_cross = n₊ q² − n₋` for a unit `q`. -/
theorem crossingEnergyR_mul_q (np nm : R) (q : Rˣ) :
    (q : R) * crossingEnergyR np nm q = np * (q : R) ^ 2 - nm := by
  unfold crossingEnergyR
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by simp
  linear_combination (-nm) * h

/-- **Proposition `prop:torus-hopf-stability`.** For `q > 0`, a composite whose
    braid word has `n₊` positive and `n₋` negative crossings has negative
    crossing energy `n₊ q − n₋ q⁻¹ < 0` if and only if `n₊ q² < n₋`. -/
-- Ref: [leitner2026] Ch. 5, §torus-hopf-stability (def:crossing-energy)
theorem torus_hopf_stability (np nm : ℕ) (q : Rˣ) (hq : 0 < (q : R)) :
    crossingEnergyR (np : R) (nm : R) q < 0 ↔ (np : R) * (q : R) ^ 2 < nm := by
  have key := crossingEnergyR_mul_q (np : R) (nm : R) q
  constructor
  · intro h
    have : (q : R) * crossingEnergyR (np : R) (nm : R) q < 0 := mul_neg_of_pos_of_neg hq h
    linarith
  · intro h
    by_contra hge
    push_neg at hge
    have : 0 ≤ (q : R) * crossingEnergyR (np : R) (nm : R) q := mul_nonneg hq.le hge
    linarith

/-- For `q > 1`, a stable composite has more negative than positive crossings. -/
theorem torus_hopf_stable_more_negative (np nm : ℕ) (q : Rˣ) (hq : 1 < (q : R))
    (hstab : crossingEnergyR (np : R) (nm : R) q < 0) : np < nm := by
  have hq0 : (0 : R) < q := lt_trans zero_lt_one hq
  have h := (torus_hopf_stability np nm q hq0).1 hstab
  have hq2 : (1 : R) ≤ (q : R) ^ 2 := by nlinarith
  have hnp : (0 : R) ≤ np := Nat.cast_nonneg np
  have : (np : R) < nm := by nlinarith
  exact_mod_cast this

/-- A composite whose crossings are all positive (`n₋ = 0`) is never stable,
    for any `q > 0`. -/
theorem torus_hopf_all_positive_unstable (np : ℕ) (q : Rˣ) (hq : 0 < (q : R)) :
    ¬ crossingEnergyR (np : R) ((0 : ℕ) : R) q < 0 := by
  intro h
  have h' := (torus_hopf_stability np 0 q hq).1 h
  have : (0 : R) ≤ (np : R) * (q : R) ^ 2 := by positivity
  simp at h'
  linarith

end CrossingCount

/-- **Every item of `prop:torus-hopf-stability`.** For `q > 0` the crossing energy is negative if and
only if `n₊ q² < n₋`. For `q > 1` a stable composite has `n₊ < n₋`. A composite with `n₋ = 0` is
never stable. -/
theorem torus_hopf_every_item {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : 0 < (q : R)) :
    (∀ np nm : ℕ, QOU.Observations.CrossingEnergyBarSplit.crossingEnergyR (np : R) (nm : R) q < 0 ↔
      (np : R) * (q : R) ^ 2 < nm) ∧
    (1 < (q : R) → ∀ np nm : ℕ,
      QOU.Observations.CrossingEnergyBarSplit.crossingEnergyR (np : R) (nm : R) q < 0 → np < nm) ∧
    ∀ np : ℕ, ¬ QOU.Observations.CrossingEnergyBarSplit.crossingEnergyR (np : R) ((0 : ℕ) : R) q < 0 :=
  ⟨fun np nm => torus_hopf_stability np nm q hq,
    fun h1 np nm => torus_hopf_stable_more_negative np nm q h1,
    fun np => torus_hopf_all_positive_unstable np q hq⟩

end QOU.Archimedean
