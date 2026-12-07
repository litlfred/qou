/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic

/-!
# One state for binding and for the decay steps

Bean qou-s1gi (gap 5); preregistration
`computations/probes/one_state_b_and_q/PREREGISTRATION.md`. Elementary statements that fix
what "one nucleus read in one state" means for the β⁻ and α Q values. No measured value and no
real number enters: the statements are over an additive group or a linearly ordered field.

A binding table is `B : ℤ → ℤ → M` indexed by `(Z, N)`. With constants `c` (the free-neutron
β⁻ value) and `h` (the ⁴He binding),

* `qBeta c B z n = c + (B (z+1) (n-1) - B z n)` (β⁻ of `(z, n)`),
* `qAlpha h B z n = h + (B (z-2) (n-2) - B z n)` (α of `(z, n)`).

## Proved

* `decay_square` (S1): for ONE table the β⁻/α square commutes,
  `qBeta (z,n) + qAlpha (z+1,n-1) = qAlpha (z,n) + qBeta (z-2,n-2)`.
* `two_table_square_defect` (S2): if β⁻ is read from `B₁` and α from `B₂`, the square fails by
  exactly `D(z+1,n-1) - D(z,n) - (D(z-1,n-3) - D(z-2,n-2))`, `D = B₁ - B₂`: the β step of the
  difference minus the same step one α below.
* `two_table_square_iff` (S3): the two-table square commutes everywhere iff the β step of
  `B₁ - B₂` is invariant under the α shift.
* `hybrid_unique` (S4): on an isobar, the hybrid `G z0 + (V z - V z0)` is the unique count with
  the value of `G` at `z0` and the β step of `V` at every proton number.
* `expectation_le_max`, `not_expectation_of_gt_max` (S5): an expectation in any state (a
  probability vector on placements) lies at or below the best placement, so a number above the
  maximum of the count is the expectation in no state; `two_point_mixture` (S6): every number
  between two placement values is the expectation in a two-point state.
-/

namespace QOU.Nuclear.OneStateBAndQ

variable {M : Type*} [AddCommGroup M]

/-- β⁻ Q value read from one table. -/
def qBeta (c : M) (B : ℤ → ℤ → M) (z n : ℤ) : M := c + (B (z + 1) (n - 1) - B z n)

/-- α Q value read from one table. -/
def qAlpha (h : M) (B : ℤ → ℤ → M) (z n : ℤ) : M := h + (B (z - 2) (n - 2) - B z n)

/-- **S1.** One table: the β⁻/α decay square commutes. -/
theorem decay_square (c h : M) (B : ℤ → ℤ → M) (z n : ℤ) :
    qBeta c B z n + qAlpha h B (z + 1) (n - 1) = qAlpha h B z n + qBeta c B (z - 2) (n - 2) := by
  unfold qBeta qAlpha
  have e1 : z + 1 - 2 = z - 2 + 1 := by ring
  have e2 : n - 1 - 2 = n - 2 - 1 := by ring
  rw [e1, e2]
  abel

/-- **S2.** Two tables (β⁻ from `B₁`, α from `B₂`): the exact square defect. -/
theorem two_table_square_defect (c h : M) (B₁ B₂ : ℤ → ℤ → M) (z n : ℤ) :
    (qBeta c B₁ z n + qAlpha h B₂ (z + 1) (n - 1)) - (qAlpha h B₂ z n + qBeta c B₁ (z - 2) (n - 2))
      = ((B₁ - B₂) (z + 1) (n - 1) - (B₁ - B₂) z n)
        - ((B₁ - B₂) (z - 2 + 1) (n - 2 - 1) - (B₁ - B₂) (z - 2) (n - 2)) := by
  unfold qBeta qAlpha
  have e1 : z + 1 - 2 = z - 2 + 1 := by ring
  have e2 : n - 1 - 2 = n - 2 - 1 := by ring
  rw [e1, e2]
  simp only [Pi.sub_apply]
  abel

/-- **S3.** The two-table square commutes everywhere iff the β step of `B₁ − B₂` is invariant
under the α shift `(z, n) ↦ (z − 2, n − 2)`. -/
theorem two_table_square_iff (c h : M) (B₁ B₂ : ℤ → ℤ → M) :
    (∀ z n, qBeta c B₁ z n + qAlpha h B₂ (z + 1) (n - 1) = qAlpha h B₂ z n + qBeta c B₁ (z - 2) (n - 2))
      ↔ ∀ z n, (B₁ - B₂) (z + 1) (n - 1) - (B₁ - B₂) z n
                = (B₁ - B₂) (z - 2 + 1) (n - 2 - 1) - (B₁ - B₂) (z - 2) (n - 2) := by
  constructor
  · intro H z n
    have := two_table_square_defect c h B₁ B₂ z n
    rw [H z n, sub_self] at this
    exact sub_eq_zero.mp this.symm
  · intro H z n
    have := two_table_square_defect c h B₁ B₂ z n
    rw [H z n, sub_self] at this
    exact sub_eq_zero.mp this

/-- **S4.** Uniqueness of the hybrid on an isobar: a count with the value of `G` at `z0` and the
β step of `V` everywhere is `G z0 + (V z − V z0)`. -/
theorem hybrid_unique (G V f : ℤ → M) (z0 : ℤ) (hc : f z0 = G z0)
    (hs : ∀ z, f (z + 1) - f z = V (z + 1) - V z) : ∀ z, f z = G z0 + (V z - V z0) := by
  have key : ∀ z, f (z + 1) - V (z + 1) = f z - V z := by
    intro z
    have := hs z
    rw [sub_eq_sub_iff_sub_eq_sub] at this
    exact this
  have hconst : ∀ z, f z - V z = f 0 - V 0 := by
    intro z
    induction z using Int.induction_on with
    | zero => rfl
    | succ k ih => rw [key k, ih]
    | pred k ih =>
      have := key (-(k : ℤ) - 1)
      rw [show -(k : ℤ) - 1 + 1 = -(k : ℤ) by ring] at this
      rw [← this, ih]
  intro z
  have h1 := hconst z
  have h2 := hconst z0
  rw [hc] at h2
  have : f z - V z = G z0 - V z0 := h1.trans h2.symm
  rw [sub_eq_iff_eq_add] at this
  rw [this]
  abel

/-- **S5a.** An expectation in a state (nonnegative weights summing to one) is at most any bound
on the count. -/
theorem expectation_le_max {ι K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (s : Finset ι) (w x : ι → K) (Mx : K)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1) (hx : ∀ i ∈ s, x i ≤ Mx) :
    ∑ i ∈ s, w i * x i ≤ Mx := by
  calc ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * Mx :=
        Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hx i hi) (hw i hi)
    _ = Mx := by rw [← Finset.sum_mul, hsum, one_mul]

/-- **S5b.** A number above the maximum of the count is the expectation in no state. -/
theorem not_expectation_of_gt_max {ι K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (s : Finset ι) (x : ι → K) (Mx v : K) (hx : ∀ i ∈ s, x i ≤ Mx) (hv : Mx < v) :
    ¬ ∃ w : ι → K, (∀ i ∈ s, 0 ≤ w i) ∧ ∑ i ∈ s, w i = 1 ∧ ∑ i ∈ s, w i * x i = v := by
  rintro ⟨w, hw, hsum, hval⟩
  have := expectation_le_max s w x Mx hw hsum hx
  linarith

/-- **S6.** Every number between two placement values `a ≤ v ≤ b` is a two-point mixture. -/
theorem two_point_mixture {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (a b v : K) (ha : a ≤ v) (hb : v ≤ b) :
    ∃ t : K, 0 ≤ t ∧ t ≤ 1 ∧ t * b + (1 - t) * a = v := by
  rcases eq_or_lt_of_le (ha.trans hb) with hab | hab
  · refine ⟨0, le_refl _, zero_le_one, ?_⟩
    have : v = a := le_antisymm (hab ▸ hb) ha
    rw [this]; ring
  · refine ⟨(v - a) / (b - a), div_nonneg (by linarith) (by linarith), ?_, ?_⟩
    · rw [div_le_one (by linarith)]; linarith
    · have hd : b - a ≠ 0 := by linarith
      calc (v - a) / (b - a) * b + (1 - (v - a) / (b - a)) * a
          = a + (v - a) / (b - a) * (b - a) := by ring
        _ = a + (v - a) := by rw [div_mul_cancel₀ _ hd]
        _ = v := by ring

end QOU.Nuclear.OneStateBAndQ
