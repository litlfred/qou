import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.DifferentiableAtType6

/-!
# The Type-6 function is a holomorphic quantum modular form

The period function of `z ↦ -1/z` is holomorphic on `ℂ ∖ (-∞, 0]`, by Voronoi's formula. The other
elements of `SL₂(ℤ)` follow by the Euclidean algorithm.

Archimedean step: T2 type6_isHolQMF
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

/-- **Clause (c), quantum modularity.** -/
theorem type6_isHolQMF : IsHolQMF type6 1 Set.univ (fun _ => 1) := by
  refine ⟨fun z hz => (differentiableAt_type6 hz).differentiableWithinAt, fun γ _ => ?_⟩
  have hdet : γ.a * γ.d - γ.b * γ.c = 1 := MathlibExt.SLTwoEntries.det_eq γ
  simp only [cpow_neg_one, one_mul, moebius]
  rcases lt_trichotomy γ.c 0 with hc | hc | hc
  · obtain ⟨H, hH, hHe⟩ := extends_of_pos (-γ.c).toNat γ.a (-γ.b) (-γ.c) γ.d (by omega)
      (by omega) (by linear_combination hdet)
    push_cast at hH hHe
    refine ⟨fun z => conj (H (-conj z)), fun z hz => ?_, fun z hz => ?_⟩
    · have h1 : DifferentiableAt ℂ H (-conj z) := hH _ fun ⟨r, hr, h⟩ => hz ⟨r, hr, by
        have := congrArg conj h
        simpa using this⟩
      have h2 : DifferentiableAt ℂ (fun w => H (-w)) (conj z) := h1.comp (conj z) (by fun_prop)
      have h3 := h2.conj_conj
      rw [conj_conj] at h3
      exact h3.differentiableWithinAt
    · have hz' : 0 < (-conj z).im := by simpa using (show 0 < z.im from hz)
      simp only
      rw [hHe _ hz', map_sub, conj_type6, map_mul, map_inv₀]
      congr 2
      · simp
      · rw [← conj_type6 ((γ.a * z + γ.b) / (γ.c * z + γ.d))]
        congr 2
        simp only [map_div₀, map_add, map_mul, map_intCast]
        rw [← neg_div]; congr 1 <;> ring
  · rw [hc, mul_zero, sub_zero] at hdet
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hdet with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · refine ⟨fun _ => 0, differentiableOn_const _, fun z _ => ?_⟩
      rw [hc, h1, h2]; simp [type6_add_int]
    · refine ⟨_, fun z hz => absurd ⟨-1, by norm_num, ?_⟩ hz, fun z _ => rfl⟩
      rw [hc, h2]; simp
  · obtain ⟨H, hH, hHe⟩ := extends_of_pos γ.c.toNat γ.a γ.b γ.c γ.d hc (by omega) hdet
    exact ⟨H, fun z hz => (hH z hz).differentiableWithinAt, hHe⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
