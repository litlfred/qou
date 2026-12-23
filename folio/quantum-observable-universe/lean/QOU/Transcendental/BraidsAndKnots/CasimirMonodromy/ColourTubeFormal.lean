import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ColourSwapFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirSeries
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ScaledCasimir
import BraidKnotOctonion.ColourSwapConjugates

/-!
# The branch-point monodromy on three strands and three colours, for a formal parameter

* **`colour_tube_monodromy_formal`**: put `q = e^{4πih} ∈ ℂ⟦h⟧`. One isomorphism `U` over `ℂ⟦h⟧` carries the formal monodromy of three strands, for the KZ equation with the
  coupling `2h`, to Jimbo's braidings `Ř₁₂`, `Ř₂₃`, and the formal monodromy of the Casimir connection of `𝔰𝔩₃` with the coupling `h`, along the standard half-turn, to the explicit
  colour swap `Tw q`. Along every conjugate of the half-turn, `U` carries the monodromy to a conjugate of `Tw q` by an operator that commutes with `Ř₁₂` and `Ř₂₃`. It commutes
  with `Ř₁₂` and `Ř₂₃`, and it fixes the colour singlet `ε_q`.

*Proof.* `colour_swap_formal` treats the half-turn. The two monodromies commute (`strand_commute_casimir`), so `conj_swap` applies. ∎

Archimedean step: T3 `colour_tube_monodromy_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.MatrixFock
open QOU.Braiding QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.ColourSwapConjugates QOU.Braiding.ColourSwapModule
open GenericSolution PowerSeries

theorem colour_tube_monodromy_formal :
    ∃ U : Tensor ℂ⟦X⟧ 3 3 ≃ₗ[ℂ⟦X⟧] T3 ℂ⟦X⟧,
      (∀ v, U (expand (jointCoeff 2 2 (Sum.inl 0)) v) = R12 (qO : ℂ⟦X⟧) (U v)) ∧
      (∀ v, U (expand (jointCoeff 2 2 (Sum.inl 1)) v) = R23 (qO : ℂ⟦X⟧) (U v)) ∧
      (∀ v, U ((casimirSeries (vecX_relations (A := ℂ) (r := 2) (n := 3)) (σ 0)).val v) = Tw (qO : ℂ⟦X⟧) (U v)) ∧
      ∀ g, IsConj (σ 0) g → ConjugateSwap (qO : ℂ⟦X⟧) fun w => U ((casimirSeries (vecX_relations (A := ℂ) (r := 2) (n := 3)) g).val (U.symm w)) := by
  obtain ⟨U, h1, h2, h3⟩ := colour_swap_formal
  have hs : expand (jointCoeff 2 2 (Sum.inr 0)) = (casimirSeries (vecX_relations (A := ℂ) (r := 2) (n := 3)) (σ 0)).val :=
    congrArg expand (scaledCoeff_casimir (vecX_relations (A := ℂ) (r := 2) (n := 3)) 0)
  rw [hs] at h3
  obtain ⟨-, -, hu⟩ := series_units (isUnit_iff_ne_zero.2 two_ne_zero) (isUnit_iff_ne_zero.2 three_ne_zero) qO (congrArg Units.val qO_const)
  have hc := fun g hg => conj_swap (g := g) qO.isUnit hu (casimirSeries (vecX_relations (A := ℂ) (r := 2) (n := 3))) hg (strand_commute_casimir 2 2 0) (strand_commute_casimir 2 2 1) U h1 h2 h3
  exact ⟨U, h1, h2, h3, hc⟩

end KZHolonomy
