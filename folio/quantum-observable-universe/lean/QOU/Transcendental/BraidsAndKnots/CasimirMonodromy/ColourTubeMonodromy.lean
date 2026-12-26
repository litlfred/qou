import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ColourSwapMonodromy
import BraidKnotOctonion.ColourSwapConjugates
import HeckeTemperleyLieb.BraidGenerators

/-!
# The branch-point monodromy on three strands and three colours

`B_3` acts on `(ℂ³)^{⊗3}` in two ways: on the strands, by the monodromy of the KZ equation, and on the colours, by the monodromy of the Casimir connection of `𝔰𝔩₃`.

* **`colour_tube_monodromy`**: let `q = e^{2πih}` not be a root of unity. One isomorphism `U` carries the monodromy of the strands to Jimbo's braidings `Ř₁₂`, `Ř₂₃`, and the
  monodromy of the Casimir connection along the standard half-turn to the explicit colour swap `Tw q`. Along every conjugate of the half-turn, `U` carries the monodromy to a
  conjugate of `Tw q` by an operator that commutes with `Ř₁₂` and `Ř₂₃`. It commutes with `Ř₁₂` and `Ř₂₃`, and it fixes the colour singlet `ε_q`.

*Proof.* `colour_swap_monodromy` treats the half-turn. The residues of the KZ equation are permutations of the strands, and those of the Casimir connection come from the
diagonal action of `𝔤𝔩₃`. So the two monodromies commute, and `conj_swap` applies. ∎

Archimedean step: T3 `colour_tube_monodromy`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.MatrixFock
open QOU.Braiding QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.ColourSwapConjugates

attribute [local instance] matNNormedRing matNNormedAlgebra

theorem colour_tube_monodromy {h : ℂ} (hh : ∀ r : ℕ, 0 < r → Complex.exp (2 * Real.pi * Complex.I * h) ^ r ≠ 1) :
    ∃ U : Tensor ℂ 3 3 ≃ₗ[ℂ] T3 ℂ,
      (∀ v, U (endOf ℂ 3 3 (kzBraidRep permRepN h 0 (σ 0) : (MatN 3 2)ˣ) v) = R12 (qC h) (U v)) ∧
      (∀ v, U (endOf ℂ 3 3 (kzBraidRep permRepN h 0 (σ 1) : (MatN 3 2)ˣ) v) = R23 (qC h) (U v)) ∧
      (∀ v, U ((casimirRep (vecX_relations (A := ℂ) (r := 2) (n := 3)) (h / 2) (σ 0)).val v) = Tw (qC h) (U v)) ∧
      ∀ g, IsConj (σ 0) g → ConjugateSwap (qC h) fun w => U ((casimirRep (vecX_relations (A := ℂ) (r := 2) (n := 3)) (h / 2) g).val (U.symm w)) := by
  obtain ⟨U, h1, h2, h3⟩ := colour_swap_monodromy hh
  have hq : (qC h) ^ 2 + 1 ≠ 0 := fun e => hh 4 (by norm_num) (by
    have : Complex.exp (2 * Real.pi * Complex.I * h) = qC h := by rw [qC]; congr 1; ring
    rw [this]; linear_combination ((qC h) ^ 2 - 1) * e)
  have hc : ∀ j g, Commute (endOf ℂ 3 3 (kzBraidRep permRepN h 0 (σ j) : (MatN 3 2)ˣ)) (casimirRep (vecX_relations (A := ℂ) (r := 2) (n := 3)) (h / 2) g).val := fun j g =>
    commute_of_generators _ (fun i => kz_commute h (fun π => casimirRep_intertwine _ _ (L := permE ℂ 3 π) (fun a b _ => (permE_commute_tot π b a).eq) _ i) j) g
  exact ⟨U, h1, h2, h3, fun g hg => conj_swap (isUnit_iff_ne_zero.2 (qC_ne_zero h)) (isUnit_iff_ne_zero.2 hq) _ hg (hc 0) (hc 1) U h1 h2 h3⟩

end KZHolonomy
