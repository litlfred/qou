import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `symm`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IHtp.symm {G G' : E3 → ℍ[ℝ]} (h : IHtp G G') : IHtp G' G := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  exact ⟨fun q => H (1 - q.1, q.2), cH.comp ((continuous_const.sub continuous_fst).prodMk continuous_snd), fun t => pH (1 - t), fun q => uH _,
    fun x => by simp [H1], fun x => by simp [H0]⟩

end QOU.TripleLinking
