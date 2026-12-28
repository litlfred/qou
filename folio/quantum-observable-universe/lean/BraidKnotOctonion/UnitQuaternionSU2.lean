import BraidKnotOctonion.SU2FrobeniusPairing
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.Normed.Field.UnitBall

/-!
# `SU(2)` as the unit quaternions

`p = α + β j` with `α = re + i · imI` and `β = imJ + i · imK`. `quat` sends `p` to the matrix `(α, β; −conj β, conj α)`. It is an
isomorphism from the group of unit quaternions to `SU(2)`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SU2PeterWeyl

open Quaternion

/-- The unit quaternions. -/
abbrev S3 := Metric.sphere (0 : ℍ[ℝ]) 1

theorem S3.sq (p : S3) : p.1.re ^ 2 + p.1.imI ^ 2 + p.1.imJ ^ 2 + p.1.imK ^ 2 = 1 := by
  rw [← Quaternion.normSq_def', Quaternion.normSq_eq_norm_mul_self, mem_sphere_zero_iff_norm.1 p.2, mul_one]

/-- **The unit quaternions as `SU(2)`.** -/
def quat : S3 →* SL2 ℂ where
  toFun p := ⟨⟨p.1.re, p.1.imI⟩, ⟨p.1.imJ, p.1.imK⟩, ⟨-p.1.imJ, p.1.imK⟩, ⟨p.1.re, -p.1.imI⟩, by
    have := S3.sq p
    apply Complex.ext <;> simp <;> linarith⟩
  map_one' := by apply SL2.ext <;> apply Complex.ext <;> simp
  map_mul' p r := by
    apply SL2.ext <;> apply Complex.ext <;> simp <;> ring

theorem quat_mem (p : S3) : quat p ∈ SL2.unitary ℂ := by
  constructor <;> apply Complex.ext <;> simp [quat]

theorem quat_injective : Function.Injective quat := fun p r h => by
  have h1 := congrArg SL2.a h
  have h2 := congrArg SL2.b h
  refine Subtype.ext (Quaternion.ext _ _ ?_ ?_ ?_ ?_)
  · exact congrArg Complex.re h1
  · exact congrArg Complex.im h1
  · exact congrArg Complex.re h2
  · exact congrArg Complex.im h2

theorem quat_surj (u : SL2 ℂ) (hu : u ∈ SL2.unitary ℂ) : ∃ p, quat p = u := by
  have hd := u.det
  rw [hu.1, hu.2] at hd
  have hd' := congrArg Complex.re hd
  simp at hd'
  let p : ℍ[ℝ] := ⟨u.a.re, u.a.im, u.b.re, u.b.im⟩
  have hp : ‖p‖ = 1 := by
    have h1 : Quaternion.normSq p = 1 := by
      rw [Quaternion.normSq_def']
      change u.a.re ^ 2 + u.a.im ^ 2 + u.b.re ^ 2 + u.b.im ^ 2 = 1
      linarith
    rw [Quaternion.normSq_eq_norm_mul_self] at h1
    nlinarith [norm_nonneg p]
  refine ⟨⟨p, mem_sphere_zero_iff_norm.2 hp⟩, SL2.ext rfl rfl ?_ ?_⟩
  · rw [hu.2]; apply Complex.ext <;> simp [quat, p]
  · rw [hu.1]; apply Complex.ext <;> simp [quat, p]

end QOU.BraidKnot.SU2PeterWeyl
