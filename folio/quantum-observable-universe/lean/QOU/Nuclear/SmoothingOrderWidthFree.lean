import QOU.Nuclear.SmoothingIndependence
import Mathlib.Algebra.Group.ForwardDiff

/-!
# Every order and every width of the smoothing fits the premises of the shell term

The shell term subtracts an average from a level sum. The average has an order `d`: it returns
polynomials of degree below `d` unchanged. It has a width `w`. `SmoothingIndependence` shows that the
premises hold for an arbitrary shell energy. Here the shell energy has the form `L - avg d w L`, with
`L` an arbitrary function in the place of the level sum, and order and width are varied.

`avg d w f` is the weighted sum of the values `f (x + j * w)`, `j = 1, ..., d`, with the integer
weights `(-1) ^ (j + 1) * choose d j` (`avg_eq_sum`). It is defined over every commutative ring.

* `avg_of_natDegree_lt`: for every width it returns polynomials of degree below `d` unchanged.
* `avg_pow`: on `x ^ d` it subtracts the constant `(-1) ^ d * d! * w ^ d`.
* `shellTerm_avg`: the premises of `ShellTerm` hold for every order, width and level sum.
* `binding_ne_of_width_ne`, `binding_ne_of_order_lt`: two widths, or two orders, give different
  bindings of every nucleus for some level sum.
* `order_width_free`: the four facts together.

The average here is a finite one in the nucleon number, chosen so that no division is needed. The
production average smooths in energy, with a Gaussian times a polynomial of degree four. The premises
do not fix its order or width either: they put no condition on the shell energy
(`SmoothingIndependence.shellTerm_of_shellEnergy`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.SmoothingOrderWidthFree

open Polynomial Finset fwdDiff Nat

section Average

variable {R : Type*} [CommRing R]

/-- The average of order `d` and width `w`. -/
def avg (d : ℕ) (w : R) (f : R → R) (x : R) : R := f x - (-1) ^ d * (fwdDiff w)^[d] f x

/-- The average is a weighted sum of values at `x + w, ..., x + d * w`, for `d > 0`. -/
theorem avg_eq_sum {d : ℕ} (hd : 0 < d) (w : R) (f : R → R) (x : R) :
    avg d w f x = ∑ j ∈ range d, (-1) ^ j * (d.choose (j + 1) : R) * f (x + (j + 1 : ℕ) * w) := by
  have sgn : ∀ k ≤ d, (-1 : R) ^ d * (-1) ^ (d - k) = (-1) ^ k := by
    intro k hk
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
    rw [Nat.add_sub_cancel_left, pow_add, mul_assoc, ← mul_pow]; simp
  rw [avg, fwdDiff_iter_eq_sum_shift, mul_sum, sum_range_succ']
  have h0 : (-1 : R) ^ d * (((-1 : ℤ) ^ (d - 0) * (d.choose 0 : ℤ)) • f (x + 0 • w)) = f x := by
    have := sgn 0 (Nat.zero_le d)
    simp only [zsmul_eq_mul, zero_smul, add_zero, Nat.choose_zero_right]
    push_cast
    linear_combination f x * this
  rw [h0, sub_add_cancel_right, ← sum_neg_distrib]
  refine sum_congr rfl fun j hj => ?_
  have := sgn (j + 1) (by have := mem_range.1 hj; omega)
  simp only [zsmul_eq_mul, nsmul_eq_mul]
  push_cast
  rw [pow_succ] at this
  linear_combination (-(d.choose (j + 1) : R) * f (x + (j + 1) * w)) * this

/-- A difference with step `w` is a difference with step `1` of the rescaled function. -/
theorem iter_scale (d : ℕ) (w : R) (f : R → R) (x : R) :
    (fwdDiff w)^[d] f x = (fwdDiff (1 : R))^[d] (fun t => f (x + w * t)) 0 := by
  simp only [fwdDiff_iter_eq_sum_shift, zero_add, nsmul_eq_mul, mul_one, mul_comm w]

/-- **Order `d` for every width.** Polynomials of degree below `d` are returned unchanged. -/
theorem avg_of_natDegree_lt {d : ℕ} (w : R) {p : R[X]} (hp : p.natDegree < d) (x : R) :
    avg d w p.eval x = p.eval x := by
  have e : (fun t => p.eval (x + w * t)) = (p.comp (C x + C w * X)).eval := by
    funext t; simp [eval_comp]
  have hdeg : (p.comp (C x + C w * X)).natDegree < d := by
    refine lt_of_le_of_lt (natDegree_comp_le.trans ?_) hp
    have : (C x + C w * X : R[X]).natDegree ≤ 1 := by
      rw [add_comm]; exact natDegree_linear_le
    exact (Nat.mul_le_mul_left _ this).trans_eq (mul_one _)
  rw [avg, iter_scale, e, fwdDiff_iter_eq_zero_of_degree_lt hdeg]
  simp

/-- On `x ^ d` the average of order `d` subtracts the constant `(-1) ^ d * d! * w ^ d`. -/
theorem avg_pow (d : ℕ) (w x : R) :
    avg d w (fun t => t ^ d) x = x ^ d - (-1) ^ d * (d ! * w ^ d) := by
  have key : (fwdDiff w)^[d] (fun t : R => t ^ d) x = d ! * w ^ d := by
    have e : (fun t : R => (x + w * t) ^ d) =
        (w ^ d • fun t : R => t ^ d) +
          fun t : R => ∑ k ∈ range d, (w ^ k * x ^ (d - k) * (d.choose k : R)) * t ^ k := by
      funext t
      rw [add_comm x, add_pow, sum_range_succ, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      simp only [mul_pow, Nat.sub_self, pow_zero, mul_one, Nat.choose_self, Nat.cast_one]
      rw [add_comm]
      congr 1
      exact sum_congr rfl fun k _ => by ring
    rw [iter_scale, e, fwdDiff_iter_add, fwdDiff_iter_const_smul, fwdDiff_iter_eq_factorial,
      fwdDiff_iter_sum_mul_pow_eq_zero]
    simp [mul_comm]
  rw [avg, key]

end Average

section Independence

open QOU.Nuclear.FoldedYukawaShellTerm QOU.Nuclear.CrossingStrandBondRange
open QOU.MassTheory.FramingSpinOrbitDiracScale QOU.Nuclear.SmoothingIndependence

variable {F : Type*} [CommRing F]

/-- The level sum `L` minus its average of order `d` and width `w`, at `n` nucleons. -/
def shell (d : ℕ) (w : F) (L : F → F) : F → ℕ → ℕ → F := fun _ _ n => L n - avg d w L n

/-- The binding with that shell energy. -/
def bindingOf (d : ℕ) (w : F) (L : F → F) (place : ℕ → ℕ → F) (Z N : ℕ) : F :=
  place Z N + deltaB (shell d w L) 0 Z N

theorem shell_pow (d : ℕ) (w V : F) (A n : ℕ) :
    shell d w (fun t => t ^ d) V A n = (-1) ^ d * (d ! * w ^ d) := by
  rw [shell, avg_pow]; ring

theorem shell_pow_of_lt {d d' : ℕ} (h : d < d') (w V : F) (A n : ℕ) :
    shell d' w (fun t => t ^ d) V A n = 0 := by
  have e : (fun t : F => t ^ d) = (X ^ d : F[X]).eval := by funext t; simp
  rw [shell, e, avg_of_natDegree_lt w ((natDegree_X_pow_le d).trans_lt h)]; simp

variable [LinearOrder F] [IsStrictOrderedRing F]

/-- **Every order, width and level sum fits the premises.** -/
theorem shellTerm_avg {lam q : F}
    [CrossingStrandBondRangeHypothesis F lam] [RadialSpinOrbitReductionHypothesis F q]
    {range spinOrbit : F} {E : F → ℕ → ℕ → F} {depth : ℕ → ℕ → F} {place binding : ℕ → ℕ → F}
    (h : ShellTerm F lam q range spinOrbit E depth place binding)
    (d : ℕ) (w : F) (L : F → F) :
    ShellTerm F lam q range spinOrbit (shell d w L) depth place (bindingOf d w L place) :=
  shellTerm_of_shellEnergy h (shell d w L)

/-- Two widths give different bindings of every nucleus, for the level sum `n ^ d`. -/
theorem binding_ne_of_width_ne {d : ℕ} (hd : 0 < d) {w w' : F} (hw : 0 ≤ w) (hw' : 0 ≤ w')
    (hne : w ≠ w') (place : ℕ → ℕ → F) (Z N : ℕ) :
    bindingOf d w (fun t => t ^ d) place Z N ≠ bindingOf d w' (fun t => t ^ d) place Z N := by
  intro h
  simp only [bindingOf, deltaB, shell_pow] at h
  have hc : (2 * (-1) ^ d * (d ! : F)) ≠ 0 :=
    mul_ne_zero (mul_ne_zero two_ne_zero (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)))
      (Nat.cast_ne_zero.2 d.factorial_ne_zero)
  have h' : w ^ d = w' ^ d := mul_left_cancel₀ hc (by linear_combination -h)
  exact hne ((pow_left_inj₀ hw hw' hd.ne').1 h')

/-- Two orders give different bindings of every nucleus, for the level sum `n ^ d`, `d` the lower
order, whatever the two widths are. -/
theorem binding_ne_of_order_lt {d d' : ℕ} (h : d < d') {w : F} (hw : 0 < w) (w' : F)
    (place : ℕ → ℕ → F) (Z N : ℕ) :
    bindingOf d w (fun t => t ^ d) place Z N ≠ bindingOf d' w' (fun t => t ^ d) place Z N := by
  intro he
  simp only [bindingOf, deltaB, shell_pow, shell_pow_of_lt h] at he
  have hc : (2 * (-1) ^ d * (d ! : F)) * w ^ d ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero
      (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero))) (Nat.cast_ne_zero.2 d.factorial_ne_zero))
      (pow_pos hw d).ne'
  exact hc (by linear_combination -he)

/-- **Order and width are free.** From one model of the premises every order, width and level sum gives
another. Each of these averages has its order for every width. Two widths of one order, and two orders,
give different bindings of every nucleus for some level sum. -/
theorem order_width_free {lam q : F}
    [CrossingStrandBondRangeHypothesis F lam] [RadialSpinOrbitReductionHypothesis F q]
    {range spinOrbit : F} {E : F → ℕ → ℕ → F} {depth : ℕ → ℕ → F} {place binding : ℕ → ℕ → F}
    (h : ShellTerm F lam q range spinOrbit E depth place binding) :
    (∀ (d : ℕ) (w : F) (L : F → F),
      ShellTerm F lam q range spinOrbit (shell d w L) depth place (bindingOf d w L place)) ∧
    (∀ (d : ℕ) (w : F) (p : F[X]), p.natDegree < d → ∀ x, avg d w p.eval x = p.eval x) ∧
    (∀ (d : ℕ) (w w' : F), 0 < d → 0 ≤ w → 0 ≤ w' → w ≠ w' → ∃ L : F → F, ∀ Z N,
      bindingOf d w L place Z N ≠ bindingOf d w' L place Z N) ∧
    (∀ (d d' : ℕ) (w w' : F), d < d' → 0 < w → ∃ L : F → F, ∀ Z N,
      bindingOf d w L place Z N ≠ bindingOf d' w' L place Z N) :=
  ⟨shellTerm_avg h, fun _ w _ hp x => avg_of_natDegree_lt w hp x,
    fun _ _ _ hd hw hw' hne => ⟨_, binding_ne_of_width_ne hd hw hw' hne place⟩,
    fun _ _ _ w' hlt hw => ⟨_, binding_ne_of_order_lt hlt hw w' place⟩⟩

end Independence

end QOU.Nuclear.SmoothingOrderWidthFree
