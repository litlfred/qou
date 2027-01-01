import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ArgLarge
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.DerivStOne

/-!
# Cutoff functions at the identity of the 3-sphere: `cutD_shrink`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `cutD_shrink`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma cutD_shrink {U : Set S3} (hU : U ∈ 𝓝 (1 : S3)) : ∀ᶠ n in atTop, ∀ z ∉ U, cutD n z = 0 := by
  obtain ⟨V, hVU, hV, h1⟩ := mem_nhds_iff.1 hU
  rcases (Vᶜ).eq_empty_or_nonempty with he | hne
  · exact Eventually.of_forall fun n z hz => absurd (hVU (by rw [compl_empty_iff] at he; rw [he]; trivial)) hz
  · obtain ⟨m, hm, hmax⟩ := hV.isClosed_compl.isCompact.exists_isMaxOn hne continuous_re.continuousOn
    have hm1 : m ≠ 1 := fun e => hm (e ▸ h1)
    filter_upwards [arg_large (sub_pos.2 (re_lt hm1))] with n hn z hz
    have := hn z (sub_le_sub_left (hmax fun h => hz (hVU h)) 1)
    rw [cutD, deriv_st_one this, mul_zero]

end QOU.FluidDynamics.S3
