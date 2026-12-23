import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalWeylDet
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalReduction
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteCoeff
import MathlibExt.LiftedIntertwiner

/-!
# Toledano Laredo's theorem for `𝔰𝔩_{m+1}` over `ℂ⟦h⟧`

Let `q = e^{4πih} ∈ ℂ⟦h⟧`.

**`formal_weyl`**: let `𝔰𝔩_{m+1}` act on `ℂ^ι`, and `U_q(𝔰𝔩_{m+1})` on `ℂ⟦h⟧^ι`, such that the reduction modulo `h` has the same weight multiplicities. One automorphism of
`ℂ⟦h⟧^ι` carries the formal monodromy of the Casimir connection to Lusztig's operators `T_j`.

*Proof.* Over the field of fractions this is `module_formal`. To lift the isomorphism to `ℂ⟦h⟧` use `exists_lift` with the Tits lifts `S_j` and the residues `Ω_j`. The constant terms
of the intertwiners carry these to fixed operators (`formal_reduction`). Subspaces stable under the `S_j`, `Ω_j` have commuting projections (`exists_commuting_proj`), and operators that commute with the `S_j`, `Ω_j`
commute with the formal monodromy (`coeff_of_commute`). ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `formal_weyl`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 SaturatedReduction
open QOU.KZ.AssociatorLaws

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

theorem formal_weyl (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank ℂ (LinearMap.range (mapEnd (constantCoeff (R := ℂ)) (σ'.P μ))))
    {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧))ˣ, ∀ j, (U : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)) * expand (casimirCoeff hx j) = σ'.lusztigT N j * U := by
  obtain ⟨T, hT, hTA⟩ := formal_weyl_det hx ρ hE hF σ' hwt hN
  obtain ⟨b, hb⟩ := formal_reduction hx ρ hE hF σ' hN
  refine exists_lift (k := ℂ) (π := constantCoeff (R := ℂ)) (h := X) (a := liftsAndResidues x) (b := b)
    (fun c => ?_) (fun c hc => X_dvd_iff.2 hc) X_ne_zero constantCoeff_X (fun c hc => isUnit_iff_constantCoeff.2 (isUnit_iff_ne_zero.2 hc)) hT hTA
    (fun c hc j => ?_) (fun K hK => ?_) hb
  · exact constantCoeff_C c
  · have h1 : ∀ n, c * casimirCoeff hx j n = casimirCoeff hx j n * c := fun n => coeff_of_commute hx (c := c) hc j n
    change _ * _ = _ * _
    rw [mapEnd_C_mul, expand_mul_C]
    exact congrArg expand (funext h1)
  · obtain ⟨e, h1, h2, h3⟩ := exists_commuting_proj ρ hE hF K hK
    exact ⟨e, h1, h2, h3⟩

end KZHolonomy
