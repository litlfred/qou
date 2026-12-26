import Mathlib.Analysis.Calculus.ContDiff.CPolynomial
import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivPullback

/-!
# The pullback of a smooth form is smooth, step 1 of 3: `alternatizationL_apply`

The overview is in `QOU.Transcendental.MathlibExt.PullbackSmooth`.

Archimedean step: T3 `ManifoldForms.alternatizationL_apply`
-/

namespace ManifoldForms

open ContinuousAlternatingMap Set
open scoped ContDiff

variable {𝕜 E E' F X : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X] {n : ℕ}

variable (𝕜 E F n) in
/-- Alternatization as a continuous linear map. -/
noncomputable def alternatizationL :
    ContinuousMultilinearMap 𝕜 (fun _ : Fin n => E) F →L[𝕜] E [⋀^Fin n]→L[𝕜] F :=
  LinearMap.mkContinuous
    { toFun := ContinuousMultilinearMap.alternatization
      map_add' := map_add _
      map_smul' := fun c f => by
        ext v
        simp [ContinuousMultilinearMap.alternatization_apply_apply, Finset.smul_sum,
          smul_comm c] }
    (n.factorial : ℝ) fun f => by
      refine opNorm_le_bound _ (by positivity) fun v => ?_
      change ‖ContinuousMultilinearMap.alternatization f v‖ ≤ _
      rw [ContinuousMultilinearMap.alternatization_apply_apply]
      refine (norm_sum_le _ _).trans ?_
      refine (Finset.sum_le_card_nsmul _ _ (‖f‖ * ∏ i, ‖v i‖) fun σ _ => ?_).trans ?_
      · have h : ‖Equiv.Perm.sign σ • f (v ∘ σ)‖ = ‖f (v ∘ σ)‖ := by
          rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h <;> simp [h]
        rw [h, ← Equiv.prod_comp σ fun i => ‖v i‖]
        exact f.le_opNorm _
      · rw [Finset.card_univ, Fintype.card_perm, Fintype.card_fin, nsmul_eq_mul, mul_assoc]

theorem alternatizationL_apply (f : E [⋀^Fin n]→L[𝕜] F) :
    alternatizationL 𝕜 E F n f.toContinuousMultilinearMap = (n.factorial : 𝕜) • f := by
  ext v
  change ContinuousMultilinearMap.alternatization f.toContinuousMultilinearMap v = _
  rw [ContinuousMultilinearMap.alternatization_apply_apply]
  refine (Finset.sum_congr rfl fun σ _ => ?_).trans ((Finset.sum_const (f v)).trans ?_)
  · change Equiv.Perm.sign σ • f (v ∘ σ) = f v
    rw [← f.coe_toAlternatingMap, f.toAlternatingMap.map_perm, smul_smul, Int.units_mul_self,
      one_smul]
  · rw [Finset.card_univ, Fintype.card_perm, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul 𝕜]
    rfl

end ManifoldForms
