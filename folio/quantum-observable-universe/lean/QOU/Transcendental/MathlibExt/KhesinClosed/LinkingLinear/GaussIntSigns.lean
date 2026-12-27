import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.GaussIntPath

/-!
# Gauss's linking integral under a linear map: `gaussInt_signs`

One step towards `Gauss's`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_signs
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
include hγ hη hd

omit hd in
/-- Gauss's linking integral under a diagonal matrix of signs. -/
lemma gaussInt_signs {D : Fin 3 → ℝ} (hD : ∀ i, D i ^ 2 = 1) :
    gaussInt a b (fun s => diagonal D *ᵥ γ s) (fun s => diagonal D *ᵥ η s) =
      (diagonal D).det * gaussInt a b γ η := by
  have hn : ∀ z : E3, nrm (diagonal D *ᵥ z) = nrm z := fun z => by
    have h1 : (diagonal D *ᵥ z) ⬝ᵥ (diagonal D *ᵥ z) = z ⬝ᵥ z := by
      simp only [dotProduct, mulVec_diagonal]
      exact Finset.sum_congr rfl fun i _ => by linear_combination (z i ^ 2) * hD i
    have h2 := nrm_sq z
    have h3 := nrm_sq (diagonal D *ᵥ z)
    exact (pow_left_inj₀ (nrm_nonneg _) (nrm_nonneg _) two_ne_zero).1 (by rw [h2, h3, h1])
  have hdet : (diagonal D).det = D 0 * D 1 * D 2 := by
    rw [det_diagonal, Fin.prod_univ_three]
  have hg : ∀ x y u v : E3, gauss (diagonal D *ᵥ x) (diagonal D *ᵥ y) (diagonal D *ᵥ u)
      (diagonal D *ᵥ v) = (diagonal D).det * gauss x y u v := fun x y u v => by
    rw [gauss, gauss, ← mulVec_sub, bsK, bsK, hn, hdet, smul_dotProduct, smul_dotProduct]
    generalize (4 * π)⁻¹ * (nrm (x - y))⁻¹ ^ 3 = c
    generalize x - y = z
    simp only [smul_eq_mul, dotProduct, Fin.sum_univ_three, mulVec_diagonal, cross_apply,
      cons_val_zero, cons_val_one, cons_val_two, head_cons, tail_cons]
    ring
  obtain ⟨C, hC, _, hB⟩ := hγ.ex
  obtain ⟨C', hC', _, hB'⟩ := hη.ex
  let l : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap (Matrix.mulVecLin (diagonal D))
  have hder : ∀ (c : ℝ → E3) (t : ℝ), DifferentiableAt ℝ c t →
      deriv (fun s => diagonal D *ᵥ c s) t = diagonal D *ᵥ deriv c t := fun c t h =>
    (l.hasFDerivAt.comp_hasDerivAt t h.hasDerivAt).deriv
  rw [gaussInt, gaussInt, ← integral_const_mul]
  refine setIntegral_congr_ae (measurableSet_Ioc.prod measurableSet_Ioc) ?_
  have e1 : ∀ᵐ p : ℝ × ℝ, p.1 ∉ insert a C :=
    Measure.quasiMeasurePreserving_fst.ae ((hC.insert a).ae_notMem volume)
  have e2 : ∀ᵐ p : ℝ × ℝ, p.2 ∉ insert b C' :=
    Measure.quasiMeasurePreserving_snd.ae ((hC'.insert b).ae_notMem volume)
  filter_upwards [e1, e2] with p h1 h2 hp
  rw [mem_insert_iff, not_or] at h1 h2
  rw [hder γ _ (hB p.1 ⟨⟨hp.1.1, lt_of_le_of_ne hp.1.2 h1.1⟩, h1.2⟩).1,
    hder η _ (hB' p.2 ⟨⟨hp.2.1, lt_of_le_of_ne hp.2.2 h2.1⟩, h2.2⟩).1, hg]

end

end MathlibExt.KhesinClosed
