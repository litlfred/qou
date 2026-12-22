import Mathlib.Analysis.Calculus.ContDiff.CPolynomial
import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivPullback

/-!
# The pullback of a smooth form is smooth

Let `f` be a continuous alternating map and `L` a continuous linear map.  The composite
`f ∘ (L, …, L)` is linear in `f` and polynomial in `L`, so it depends smoothly on the pair.
Hence the pullback of a form of class `Cᵐ` along a map of class `Cᵐ⁺¹` is of class `Cᵐ`.
This holds for arbitrary normed spaces over a nontrivially normed field of characteristic zero.

The composite is first formed among continuous multilinear maps, where Mathlib supplies its
smoothness.  In characteristic zero the alternating maps are a continuous direct summand, the
projection being `(n!)⁻¹` times the alternatization, and this returns the statement to
alternating maps.

* `ManifoldForms.alternatizationL`: alternatization as a continuous linear map.
* `ManifoldForms.contDiffOn_compContinuousLinearMap`: smoothness of the composite.
* `ManifoldForms.contDiffOn_pullback`: smoothness of the pullback.

Archimedean step: T3 `ManifoldForms.contDiffOn_pullback`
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

variable [CharZero 𝕜]

/-- The composite of a continuous alternating map and a continuous linear map depends smoothly
on both. -/
theorem contDiffOn_compContinuousLinearMap {m : WithTop ℕ∞} {S : Set X}
    {f : X → E' [⋀^Fin n]→L[𝕜] F} {L : X → E →L[𝕜] E'} (hf : ContDiffOn 𝕜 m f S)
    (hL : ContDiffOn 𝕜 m L S) :
    ContDiffOn 𝕜 m (fun x => (f x).compContinuousLinearMap (L x)) S := by
  have h₁ : ContDiffOn 𝕜 m (fun x => (f x).toContinuousMultilinearMap) S :=
    ContDiff.comp_contDiffOn (g := (toContinuousMultilinearMapLI : (E' [⋀^Fin n]→L[𝕜] F) →ₗᵢ[𝕜] _))
      (LinearIsometry.contDiff _) hf
  have h₂ : ContDiffOn 𝕜 m (fun x =>
      ContinuousMultilinearMap.compContinuousLinearMapContinuousMultilinear 𝕜
        (fun _ : Fin n => E) (fun _ => E') F fun _ => L x) S :=
    (ContinuousMultilinearMap.contDiff _).comp_contDiffOn (contDiffOn_pi.2 fun _ => hL)
  have h₃ := ((alternatizationL 𝕜 E F n).contDiff.comp_contDiffOn (h₂.clm_apply h₁)).const_smul
    ((n.factorial : 𝕜)⁻¹)
  refine h₃.congr fun x _ => ?_
  have h := alternatizationL_apply ((f x).compContinuousLinearMap (L x))
  exact (inv_smul_eq_iff₀ (Nat.cast_ne_zero.2 n.factorial_ne_zero)).2 h |>.symm

/-- The pullback of a form of class `Cᵐ` along a map of class `Cᵐ⁺¹` is of class `Cᵐ`. -/
theorem contDiffOn_pullback {m r : WithTop ℕ∞} (hm : m + 1 ≤ r) {U : Set E} {V : Set E'}
    (hU : IsOpen U) {φ : E → E'} (hφ : ContDiffOn 𝕜 r φ U) (hUV : MapsTo φ U V)
    {η : E' → E' [⋀^Fin n]→L[𝕜] F} (hη : ContDiffOn 𝕜 m η V) :
    ContDiffOn 𝕜 m (pullback φ η) U :=
  contDiffOn_compContinuousLinearMap
    (hη.comp (hφ.of_le (le_self_add.trans hm)) hUV) (hφ.fderiv_of_isOpen hU hm)

end ManifoldForms
