import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffZero
import QOU.Transcendental.MathlibExt.ConvergentSeries.Eval
import MathlibExt.FormalIntertwine
import MathlibExt.GenericIntertwiner

/-!
# The formal monodromy converges

Let `D` be braided residues on `ℂ^ι`, and `s` a number. `convRep D s` is the monodromy of `D` for the coupling `s h`, as an operator over the ring of power series in `h`
that converge on a disc.

* **`ev_convRep`**: its value at `h = κ` is the monodromy for the coupling `s κ`.

*Proof.* The series of the monodromy converges for every coupling (`hasSum_apply`). ∎

Archimedean step: T3 `ev_convRep`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws ConvergentSeries GenericSolution PowerSeries

section

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] (D : BraidedResidues m (Module.End ℂ (ι → ℂ))) (s : ℂ) (j : Fin m)

/-- The coefficient of `h^i` in the monodromy of `σ_j` for the coupling `s h`. -/
noncomputable def scaledCoeff (i : ℕ) : Module.End ℂ (ι → ℂ) := s ^ i • coeff i ((D.formalRep (σ j) : (PowerSeries (Module.End ℂ (ι → ℂ)))ˣ) : PowerSeries (Module.End ℂ (ι → ℂ)))

omit [DecidableEq ι] in
theorem scaledCoeff_zero : scaledCoeff D s j 0 = D.S j := by
  rw [scaledCoeff, pow_zero, one_smul]; exact coeff_zero_formalRep D j

/-- The monodromy of `σ_j` for the coupling `κ`. -/
noncomputable def resMono (κ : ℂ) : Module.End ℂ (ι → ℂ) := D.monodromyRep κ (σ j)

/-- The Casimir residues of a module `ℂ^ι` of `𝔤𝔩_{m+1}`, with the Tits lifts. -/
noncomputable def casimirEnd {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x) : BraidedResidues m (Module.End ℂ (ι → ℂ)) := casimirBraided hx

omit [DecidableEq ι] in
theorem scaledCoeff_casimir {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x) (j : Fin m) :
    scaledCoeff (casimirEnd hx) 1 j = casimirCoeff hx j := funext fun i => by
  rw [scaledCoeff, one_pow, one_smul]; rfl

omit [DecidableEq ι] in
theorem resMono_casimir {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x) (κ : ℂ) (j : Fin m) :
    resMono (casimirEnd hx) j κ = casimirRep hx κ (σ j) := rfl

theorem hasSum_scaled (κ : ℂ) (a b : ι) : HasSum (fun i => ent (scaledCoeff D s j i) a b * κ ^ i) (ent (resMono D j (s * κ)) a b) := by
  let φ : Module.End ℂ (ι → ℂ) →ₗ[ℂ] ℂ :=
    { toFun := fun T => ent T a b
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  refine (hasSum_apply D (s * κ) j φ).congr_fun fun i => ?_
  change s ^ i * φ _ * κ ^ i = _
  rw [mul_pow]; ring

end

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] (D : BraidedResidues m (Module.End ℂ (ι → ℂ))) (s : ℂ) (j : Fin m)

/-- The monodromy for the coupling `s h`, over the convergent power series in `h`. -/
noncomputable def convRep (r : ℝ) (hr : 0 ≤ r) : Module.End (Conv r hr) (ι → Conv r hr) :=
  ofEnt fun a b => ⟨mk fun i => ent (scaledCoeff D s j i) a b, by
    refine (hasSum_scaled D s j r a b).summable.norm.congr fun i => ?_
    rw [coeff_mk, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr]⟩

theorem ev_convRep {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) :
    mapEnd (ev hr hκ : Conv r hr →+* ℂ) (convRep D s j r hr) = (resMono D j (s * κ)) := ext_ent fun a b => by
  rw [ent_mapEnd, convRep, ent_ofEnt]
  refine ev_eq hκ _ ((hasSum_scaled D s j κ a b).congr_fun fun i => ?_)
  rw [coeff_mk]

end KZHolonomy
