import QOU.Nuclear.FoldedYukawaShellTerm
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# The order and width of the shell-term smoothing are not supplied by the model

Two statements about the smoothing in `conj:folded-yukawa-shell-term`.

* `eq_eval_zero_of_nonneg`: a linear functional on polynomials that is normalised, nonnegative on
  squares and zero on `X ^ 2` is evaluation at `0`. A state or a trace average is nonnegative on
  squares. So it cannot be a smoothing that leaves quadratic densities unchanged, which is what
  an average of order `4` does.
* `shellTerm_of_shellEnergy`: the premises of `ShellTerm` hold for every shell energy, with the
  binding it gives. `exists_shellTerm_binding_ne`: so two models share the range, the coupling,
  the depth and the placement binding and differ in the binding. The premises therefore do not
  determine the smoothing that defines the shell energy.
-/

namespace QOU.Nuclear.SmoothingIndependence

section Positive

open Polynomial

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]

/-- If a functional is nonnegative on squares and zero on `X ^ 2`, it is zero on multiples of `X`. -/
theorem map_X_mul_eq_zero_of_nonneg (L : K[X] →ₗ[K] K) (hpos : ∀ p, 0 ≤ L (p * p))
    (h2 : L (X * X) = 0) (p : K[X]) : L (X * p) = 0 := by
  by_contra h
  set b := L (X * p) with hb
  have key : ∀ t : K, 0 ≤ L (p * p) + 2 * t * b := by
    intro t
    have e : (p + t • X) * (p + t • X) = p * p + (2 * t) • (X * p) + (t * t) • (X * X) := by
      simp only [smul_eq_C_mul, C_mul, C_ofNat]; ring
    have := hpos (p + t • X)
    rw [e, map_add, map_add, map_smul, map_smul, h2] at this
    simpa [hb] using this
  rcases lt_or_gt_of_ne h with hlt | hgt
  · obtain ⟨n, hn⟩ := Archimedean.arch (L (p * p) + 1) (by linarith : (0 : K) < 2 * (-b))
    have hkn := key (n : K)
    rw [nsmul_eq_mul] at hn
    nlinarith
  · obtain ⟨n, hn⟩ := Archimedean.arch (L (p * p) + 1) (by linarith : (0 : K) < 2 * b)
    have hkn := key (-(n : K))
    rw [nsmul_eq_mul] at hn
    nlinarith

/-- A normalised functional, nonnegative on squares and zero on `X ^ 2`, is evaluation at `0`:
it smooths nothing. -/
theorem eq_eval_zero_of_nonneg (L : K[X] →ₗ[K] K) (h1 : L 1 = 1) (hpos : ∀ p, 0 ≤ L (p * p))
    (h2 : L (X * X) = 0) (p : K[X]) : L p = p.eval 0 := by
  conv_lhs => rw [← X_mul_divX_add p]
  rw [map_add, map_X_mul_eq_zero_of_nonneg L hpos h2, zero_add, ← mul_one (C _),
    ← smul_eq_C_mul, map_smul, h1, smul_eq_mul, mul_one, coeff_zero_eq_eval_zero]

end Positive

section Independence

open QOU.Nuclear.FoldedYukawaShellTerm QOU.Nuclear.CrossingStrandBondRange
open QOU.MassTheory.FramingSpinOrbitDiracScale

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] {lam q : F}
  [CrossingStrandBondRangeHypothesis F lam] [RadialSpinOrbitReductionHypothesis F q]
  {range spinOrbit : F} {E : F → ℕ → ℕ → F} {depth : ℕ → ℕ → F} {place binding : ℕ → ℕ → F}

/-- The premises of the shell term hold for every shell energy `E'`, with the binding `E'` gives. -/
theorem shellTerm_of_shellEnergy (h : ShellTerm F lam q range spinOrbit E depth place binding)
    (E' : F → ℕ → ℕ → F) :
    ShellTerm F lam q range spinOrbit E' depth place
      (fun Z N => place Z N + deltaB E' (depth Z N) Z N) where
  range_eq := h.range_eq
  spinOrbit_eq_class := h.spinOrbit_eq_class
  binding_eq Z N := by unfold deltaB; ring

/-- Two models with the same range, coupling, depth and placement binding have different bindings. -/
theorem exists_shellTerm_binding_ne
    (h : ShellTerm F lam q range spinOrbit E depth place binding) :
    ∃ (E' : F → ℕ → ℕ → F) (binding' : ℕ → ℕ → F),
      ShellTerm F lam q range spinOrbit E' depth place binding' ∧
        ∀ Z N, binding' Z N ≠ binding Z N := by
  refine ⟨fun V A n => E V A n + 1, _, shellTerm_of_shellEnergy h _, fun Z N hne => ?_⟩
  rw [h.binding_eq] at hne
  simp only [deltaB] at hne
  have : (2 : F) = 0 := by linear_combination -hne
  exact two_ne_zero this

end Independence

end QOU.Nuclear.SmoothingIndependence
