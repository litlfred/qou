import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsIsometryEquiv
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsFixedSqOfPow
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsFixedOfInvolution

/-!
# Groups with a common commuting isometry: `IsHyperbolicCover.eq_one_of_pow`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `IsHyperbolicCover.eq_one_of_pow`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- An isometry over `X` with a fixed point is the identity. -/
theorem IsHyperbolicCover.eq_one_of_fixed {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q)
    {f : H3 ≃ᵢ H3} (hf : ∀ z, q (f z) = q z) {p : H3} (hp : f p = p) : f = 1 :=
  IsometryEquiv.ext (congrFun (hq.cov.eq_of_comp_eq f.continuous continuous_id (funext hf) p hp))

/-- **The deck group of a complete hyperbolic manifold has no elements of finite order.** -/
theorem IsHyperbolicCover.eq_one_of_pow {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q)
    {f : H3 ≃ᵢ H3} (hf : ∀ z, q (f z) = q z) {n : ℕ} (hn : n ≠ 0) (hfn : f ^ n = 1) : f = 1 := by
  obtain ⟨p, hp⟩ := exists_fixed_sq_of_pow f hn hfn
  have h1 : f * f = 1 := hq.eq_one_of_fixed (f := f * f) (fun z => (hf (f z)).trans (hf z)) hp
  obtain ⟨y, hy⟩ := exists_fixed_of_involution f fun z => congrArg (fun e : H3 ≃ᵢ H3 => e z) h1
  exact hq.eq_one_of_fixed hf hy

end QOU.HyperbolicVolume
