import BraidKnotOctonion.ColourSwapLusztigModule
import BraidKnotOctonion.TensorBaseChange
import BraidKnotOctonion.RowsComparison
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic

/-!
# From the braidings and Lusztig's operators to the explicit formulas

* **`swap_of_joint`**: let an automorphism of `(A³)^{⊗3}` carry four operators to the two opposite braidings and Lusztig's two operators. Then some isomorphism carries the
  first two to Jimbo's `Ř₁₂`, `Ř₂₃` and the third to the explicit quantum Weyl element `Tw q`.
* `series_units`: for a power series `q` with constant term `1`, the numbers `q + q⁻¹`, `q² + 1 + q⁻²` and `q² + 1` are units if `2` and `3` are.
* `exists_pow_tensRev`: the raising operators on `(A^{k+1})^{⊗n}` are nilpotent with one exponent for all rings `A`.

*Proof.* The coordinates `cur` (`cur_braid_zero`, `cur_braid_one`, `cur_lusztigT`); constant terms; and the weights of tensor space do not depend on the ring. ∎

Base ring: any commutative ring, with the stated units.
-/

set_option autoImplicit false

namespace QOU.Braiding.ColourSwapModule

open QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.QuantumGLRing
open QOU.Braiding QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap PowerSeries

/-- The step from the braidings and Lusztig's operators to the explicit formulas. -/
theorem swap_of_joint {A : Type*} [CommRing A] (q : Aˣ) (h2 : IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A))) (h3 : IsUnit ((q : A) ^ 2 + 1 + ((q⁻¹ : Aˣ) : A) ^ 2)) {N : ℕ}
    {a : Fin 2 ⊕ Fin 2 → Module.End A (Tensor A 3 3)} (U₀ : (Module.End A (Tensor A 3 3))ˣ) (h₀ : ∀ j, (U₀ : Module.End A (Tensor A 3 3)) * a j = braidWeyl q 2 2 (N + 4) j * U₀) :
    ∃ U' : Tensor A 3 3 ≃ₗ[A] T3 A, (∀ v, U' (a (Sum.inl 0) v) = R12 (q : A) (U' v)) ∧ (∀ v, U' (a (Sum.inl 1) v) = R23 (q : A) (U' v)) ∧
      ∀ v, U' (a (Sum.inr 0) v) = Tw (q : A) (U' v) := by
  let U := LinearMap.GeneralLinearGroup.toLinearEquiv U₀
  have h : ∀ j v, U (a j v) = braidWeyl q 2 2 (N + 4) j (U v) := fun j => LinearMap.congr_fun (h₀ j)
  refine ⟨U.trans cur, fun v => ?_, fun v => ?_, fun v => ?_⟩
  · exact (congrArg cur (h (Sum.inl 0) v)).trans (cur_braid_zero q (U v))
  · exact (congrArg cur (h (Sum.inl 1) v)).trans (cur_braid_one q (U v))
  · refine (congrArg cur (h (Sum.inr 0) v)).trans ?_
    change cur ((tensRev 2 q 3).lusztigT (N + 4) 0 (U v)) = _
    rw [lusztigT_stable _ (tensRev_E_pow _) (Nat.le_add_left 4 N)]
    exact cur_lusztigT q h2 h3 (U v)

theorem series_units {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (q : R⟦X⟧ˣ) (hq : constantCoeff (R := R) (q : R⟦X⟧) = 1) :
    IsUnit ((q : R⟦X⟧) + ((q⁻¹ : R⟦X⟧ˣ) : R⟦X⟧)) ∧ IsUnit ((q : R⟦X⟧) ^ 2 + 1 + ((q⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) ^ 2) ∧ IsUnit ((q : R⟦X⟧) ^ 2 + 1) := by
  have hc' : constantCoeff (R := R) ((q⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) = 1 := by
    have h := congrArg (constantCoeff (R := R)) q.mul_inv
    rwa [map_mul, hq, one_mul, map_one] at h
  refine ⟨isUnit_iff_constantCoeff.2 ?_, isUnit_iff_constantCoeff.2 ?_, isUnit_iff_constantCoeff.2 ?_⟩
  · rw [map_add, hq, hc', one_add_one_eq_two]; exact h2
  · rw [map_add, map_add, map_pow, map_pow, hq, hc', map_one, one_pow, one_add_one_eq_two, two_add_one_eq_three]; exact h3
  · rw [map_add, map_pow, hq, map_one, one_pow, one_add_one_eq_two]; exact h2

theorem exists_pow_tensRev (k n : ℕ) : ∃ N, ∀ {A : Type} [CommRing A] (q : Aˣ) (j : Fin k), (tensRev k q n).E j ^ N = 0 := by
  obtain ⟨ht, hht⟩ := (finType_cartanA k).exists_ht
  obtain ⟨N, hN⟩ := exists_pow_E_weights (a := cartanA k) hht (tensRev k (1 : ℤˣ) n).S
  exact ⟨N, fun q j => hN (tensRev k q n) (congrArg (Finset.image _) (tens_S q (1 : ℤˣ) n)) j⟩

end QOU.Braiding.ColourSwapModule
