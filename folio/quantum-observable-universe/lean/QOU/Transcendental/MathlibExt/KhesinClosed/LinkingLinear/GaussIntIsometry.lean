import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.GaussIntUpdate

/-!
# Gauss's linking integral under a linear map: `gaussInt_isometry`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
include hγ hη hd

omit hd in
/-- Gauss's linking integral under a linear isometry. -/
lemma gaussInt_isometry {f : E3 →ₗ[ℝ] E3} (hf : ∀ x, f x ⬝ᵥ f x = x ⬝ᵥ x) :
    gaussInt a b (fun s => f (γ s)) (fun s => f (η s)) =
      LinearMap.det f * gaussInt a b γ η := by
  have hn : ∀ z : E3, nrm (f z) = nrm z := fun z =>
    (pow_left_inj₀ (nrm_nonneg _) (nrm_nonneg _) two_ne_zero).1 (by rw [nrm_sq, nrm_sq, hf])
  have hg : ∀ x y u v : E3, gauss (f x) (f y) (f u) (f v) = LinearMap.det f * gauss x y u v :=
    fun x y u v => by
    have h1 := det3_map f (x - y) u v
    rw [gauss, gauss, bsK, bsK, ← map_sub, hn, smul_dotProduct, smul_dotProduct, smul_eq_mul,
      smul_eq_mul]
    rw [det3, det3] at h1
    rw [h1]; ring
  obtain ⟨C, hC, _, hB⟩ := hγ.ex
  obtain ⟨C', hC', _, hB'⟩ := hη.ex
  let l : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap f
  have hder : ∀ (c : ℝ → E3) (t : ℝ), DifferentiableAt ℝ c t →
      deriv (fun s => f (c s)) t = f (deriv c t) := fun c t h =>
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
