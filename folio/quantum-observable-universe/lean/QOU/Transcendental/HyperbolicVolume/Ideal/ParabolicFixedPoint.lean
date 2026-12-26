import QOU.Transcendental.HyperbolicVolume.Moebius

set_option autoImplicit false

/-!
# A parabolic element fixes one ideal point

Archimedean step: T3 `existsUnique_smulB_eq_self`
-/

open Complex

namespace QOU.HyperbolicVolume

/-- **A parabolic element of `SL₂(ℂ)`**, one with `tr² = 4` other than `±1`, fixes exactly one point
of `ℂ ∪ {∞}`. The condition `g ≠ ±1` is stated on the entries. -/
theorem existsUnique_smulB_eq_self (g : SL2) (ht : (e00 (ent g) + e11 (ent g)) ^ 2 = 4)
    (hne : ¬ (e01 (ent g) = 0 ∧ e10 (ent g) = 0)) : ∃! b : Option ℂ, smulB g b = b := by
  have hdet := det_SL g
  set a := e00 (ent g)
  set b := e01 (ent g) with hb
  set c := e10 (ent g) with hc
  set d := e11 (ent g)
  have hdisc : (a - d) ^ 2 + 4 * (b * c) = 0 := by linear_combination ht - 4 * hdet
  by_cases h0 : c = 0
  · have had : a = d := by
      rw [h0, mul_zero, mul_zero, add_zero] at hdisc
      exact sub_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hdisc)
    have hb0 : b ≠ 0 := fun h => hne ⟨h, h0⟩
    have hd0 : d ≠ 0 := by
      rintro h; rw [had, h, h0] at hdet; simp at hdet
    refine ⟨none, (smulB_none g).trans (if_pos h0), fun y hy => ?_⟩
    have hy : smulB g y = y := hy
    cases y with
    | none => rfl
    | some z =>
      exfalso
      rw [smulB_some, ← hc, h0, zero_mul, zero_add, if_neg hd0, Option.some_inj,
        div_eq_iff hd0] at hy
      apply hb0
      have : a * z + b = z * d := hy
      rw [had] at this
      linear_combination this
  · have hz : ∀ z : ℂ, smulB g (some z) = some z ↔ 2 * c * z = a - d := by
      intro z
      rw [smulB_some, ← hc]
      constructor
      · intro h
        split_ifs at h with h1
        rw [Option.some_inj, div_eq_iff h1] at h
        have h2 : a * z + b = z * (c * z + d) := h
        have h3 : (2 * c * z - (a - d)) ^ 2 = 0 := by linear_combination hdisc - 4 * c * h2
        exact sub_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h3)
      · intro h
        have h1 : c * z + d ≠ 0 := by
          intro h1
          have : (a + d) = 0 := by linear_combination 2 * h1 - h
          rw [this] at ht; norm_num at ht
        rw [if_neg h1, Option.some_inj, div_eq_iff h1]
        show a * z + b = z * (c * z + d)
        have h4 : 4 * c * (a * z + b - z * (c * z + d)) = 0 := by
          linear_combination hdisc - (2 * c * z - (a - d)) * h
        have := (mul_eq_zero.1 h4).resolve_left (mul_ne_zero (by norm_num) h0)
        exact sub_eq_zero.1 this
    refine ⟨some ((a - d) / (2 * c)), (hz _).2 (by field_simp), fun y hy => ?_⟩
    have hy : smulB g y = y := hy
    cases y with
    | none => exact absurd hy (by rw [smulB_none, if_neg h0]; simp)
    | some z =>
      rw [Option.some_inj, eq_div_iff (mul_ne_zero two_ne_zero h0)]
      linear_combination (hz z).1 hy

end QOU.HyperbolicVolume
