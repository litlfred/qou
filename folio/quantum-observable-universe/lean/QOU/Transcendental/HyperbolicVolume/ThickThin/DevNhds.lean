import QOU.Transcendental.HyperbolicVolume.ThickThin.DevBasePt
import QOU.Transcendental.HyperbolicVolume.Smearing.SL2Topology

/-!
# Elements of small deviation are a neighbourhood of the identity

Archimedean step: T3 devE_lt_mem_nhds
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics Topology

/-- **The elements of small deviation at the base point are a neighbourhood of the identity.** -/
theorem devE_lt_mem_nhds {δ : ℝ} (hδ : 0 < δ) : {g : SL2 | devE (ent g) < δ} ∈ 𝓝 (1 : SL2) := by
  let f : ℂ × ℂ × ℂ × ℂ → ℝ := fun e => ‖e.1 - 1‖ ^ 2 + ‖e.2.1‖ ^ 2 + ‖e.2.2.1‖ ^ 2 + ‖e.2.2.2 - 1‖ ^ 2
  have hf : Continuous f := by fun_prop
  have h0 : Continuous (entries (R := ℂ)) := continuous_induced_dom
  have hfe : ∀ g : SL2, f (entries g) = devE (ent g) := fun g => rfl
  have h1 : f (entries (1 : SL2)) < δ := by
    simp only [f, entries, ent_one, e00_one, e01_one, e10_one, e11_one, sub_self, norm_zero]
    simpa using hδ
  have h2 : {g : SL2 | f (entries g) < δ} ∈ 𝓝 (1 : SL2) :=
    (isOpen_lt (hf.comp h0) continuous_const).mem_nhds h1
  simpa only [hfe] using h2

end QOU.HyperbolicVolume
