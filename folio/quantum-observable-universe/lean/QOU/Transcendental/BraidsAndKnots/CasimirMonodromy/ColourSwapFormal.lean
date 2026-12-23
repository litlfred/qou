import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorFormal
import BraidKnotOctonion.ColourSwapLusztigModule

/-!
# The colour swap for a formal parameter

* **`colour_swap_formal`**: put `q = e^{4πih} ∈ ℂ⟦h⟧`. One isomorphism `((ℂ³)^{⊗3})⟦h⟧ ≃ T3 ℂ⟦h⟧` carries the formal monodromy of three strands, for the KZ equation with the
  coupling `2h`, to Jimbo's braidings `Ř₁₂`, `Ř₂₃`, and the formal monodromy of the Casimir connection of `𝔰𝔩₃` with the coupling `h`, at the wall where the first two colours
  collide, to the explicit quantum Weyl element `Tw q`.

*Proof.* `tensor_formal` for three strands and three colours, and the formulas for the braidings (`cur_braid_zero`, `cur_braid_one`) and for Lusztig's operator
(`cur_lusztigT`). These need `q + q⁻¹` and `q² + 1 + q⁻²` to be units, and their constant terms are `2` and `3`. ∎

Archimedean step: T3 `colour_swap_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open QOU.Braiding QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.ColourSwapModule
open GenericSolution PowerSeries SaturatedReduction

theorem equiv_of_unit {ι A J : Type*} [CommRing A] {a b : J → Module.End A (ι → A)} (U : (Module.End A (ι → A))ˣ) (h : ∀ j, (U : Module.End A (ι → A)) * a j = b j * U) :
    ∃ U' : (ι → A) ≃ₗ[A] (ι → A), ∀ j v, U' (a j v) = b j (U' v) :=
  ⟨LinearMap.GeneralLinearGroup.toLinearEquiv U, fun j => LinearMap.congr_fun (h j)⟩

/-- The step from the braidings and Lusztig's operators to the explicit formulas, over any commutative ring. -/
theorem swap_of_joint {A : Type*} [CommRing A] (q : Aˣ) (h2 : IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A))) (h3 : IsUnit ((q : A) ^ 2 + 1 + ((q⁻¹ : Aˣ) : A) ^ 2)) {N : ℕ}
    {a : Fin 2 ⊕ Fin 2 → Module.End A (Tensor A 3 3)} (U : Tensor A 3 3 ≃ₗ[A] Tensor A 3 3) (h : ∀ j v, U (a j v) = braidWeyl q 2 2 (N + 4) j (U v)) :
    ∃ U' : Tensor A 3 3 ≃ₗ[A] T3 A, (∀ v, U' (a (Sum.inl 0) v) = R12 (q : A) (U' v)) ∧ (∀ v, U' (a (Sum.inl 1) v) = R23 (q : A) (U' v)) ∧
      ∀ v, U' (a (Sum.inr 0) v) = Tw (q : A) (U' v) := by
  refine ⟨U.trans cur, fun v => ?_, fun v => ?_, fun v => ?_⟩
  · exact (congrArg cur (h (Sum.inl 0) v)).trans (cur_braid_zero q (U v))
  · exact (congrArg cur (h (Sum.inl 1) v)).trans (cur_braid_one q (U v))
  · refine (congrArg cur (h (Sum.inr 0) v)).trans ?_
    change cur ((tensRev 2 q 3).lusztigT (N + 4) 0 (U v)) = _
    rw [lusztigT_stable _ (tensRev_E_pow _) (Nat.le_add_left 4 N)]
    exact cur_lusztigT q h2 h3 (U v)

theorem qO_units : IsUnit ((qO : ℂ⟦X⟧) + ((qO⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧)) ∧ IsUnit ((qO : ℂ⟦X⟧) ^ 2 + 1 + ((qO⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) ^ 2) := by
  have hc : constantCoeff (R := ℂ) (qO : ℂ⟦X⟧) = 1 := congrArg Units.val qO_const
  have hc' : constantCoeff (R := ℂ) ((qO⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) = 1 := by
    have h := congrArg (constantCoeff (R := ℂ)) qO.mul_inv
    rwa [map_mul, hc, one_mul, map_one] at h
  have h2 : IsUnit ((qO : ℂ⟦X⟧) + ((qO⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧)) := isUnit_iff_constantCoeff.2 (by
    rw [map_add, hc, hc']; exact isUnit_iff_ne_zero.2 (by norm_num))
  have h3 : IsUnit ((qO : ℂ⟦X⟧) ^ 2 + 1 + ((qO⁻¹ : ℂ⟦X⟧ˣ) : ℂ⟦X⟧) ^ 2) := isUnit_iff_constantCoeff.2 (by
    rw [map_add, map_add, map_pow, map_pow, hc, hc', map_one]; exact isUnit_iff_ne_zero.2 (by norm_num))
  exact ⟨h2, h3⟩

theorem joint_three (N : ℕ) (hN : ∀ {A : Type} [CommRing A] (q : Aˣ) (j : Fin 2), (tensRev 2 q 3).E j ^ N = 0) :
    ∃ U : Tensor ℂ⟦X⟧ 3 3 ≃ₗ[ℂ⟦X⟧] Tensor ℂ⟦X⟧ 3 3, ∀ j v, U (expand (jointCoeff 2 2 j) v) = braidWeyl qO 2 2 (N + 4) j (U v) := by
  obtain ⟨U, hU⟩ := tensor_formal (k := 2) (n := 2) (N := N + 4) fun q j => by rw [pow_add, hN, zero_mul]
  exact equiv_of_unit U hU

theorem joint_strand (j : Fin 2) : jointCoeff 2 2 (Sum.inl j) = scaledCoeff (strandResidues ℂ 3 2) 2 j := rfl

theorem joint_casimir (j : Fin 2) : jointCoeff 2 2 (Sum.inr j) = casimirCoeff (vecX_relations (A := ℂ) (r := 2) (n := 3)) j :=
  scaledCoeff_casimir _ j

theorem colour_swap_formal :
    ∃ U : Tensor ℂ⟦X⟧ 3 3 ≃ₗ[ℂ⟦X⟧] T3 ℂ⟦X⟧,
      (∀ v, U (expand (scaledCoeff (strandResidues ℂ 3 2) 2 0) v) = R12 (qO : ℂ⟦X⟧) (U v)) ∧
      (∀ v, U (expand (scaledCoeff (strandResidues ℂ 3 2) 2 1) v) = R23 (qO : ℂ⟦X⟧) (U v)) ∧
      ∀ v, U (expand (casimirCoeff (vecX_relations (A := ℂ) (r := 2) (n := 3)) 0) v) = Tw (qO : ℂ⟦X⟧) (U v) := by
  obtain ⟨N, hN⟩ := exists_pow_tensRev 2 3
  obtain ⟨U, h⟩ := joint_three N hN
  have h' := swap_of_joint qO qO_units.1 qO_units.2 U h
  rw [joint_strand, joint_strand, joint_casimir] at h'
  exact h'

end KZHolonomy
