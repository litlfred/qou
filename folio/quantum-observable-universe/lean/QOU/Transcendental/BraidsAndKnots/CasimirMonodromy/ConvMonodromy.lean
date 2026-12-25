import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ScaledCoeff
import QOU.Transcendental.MathlibExt.ConvergentSeries.Eval
import MathlibExt.FormalIntertwine
import MathlibExt.GenericIntertwiner

/-!
# The formal monodromy converges

Let `D` be braided residues on `ℂ^ι`, and `s` a number. `convRep D s` is the monodromy of `D` for the coupling `s h`, as an operator over the ring of power series in `h`
that converge on a disc.

* **`ev_convRep`**: its value at `h = κ` is the monodromy for the coupling `s κ`.

*Proof.* The series of the monodromy converges for every coupling (`hasSum_scaled`). ∎

Archimedean step: T3 `ev_convRep`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws ConvergentSeries GenericSolution PowerSeries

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
