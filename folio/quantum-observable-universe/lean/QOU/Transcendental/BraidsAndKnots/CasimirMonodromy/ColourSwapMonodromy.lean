import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorMonodromyRev
import BraidKnotOctonion.ColourSwapLusztigModule
import BraidKnotOctonion.RowsComparison

/-!
# Three strands and three colours: the monodromy is the explicit colour swap

`q = e^{2πih}` is not a root of unity. `B_3` acts on `(ℂ³)^{⊗3}` in two ways: on the strands by the monodromy of the KZ equation, and on the colours by the monodromy
of the Casimir connection of `𝔰𝔩₃`.

* **`colour_swap_monodromy`**: one isomorphism carries the monodromy of the strands to Jimbo's braidings `Ř₁₂`, `Ř₂₃`, and the monodromy of the Casimir connection at
  the wall where the first two colours collide to the explicit quantum Weyl element `Tw q`.

*Proof.* `tensor_monodromy_rev` gives an isomorphism that carries the first monodromy to the braidings and the second to Lusztig's operator `T₀`. In coordinates
these braidings are `Ř₁₂` and `Ř₂₃` (`cur_braid_zero`, `cur_braid_one`), and `T₀` is `Tw q` (`cur_lusztigT`). ∎

Archimedean step: T3 `colour_swap_monodromy`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.MatrixFock
open QOU.Braiding QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.ColourSwapModule

attribute [local instance] matNNormedRing matNNormedAlgebra

theorem colour_swap_monodromy {h : ℂ} (hh : ∀ r : ℕ, 0 < r → Complex.exp (2 * Real.pi * Complex.I * h) ^ r ≠ 1) :
    ∃ U : Tensor ℂ 3 3 ≃ₗ[ℂ] T3 ℂ,
      (∀ v, U (endOf ℂ 3 3 (kzBraidRep permRepN h 0 (σ 0) : (MatN 3 2)ˣ) v) = R12 (qC h) (U v)) ∧
      (∀ v, U (endOf ℂ 3 3 (kzBraidRep permRepN h 0 (σ 1) : (MatN 3 2)ˣ) v) = R23 (qC h) (U v)) ∧
      ∀ v, U ((casimirRep (vecX_relations (A := ℂ) (r := 2) (n := 3)) (h / 2) (σ 0) : Module.End ℂ (Tensor ℂ 3 3)) v) = Tw (qC h) (U v) := by
  have hq : GenericParameter.NotRootOfUnity (qC h) := fun r hr e => hh r hr (by rw [← e, qC]; congr 2; ring)
  have hu : (((qU h)⁻¹ : ℂˣ) : ℂ) * ((qU h : ℂˣ) : ℂ) = 1 := (qU h).inv_mul
  have h2 : IsUnit (((qU h : ℂˣ) : ℂ) + (((qU h)⁻¹ : ℂˣ) : ℂ)) := isUnit_iff_ne_zero.2 fun e => hq 4 (by norm_num) (by
    change ((qU h : ℂˣ) : ℂ) ^ 4 = 1
    linear_combination (((qU h : ℂˣ) : ℂ) ^ 2 - 1) * (((qU h : ℂˣ) : ℂ) * e - hu))
  have h3 : IsUnit (((qU h : ℂˣ) : ℂ) ^ 2 + 1 + (((qU h)⁻¹ : ℂˣ) : ℂ) ^ 2) := isUnit_iff_ne_zero.2 fun e => hq 6 (by norm_num) (by
    change ((qU h : ℂˣ) : ℂ) ^ 6 = 1
    have hu2 : (((qU h)⁻¹ : ℂˣ) : ℂ) ^ 2 * ((qU h : ℂˣ) : ℂ) ^ 2 = 1 := by rw [← mul_pow, hu, one_pow]
    linear_combination (((qU h : ℂˣ) : ℂ) ^ 2 - 1) * (((qU h : ℂˣ) : ℂ) ^ 2 * e - hu2))
  obtain ⟨N, hN⟩ := QOU.SchurWeyl.MatrixFock.exists_pow_E (ht := Pi.evalAddMonoidHom (fun _ : Fin 2 => ℤ) 0 + Pi.evalAddMonoidHom (fun _ : Fin 2 => ℤ) 1) (by decide) (tensRev (A := ℂ) 2 (qU h) 3)
  obtain ⟨U, hU1, hU2⟩ := tensor_monodromy_rev (k := 2) (n := 2) hh (N := N + 4) fun j => by rw [pow_add, hN, zero_mul]
  refine ⟨U.trans cur, fun v => ?_, fun v => ?_, fun v => ?_⟩
  · exact (congrArg cur (hU1 0 v)).trans (cur_braid_zero (qU h) (U v))
  · exact (congrArg cur (hU1 1 v)).trans (cur_braid_one (qU h) (U v))
  · refine (congrArg cur (hU2 0 v)).trans ?_
    rw [lusztigT_stable _ (tensRev_E_pow _) (Nat.le_add_left 4 N)]
    exact cur_lusztigT (qU h) h2 h3 (U v)

end KZHolonomy
