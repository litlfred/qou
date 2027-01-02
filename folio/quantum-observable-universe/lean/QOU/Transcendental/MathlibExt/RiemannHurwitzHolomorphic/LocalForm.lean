import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.AnalyticChart
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.PowerForm

/-!
# The local form of a holomorphic map of Riemann surfaces

The multiplicity `mult π x` of a map `π : S → Y` of Riemann surfaces at `x` is the order of vanishing of
`π - π x` in the preferred charts. If it is finite, there is a coordinate `α` near `x` in which
`π - π x` is `αᵉ` for `e = mult π x`, and `π` has multiplicity `1` at the other points
(`exists_local_form`).

Archimedean step: T3 exists_local_form
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold

variable {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

/-- The map `π` in the preferred charts at `x` and `π x`, minus its value. -/
noncomputable def coord (π : S → Y) (x : S) (z : ℂ) : ℂ :=
  chartAt ℂ (π x) (π ((chartAt ℂ x).symm z)) - chartAt ℂ (π x) (π x)

/-- The multiplicity of `π` at `x`: the order of vanishing in the preferred charts. -/
noncomputable def mult (π : S → Y) (x : S) : ℕ := analyticOrderNatAt (coord π x) (chartAt ℂ x x)

/-- **The local form of a holomorphic map.** -/
theorem exists_local_form [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] {π : S → Y}
    (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (x : S)
    (hx : analyticOrderAt (coord π x) (chartAt ℂ x x) ≠ ⊤) {U : Set S} (hU : U ∈ 𝓝 x) :
    mult π x ≠ 0 ∧ ∃ α : OpenPartialHomeomorph S ℂ, x ∈ α.source ∧ α.source ⊆ U ∧ α x = 0 ∧
      ∀ z ∈ α.source, π z ∈ (chartAt ℂ (π x)).source ∧
        chartAt ℂ (π x) (π z) - chartAt ℂ (π x) (π x) = α z ^ mult π x ∧
        (z ≠ x → mult π z = 1) := by
  have hdiff := analyticAt_chart hπ
  set φ := chartAt ℂ x with hφ
  set ψ := chartAt ℂ (π x) with hψ
  have hxs : x ∈ φ.source := mem_chart_source ℂ x
  have hys : π x ∈ ψ.source := mem_chart_source ℂ (π x)
  let G : ℂ → ℂ := fun w => ψ (π (φ.symm w))
  have hG : AnalyticAt ℂ G (φ x) := hdiff x (π x) x hxs hys
  have hGx : G (φ x) = ψ (π x) := by simp only [G, φ.left_inv hxs]
  have horder : analyticOrderAt (fun z => G z - G (φ x)) (φ x) = (mult π x : ℕ) := by
    rw [hGx]
    exact (ENat.coe_toNat hx).symm
  have hU' : φ.target ∩ φ.symm ⁻¹' (U ∩ π ⁻¹' ψ.source) ∈ 𝓝 (φ x) := by
    refine inter_mem (φ.open_target.mem_nhds (φ.map_source hxs)) ?_
    refine (φ.continuousAt_symm (φ.map_source hxs)).preimage_mem_nhds ?_
    rw [φ.left_inv hxs]
    exact inter_mem hU ((ψ.open_source.preimage hπ.continuous).mem_nhds hys)
  obtain ⟨he, β, hxβ, hβU, hβ0, hβ⟩ := exists_power_form hG horder hU'
  refine ⟨he, φ.trans β, ?_, ?_, hβ0, ?_⟩
  · exact ⟨hxs, hxβ⟩
  · rintro z ⟨hz, hz'⟩
    have h : φ.symm (φ z) ∈ U := (hβU hz').2.1
    rwa [φ.left_inv hz] at h
  rintro z ⟨hz, hz'⟩
  have hzβ : φ z ∈ β.source := hz'
  have hzy : π z ∈ ψ.source := by
    have h : π (φ.symm (φ z)) ∈ ψ.source := (hβU hzβ).2.2
    rwa [φ.left_inv hz] at h
  obtain ⟨h1, h2⟩ := hβ _ hzβ
  refine ⟨hzy, ?_, fun hne => ?_⟩
  · simpa [G, φ.left_inv hz, φ.left_inv hxs] using h1
  -- the derivative at `z` does not vanish in the charts at `x`, so not in the charts at `z` either
  have h3 : deriv G (φ z) ≠ 0 := h2 fun h => hne (φ.injOn hz hxs h)
  set φ' := chartAt ℂ z
  set ψ' := chartAt ℂ (π z)
  have hzs : z ∈ φ'.source := mem_chart_source ℂ z
  have hπs : π z ∈ ψ'.source := mem_chart_source ℂ (π z)
  let G' : ℂ → ℂ := fun w => ψ' (π (φ'.symm w))
  have hG' : AnalyticAt ℂ G' (φ' z) := hdiff z (π z) z hzs hπs
  have h4 : deriv G' (φ' z) ≠ 0 := fun h0 => h3 (by
    have hT1 : DifferentiableAt ℂ (fun w => ψ (ψ'.symm w)) (G' (φ' z)) := by
      have hm : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun w => ψ (ψ'.symm w)) (ψ' (π z)) := by
        refine MDifferentiableAt.comp (I' := 𝓘(ℂ)) _ (g := ψ) ?_
          (mdifferentiableAt_atlas_symm (chart_mem_atlas ℂ (π z)) (ψ'.map_source hπs))
        rw [ψ'.left_inv hπs]
        exact mdifferentiableAt_atlas (chart_mem_atlas ℂ (π x)) hzy
      have : G' (φ' z) = ψ' (π z) := by simp only [G', φ'.left_inv hzs]
      rw [this]
      exact hm.differentiableAt
    have hT2 : DifferentiableAt ℂ (fun w => φ' (φ.symm w)) (φ z) := by
      have hm : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun w => φ' (φ.symm w)) (φ z) := by
        refine MDifferentiableAt.comp (I' := 𝓘(ℂ)) _ (g := φ') ?_
          (mdifferentiableAt_atlas_symm (chart_mem_atlas ℂ x) (φ.map_source hz))
        rw [φ.left_inv hz]
        exact mdifferentiableAt_atlas (chart_mem_atlas ℂ z) hzs
      exact hm.differentiableAt
    have hsymm : Tendsto φ.symm (𝓝 (φ z)) (𝓝 z) := by
      have := (φ.continuousAt_symm (φ.map_source hz)).tendsto
      rwa [φ.left_inv hz] at this
    have hev : G =ᶠ[𝓝 (φ z)] (fun w => ψ (ψ'.symm w)) ∘ G' ∘ fun w => φ' (φ.symm w) := by
      filter_upwards [hsymm.eventually (φ'.open_source.mem_nhds hzs),
        hsymm.eventually ((ψ'.open_source.preimage hπ.continuous).mem_nhds hπs)] with w hw hw'
      simp only [G, G', Function.comp]
      rw [φ'.left_inv hw, ψ'.left_inv hw']
    have ez : φ' (φ.symm (φ z)) = φ' z := by rw [φ.left_inv hz]
    have hd2 : HasDerivAt G' 0 (φ' (φ.symm (φ z))) := by
      rw [ez, ← h0]; exact hG'.differentiableAt.hasDerivAt
    have hc : HasDerivAt (G' ∘ fun w => φ' (φ.symm w)) (0 * _) (φ z) :=
      hd2.comp (φ z) hT2.hasDerivAt
    have hT1' : HasDerivAt (fun w => ψ (ψ'.symm w)) (deriv (fun w => ψ (ψ'.symm w)) (G' (φ' z)))
        ((G' ∘ fun w => φ' (φ.symm w)) (φ z)) := by
      simp only [Function.comp, ez]; exact hT1.hasDerivAt
    rw [hev.deriv_eq, (hT1'.comp (φ z) hc).deriv, zero_mul, mul_zero])
  -- order one
  have h5 : analyticOrderAt (fun w => G' w - G' (φ' z)) (φ' z) = ((1 : ℕ) : ℕ∞) := by
    have hG0 : AnalyticAt ℂ (fun w => G' w - G' (φ' z)) (φ' z) := hG'.sub analyticAt_const
    have hd : HasDerivAt (fun w => G' w - G' (φ' z)) (deriv G' (φ' z)) (φ' z) :=
      hG'.differentiableAt.hasDerivAt.sub_const _
    refine le_antisymm ?_ ?_
    · refine le_of_not_gt fun hlt => h4 ?_
      have h2le : ((2 : ℕ) : ℕ∞) ≤ analyticOrderAt (fun w => G' w - G' (φ' z)) (φ' z) := by
        have := Order.add_one_le_of_lt hlt
        exact_mod_cast this
      obtain ⟨g, hg, hgeq⟩ := (natCast_le_analyticOrderAt hG0).1 h2le
      have hd' : HasDerivAt (fun w => (w - φ' z) ^ 2 • g w) 0 (φ' z) := by
        have := (((hasDerivAt_id (φ' z)).sub_const (φ' z)).pow 2).smul
          hg.differentiableAt.hasDerivAt
        simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using this
      exact hd.unique (hd'.congr_of_eventuallyEq hgeq)
    · rw [Nat.cast_one, ENat.one_le_iff_ne_zero]
      exact analyticOrderAt_ne_zero.2 ⟨hG0, sub_self _⟩
  have h6 : G' (φ' z) = ψ' (π z) := by simp only [G', φ'.left_inv hzs]
  rw [h6] at h5
  show (analyticOrderAt (fun w => G' w - ψ' (π z)) (φ' z)).toNat = 1
  rw [h5]; rfl

end MathlibExt.RiemannHurwitzHolomorphic
