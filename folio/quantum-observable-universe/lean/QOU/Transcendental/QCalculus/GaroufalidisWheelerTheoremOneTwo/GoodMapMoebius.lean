/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.AnalyticAtMoebius

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `goodMap_moebius`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `goodMap_moebius`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

/-- A Möbius map is good where `cτ + d ≠ 0`. -/
theorem goodMap_moebius (γ : SL(2, ℤ)) {p : ℂ × ℂ} (h : jfac γ p.2 ≠ 0) : GoodMap (moebius γ) p := by
  refine ⟨analyticAt_moebius γ h, fun s hs => ?_⟩
  have hq : jfac γ⁻¹ (moebius γ p).2 ≠ 0 := left_ne_zero_of_mul (ne_of_eq_of_ne (jfac_inv_moebius γ h) one_ne_zero)
  have c := (analyticAt_moebius γ⁻¹ hq).continuousAt
  have hb : moebius γ⁻¹ (moebius γ p) = p := by rw [← moebius_mul _ _ h, inv_mul_cancel, moebius_one]
  have c2 : ContinuousAt (fun x : ℂ × ℂ => jfac γ⁻¹ x.2) (moebius γ p) := by unfold jfac; fun_prop
  have hs' : moebius γ ⁻¹' s ∈ 𝓝 (moebius γ⁻¹ (moebius γ p)) := by rw [hb]; exact hs
  filter_upwards [c hs', c2.eventually_ne hq] with x hx hx'
  have : moebius γ (moebius γ⁻¹ x) = x := by rw [← moebius_mul _ _ hx', mul_inv_cancel, moebius_one]
  rw [← this]; exact hx

end MeroRing
