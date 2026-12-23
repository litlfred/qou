import QOU.Transcendental.HyperbolicVolume.Gaussian.PtSmul

/-!
# Proportional Gaussian vectors have the same point at infinity

Archimedean step: T3 `pt_eq`
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Mat2 SLtwo

/-- Proportional vectors give the same point. -/
theorem pt_eq {u v : Vec GaussianInt} (hu : u ≠ ⟨0, 0⟩) (hv : v ≠ ⟨0, 0⟩) (h : dt u v = 0) :
    pt u = pt v := by
  have h' : u.a * v.b = u.b * v.a := sub_eq_zero.1 h
  by_cases hub : u.b = 0
  · have ha : u.a ≠ 0 := fun h => hu (Vec.ext h hub)
    rw [hub, zero_mul] at h'
    rw [pt, pt, if_pos hub, if_pos ((mul_eq_zero.1 h').resolve_left ha)]
  · have hvb : v.b ≠ 0 := by
      intro hvb
      rw [hvb, mul_zero] at h'
      exact hv (Vec.ext ((mul_eq_zero.1 h'.symm).resolve_left hub) hvb)
    rw [pt, pt, if_neg hub, if_neg hvb, Option.some_inj, div_eq_div_iff (by rwa [Ne, GaussianInt.toComplex_eq_zero])
      (by rwa [Ne, GaussianInt.toComplex_eq_zero]), ← map_mul, ← map_mul, h', mul_comm]

end QOU.HyperbolicVolume
