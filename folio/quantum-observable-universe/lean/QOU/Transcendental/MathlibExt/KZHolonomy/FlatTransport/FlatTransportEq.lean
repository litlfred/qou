import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.IsUnitRadialTransport
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `flat_transport_eq`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

/-- **Path independence of flat transport.**  On an open domain `D`, star-shaped about `c`,
on which `ω` is flat, transport along any `C¹` path `γ` in `D` satisfies
`U(1) · Φ(γ 0) = Φ(γ 1)`, where `Φ = radialTransport ω c`. -/
theorem flat_transport_eq {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    {D : Set E} {c : E} (hD : IsOpen D) (hstar : StarConvex ℝ c D) (hfl : IsFlatOn ω ω' D)
    {γ γ' : ℝ → E} (hγD : ∀ t ∈ Icc (0:ℝ) 1, γ t ∈ D)
    (hγd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt γ (γ' t) (Icc 0 1) t)
    (hγ'c : ContinuousOn γ' (Icc 0 1)) {U : ℝ → A} (hU : IsTransport ω γ γ' U) :
    U 1 * radialTransport ω c (γ 0) = radialTransport ω c (γ 1) := by
  have hXc : ContinuousOn (fun t => ω (γ t) (γ' t)) (Icc 0 1) :=
    continuousOn_transportCoeff (fun t ht => (hfl.hasFDerivAt _ (hγD t ht)).continuousAt)
      (fun t ht => (hγd t ht).continuousWithinAt) hγ'c
  have hΦd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt (fun s => radialTransport ω c (γ s))
      (ω (γ t) (γ' t) * radialTransport ω c (γ t)) (Icc 0 1) t := fun t ht => by
    have := (hasFDerivAt_radialTransport hD hfl
      (fun s hs => seg_mem_of_starConvex hstar (hγD t ht) hs)).comp_hasDerivWithinAt t (hγd t ht)
    simpa only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
      ContinuousLinearMap.mul_apply', Function.comp_def] using this
  have hV : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt (fun s => U s * radialTransport ω c (γ 0))
      (ω (γ t) (γ' t) * (U t * radialTransport ω c (γ 0))) (Icc 0 1) t := fun t ht => by
    simpa only [mul_assoc] using (hU.2 t ht).mul_const (radialTransport ω c (γ 0))
  have := linear_eqOn_of_hasDerivWithinAt hXc hV hΦd (by simp [hU.1]) ⟨zero_le_one, le_rfl⟩
  simpa using this

end KZHolonomy
