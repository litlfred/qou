import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorFormal
import BraidKnotOctonion.ColourSwapJoint

/-!
# The colour swap for a formal parameter

* **`colour_swap_formal`**: put `q = e^{4πih} ∈ ℂ⟦h⟧`. One isomorphism `((ℂ³)^{⊗3})⟦h⟧ ≃ T3 ℂ⟦h⟧` carries the formal monodromy of three strands, for the KZ equation with the
  coupling `2h`, to Jimbo's braidings `Ř₁₂`, `Ř₂₃`, and the formal monodromy of the Casimir connection of `𝔰𝔩₃` with the coupling `h`, at the wall where the first two colours
  collide, to the explicit quantum Weyl element `Tw q`.

*Proof.* `tensor_formal` for three strands and three colours, and the formulas for the braidings (`cur_braid_zero`, `cur_braid_one`) and for Lusztig's operator
(`cur_lusztigT`), joined in `swap_of_joint`. These need `q + q⁻¹` and `q² + 1 + q⁻²` to be units, and their
constant terms are `2` and `3`. ∎

Archimedean step: T3 `colour_swap_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open QOU.Braiding QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.ColourSwapModule
open GenericSolution PowerSeries SaturatedReduction

theorem colour_swap_formal :
    ∃ U : Tensor ℂ⟦X⟧ 3 3 ≃ₗ[ℂ⟦X⟧] T3 ℂ⟦X⟧,
      (∀ v, U (expand (jointCoeff 2 2 (Sum.inl 0)) v) = R12 (qO : ℂ⟦X⟧) (U v)) ∧
      (∀ v, U (expand (jointCoeff 2 2 (Sum.inl 1)) v) = R23 (qO : ℂ⟦X⟧) (U v)) ∧
      ∀ v, U (expand (jointCoeff 2 2 (Sum.inr 0)) v) = Tw (qO : ℂ⟦X⟧) (U v) := by
  obtain ⟨N, hN⟩ := exists_pow_tensRev 2 3
  obtain ⟨U, hU⟩ := tensor_formal (k := 2) (n := 2) (N := N + 4) fun q j => by rw [pow_add, hN, zero_mul]
  obtain ⟨h2, h3, -⟩ := series_units (isUnit_iff_ne_zero.2 two_ne_zero) (isUnit_iff_ne_zero.2 three_ne_zero) qO (congrArg Units.val qO_const)
  exact swap_of_joint qO h2 h3 U hU

end KZHolonomy
