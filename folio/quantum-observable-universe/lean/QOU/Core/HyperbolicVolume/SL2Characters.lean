import QOU.Core.HyperbolicVolume.SL2
import MathlibExt.Smearing.RootSubgroup

set_option autoImplicit false

/-!
# `SL₂(ℂ)` has no characters

Every homomorphism from `SL₂(ℂ)` to a commutative monoid is trivial (`map_SL2_eq_one`): the
transvections `(1 b; 0 1)` and `(1 0; b 1)` are root subgroups, scaled by `4` under conjugation by
`diag(2, 1/2)` and its inverse, and they generate the group. So `SL₂(ℂ)` is unimodular.
-/

namespace QOU.HyperbolicVolume

/-- The lower transvection. -/
def Lm (b : ℂ) : SL2 := mkSL 1 0 b 1 (by ring)

theorem mkSL_eq {a b c d : ℂ} (h : a * d - b * c = 1) (hc : c ≠ 0) :
    mkSL a b c d h = Tm ((a - 1) * c⁻¹) * Lm c * Tm ((d - 1) * c⁻¹) := by
  have hi : c * c⁻¹ = 1 := mul_inv_cancel₀ hc
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, Tm, Lm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE]
  · linear_combination (1 - a) * hi
  · linear_combination (-(d - 1) * (a - 1) * c⁻¹ - b) * hi + (-c⁻¹) * h
  · ring
  · linear_combination (1 - d) * hi

theorem map_SL2_eq_one {N : Type*} [CommMonoid N] (χ : SL2 →* N) (g : SL2) : χ g = 1 := by
  have h2 : (2 : ℂ) ≠ 0 := two_ne_zero
  have hi : (2 : ℂ) * 2⁻¹ = 1 := mul_inv_cancel₀ h2
  have hu : IsUnit ((4 : ℂ) - 1) := isUnit_iff_ne_zero.2 (by norm_num)
  have hD : ∀ (l : ℂ) (hl : l ≠ 0), (Dm l hl)⁻¹ = Dm l⁻¹ (inv_ne_zero hl) := fun l hl =>
    inv_eq_of_mul_eq_one_right (by
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Dm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, ent_one, hl])
  have hT : ∀ b, χ (Tm b) = 1 := MathlibExt.Smearing.map_root_eq_one χ Tm (fun x y => by
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Tm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, add_comm]) (h := Dm 2 h2)
    hu fun x => by
      rw [hD]
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Tm, Dm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul]
      ring
  have hL : ∀ b, χ (Lm b) = 1 := MathlibExt.Smearing.map_root_eq_one χ Lm (fun x y => by
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Lm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul])
      (h := Dm 2⁻¹ (inv_ne_zero h2)) hu fun x => by
      rw [hD]
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Lm, Dm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul]
      ring
  have key : ∀ g : SL2, e10 (ent g) ≠ 0 → χ g = 1 := fun g hg => by
    have e : g = mkSL _ _ _ _ (det_SL g) := SL_ext (by rw [ent_mkSL, e00_ofE])
      (by rw [ent_mkSL, e01_ofE]) (by rw [ent_mkSL, e10_ofE]) (by rw [ent_mkSL, e11_ofE])
    rw [e, mkSL_eq _ hg, map_mul, map_mul, hT, hT, hL, one_mul, one_mul]
  by_cases hg : e10 (ent g) = 0
  · have hd := det_SL g
    rw [hg, mul_zero, sub_zero] at hd
    have h1 : χ (g * Lm 1) = 1 := key _ (by
      simp only [ent_mul, Lm, ent_mkSL, e10_mul, e00_ofE, e10_ofE, hg]
      simpa using right_ne_zero_of_mul_eq_one hd)
    rwa [map_mul, hL, mul_one] at h1
  · exact key g hg

end QOU.HyperbolicVolume
