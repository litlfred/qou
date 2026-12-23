import QOU.Core.HyperbolicVolume.SL2
import MathlibExt.Smearing.RootSubgroup
import Mathlib.RingTheory.LocalRing.Basic

set_option autoImplicit false

/-!
# `SL₂` of a local ring has no characters

Let `R` be a local ring with a unit `u` such that `u² - 1` is a unit, for example a field with more than
three elements. Then every homomorphism from `SL₂(R)` to a commutative monoid is trivial
(`map_SLtwo_eq_one`): the transvections `(1 b; 0 1)` and `(1 0; b 1)` are root subgroups, scaled by `u²`
under conjugation by `diag(u, u⁻¹)` and its inverse, and they generate the group. So `SL₂(ℂ)` is unimodular.
-/

namespace QOU.HyperbolicVolume

variable {R : Type*} [CommRing R]

/-- The lower transvection. -/
def Lm (b : R) : SLtwo R := mkSL 1 0 b 1 (by ring)

theorem mkSL_eq {a b c d : R} (h : a * d - b * c = 1) {c' : R} (hi : c * c' = 1) :
    mkSL a b c d h = Tm ((a - 1) * c') * Lm c * Tm ((d - 1) * c') := by
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, Tm, Lm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE]
  · linear_combination (1 - a) * hi
  · linear_combination (-(d - 1) * (a - 1) * c' - b) * hi + (-c') * h
  · ring
  · linear_combination (1 - d) * hi

theorem map_SLtwo_eq_one [IsLocalRing R] (u : Rˣ) (hu : IsUnit ((u : R) ^ 2 - 1)) {N : Type*}
    [CommMonoid N] (χ : SLtwo R →* N) (g : SLtwo R) : χ g = 1 := by
  have hi : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  have hD : ∀ v : Rˣ, (DmU v)⁻¹ = DmU v⁻¹ := fun v => inv_eq_of_mul_eq_one_right (by
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp [ent_mul, DmU, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, ent_one])
  have hT : ∀ b, χ (Tm b) = 1 := MathlibExt.Smearing.map_root_eq_one χ Tm (fun x y => by
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Tm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, add_comm]) (h := DmU u)
    hu fun x => by
      rw [hD]
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Tm, DmU, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul]
      ring
  have hL : ∀ b, χ (Lm b) = 1 := MathlibExt.Smearing.map_root_eq_one χ Lm (fun x y => by
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Lm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul])
      (h := DmU u⁻¹) hu fun x => by
      rw [hD]
      refine SL_ext ?_ ?_ ?_ ?_ <;>
        simp [ent_mul, Lm, DmU, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul]
      ring
  have key : ∀ g : SLtwo R, IsUnit (e10 (ent g)) → χ g = 1 := fun g hg => by
    obtain ⟨c', hc⟩ := hg.exists_right_inv
    have e : g = mkSL _ _ _ _ (det_SL g) := SL_ext rfl rfl rfl rfl
    rw [e, mkSL_eq _ hc, map_mul, map_mul, hT, hT, hL, one_mul, one_mul]
  by_cases hg : IsUnit (e10 (ent g))
  · exact key g hg
  · -- then `e11` is a unit, and so is the lower left entry of `g · Lm 1`
    have h1 : χ (g * Lm 1) = 1 := key _ (by
      have hd := det_SL g
      have h0 : IsUnit (e00 (ent g) * e11 (ent g)) := by
        by_contra h
        have := IsLocalRing.nonunits_add h
          (mul_mem_nonunits_right (a := -e01 (ent g)) (show e10 (ent g) ∈ nonunits R from hg))
        exact this (by rw [neg_mul, ← sub_eq_add_neg, hd]; exact isUnit_one)
      have h11 : IsUnit (e11 (ent g)) := isUnit_of_mul_isUnit_right h0
      by_contra h
      have := IsLocalRing.nonunits_add h
        (mul_mem_nonunits_right (a := -1) (show e10 (ent g) ∈ nonunits R from hg))
      refine this ?_
      simp only [ent_mul, Lm, ent_mkSL, e10_mul, e00_ofE, e10_ofE]
      convert h11 using 1
      ring)
    rwa [map_mul, hL, mul_one] at h1

end QOU.HyperbolicVolume
