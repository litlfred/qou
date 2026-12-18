import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Core.QCltEsseenSmoothingAlgebra — discrete distribution and Chebyshev bounds over an ordered ring

Algebraic lemmas extracted from `QOU.Transcendental.Observations.QCltEsseenSmoothing`
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7c, §7e).
Nothing in the finitely supported cumulative distribution function `Fd` or its monotonicity,
range, and second-moment Chebyshev tail bounds uses analysis or a field: they hold over any
strictly ordered commutative ring `R` (carrying `[Div R]` only for the atom-coordinate notation
`l / σ`, whose division laws are never used, and with `1 / c²` stated via an explicit inverse
`e` satisfying `c² · e = 1`).

* `Fd`: the finitely supported distribution function `c ↦ Σ_{λ ∈ Λ} w_λ · 1_{λ/σ ≤ c}`.
* `Fd_mono`, `Fd_nonneg`, `Fd_le_one`: monotonicity and `[0, 1]` range under `w ≥ 0`, `Σ w = 1`.
* `Fd_neg_le`, `one_sub_Fd_le`: lower and upper Chebyshev tail bounds under `Σ w (λ/σ)² = 1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.QCltEsseenSmoothingAlgebra

section AtomicCdf

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem nonneg_of_pos_mul_eq_one {d e : R} (hd : 0 < d) (he : d * e = 1) : 0 ≤ e := by
  by_contra h
  push_neg at h
  have hle : d * e < 0 := mul_neg_of_pos_of_neg hd h
  rw [he] at hle
  exact absurd hle (not_lt.mpr zero_le_one)

variable [Div R] (Λ : Finset R) (w : R → R) (σ : R)

/-- The distribution function of the atoms `λ/σ`. -/
noncomputable def Fd (c : R) : R := ∑ l ∈ Λ, w l * if l / σ ≤ c then 1 else 0

variable {Λ w}

theorem Fd_mono (hw : ∀ l ∈ Λ, 0 ≤ w l) {c c' : R} (hc : c ≤ c') : Fd Λ w σ c ≤ Fd Λ w σ c' :=
  Finset.sum_le_sum fun l hl => mul_le_mul_of_nonneg_left (by
    split_ifs with h h'
    · exact le_rfl
    · exact absurd (h.trans hc) h'
    · exact zero_le_one
    · exact le_rfl) (hw l hl)

theorem Fd_nonneg (hw : ∀ l ∈ Λ, 0 ≤ w l) (c : R) : 0 ≤ Fd Λ w σ c :=
  Finset.sum_nonneg fun l hl => mul_nonneg (hw l hl) (by
    split_ifs
    · exact zero_le_one
    · exact le_rfl)

theorem Fd_le_one (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) (c : R) :
    Fd Λ w σ c ≤ 1 := by
  rw [← h1, Fd]
  refine Finset.sum_le_sum fun l hl => ?_
  split_ifs
  · rw [mul_one]
  · rw [mul_zero]; exact hw l hl

/-- **Chebyshev for the atoms**, lower tail (`c² · e = 1`). -/
theorem Fd_neg_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {c e : R}
    (hc : 0 < c) (he : c ^ 2 * e = 1) : Fd Λ w σ (-c) ≤ e := by
  have hc2 : 0 < c ^ 2 := sq_pos_of_pos hc
  have he0 : 0 ≤ e := nonneg_of_pos_mul_eq_one hc2 he
  have hmul : Fd Λ w σ (-c) * c ^ 2 ≤ 1 := by
    conv_rhs => rw [← h2]
    rw [Fd, Finset.sum_mul]
    refine Finset.sum_le_sum fun l hl => ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (hw l hl)
    split_ifs with h
    · rw [one_mul]
      nlinarith [mul_nonneg (show 0 ≤ -(l / σ) - c by linarith)
        (show 0 ≤ -(l / σ) + c by linarith)]
    · rw [zero_mul]
      exact sq_nonneg _
  calc Fd Λ w σ (-c) = Fd Λ w σ (-c) * (c ^ 2 * e) := by rw [he, mul_one]
    _ = (Fd Λ w σ (-c) * c ^ 2) * e := by ring
    _ ≤ 1 * e := mul_le_mul_of_nonneg_right hmul he0
    _ = e := one_mul e

/-- **Chebyshev for the atoms**, upper tail (`c² · e = 1`). -/
theorem one_sub_Fd_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1)
    (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {c e : R} (hc : 0 < c) (he : c ^ 2 * e = 1) :
    1 - Fd Λ w σ c ≤ e := by
  have hc2 : 0 < c ^ 2 := sq_pos_of_pos hc
  have he0 : 0 ≤ e := nonneg_of_pos_mul_eq_one hc2 he
  have hmul : (1 - Fd Λ w σ c) * c ^ 2 ≤ 1 := by
    have e1 : 1 - Fd Λ w σ c = ∑ l ∈ Λ, w l * (1 - if l / σ ≤ c then 1 else 0) := by
      rw [Fd]; simp_rw [mul_sub, mul_one]; rw [Finset.sum_sub_distrib, h1]
    conv_rhs => rw [← h2]
    rw [e1, Finset.sum_mul]
    refine Finset.sum_le_sum fun l hl => ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (hw l hl)
    split_ifs with h
    · rw [sub_self, zero_mul]
      exact sq_nonneg _
    · push_neg at h
      rw [sub_zero, one_mul]
      nlinarith [mul_nonneg (show 0 ≤ l / σ - c by linarith)
        (show 0 ≤ l / σ + c by linarith)]
  calc 1 - Fd Λ w σ c = (1 - Fd Λ w σ c) * (c ^ 2 * e) := by rw [he, mul_one]
    _ = ((1 - Fd Λ w σ c) * c ^ 2) * e := by ring
    _ ≤ 1 * e := mul_le_mul_of_nonneg_right hmul he0
    _ = e := one_mul e

end AtomicCdf

end QOU.Core.QCltEsseenSmoothingAlgebra
