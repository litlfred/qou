import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PoincareExtContinuous

/-!
# A continuous path in `SL(2, ℂ)` moves a point of `ℍ³` continuously

Archimedean step: T3 continuous_smul_point
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianMobius Quaternion

attribute [local instance] mobiusAction

/-- **If the entries of `c x` are continuous in `x`, so is `c x • p`**, for a point `p` of `ℍ³`. -/
theorem continuous_smul_point {X : Type*} [TopologicalSpace X] {c : X → SL2C} (hc : ∀ i j, Continuous fun x => c x i j)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) : Continuous fun x => c x • p := by
  have hco : Continuous (coords : ℍ[ℝ] → Fin 3 → ℝ) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    exacts [continuous_re, continuous_imI, continuous_imJ]
  have hcq : Continuous (cq : ℂ → ℍ[ℝ]) := by
    have e : (cq : ℂ → ℍ[ℝ]) = fun z => ((z.re : ℝ) : ℍ[ℝ]) + ((z.im : ℝ) : ℍ[ℝ]) * emb ![0, 1, 0] := by
      funext z; ext <;> simp [emb, cq]
    rw [e]
    exact (continuous_coe.comp Complex.continuous_re).add ((continuous_coe.comp Complex.continuous_im).mul continuous_const)
  have hd : ∀ x, cq (c x 1 0) * emb p + cq (c x 1 1) ≠ 0 := fun x h0 => by
    have := (emb_poincareExt_mul_den (c x) hp).2
    rw [h0, map_zero] at this
    exact lt_irrefl _ this
  have hE : ∀ i j, Continuous fun x => cq (c x i j) := fun i j => hcq.comp (hc i j)
  have h : Continuous fun x => coords ((cq (c x 0 0) * emb p + cq (c x 0 1)) * (cq (c x 1 0) * emb p + cq (c x 1 1))⁻¹) :=
    hco.comp ((((hE 0 0).mul continuous_const).add (hE 0 1)).mul ((((hE 1 0).mul continuous_const).add (hE 1 1)).inv₀ hd))
  refine h.congr fun x => ?_
  have h1 : emb (poincareExt (c x) p) = (cq (c x 0 0) * emb p + cq (c x 0 1)) * (cq (c x 1 0) * emb p + cq (c x 1 1))⁻¹ := by
    rw [← (emb_poincareExt_mul_den (c x) hp).1, mul_assoc, mul_inv_cancel₀ (hd x), mul_one]
  rw [← h1]
  refine Eq.trans ?_ (mobiusSMul_of_mem hp).symm
  funext i
  fin_cases i <;> rfl

end QOU.HyperbolicVolume.Neumann
