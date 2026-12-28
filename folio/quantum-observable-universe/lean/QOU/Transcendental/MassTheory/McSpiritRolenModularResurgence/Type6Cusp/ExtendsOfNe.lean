import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelDisc

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 obstruction at a rational cusp: `extends_of_ne`

A step of `Type6Cusp`.

Archimedean step: T2 extends_of_ne
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The obstruction of the Type-6 function extends, for every row `(c, d)` with `c ≠ 0`. -/
theorem extends_of_ne {a b c d : ℤ} (hc : c ≠ 0) (hdet : a * d - b * c = 1) :
    ∃ H : ℂ → ℂ, (∀ z : ℂ, (¬ ∃ r : ℝ, r ≤ 0 ∧ (c * z + d : ℂ) = r) → DifferentiableAt ℂ H z) ∧
      ∀ z : ℂ, 0 < z.im → H z = type6 z - (c * z + d)⁻¹ * type6 ((a * z + b) / (c * z + d)) := by
  rcases lt_or_gt_of_ne hc with hc | hc
  · obtain ⟨H, hH, hHe⟩ := extends_of_pos (-c).toNat a (-b) (-c) d (by omega)
      (by omega) (by linear_combination hdet)
    push_cast at hH hHe
    refine ⟨fun z => conj (H (-conj z)), fun z hz => ?_, fun z hz => ?_⟩
    · have h1 : DifferentiableAt ℂ H (-conj z) := hH _ fun ⟨r, hr, h⟩ => hz ⟨r, hr, by
        have := congrArg conj h
        simpa using this⟩
      have h2 : DifferentiableAt ℂ (fun w => H (-w)) (conj z) := h1.comp (conj z) (by fun_prop)
      have h3 := h2.conj_conj
      rwa [conj_conj] at h3
    · have hz' : 0 < (-conj z).im := by simpa using hz
      simp only
      rw [hHe _ hz', map_sub, conj_type6, map_mul, map_inv₀]
      congr 2
      · simp
      · rw [← conj_type6 ((a * z + b) / (c * z + d))]
        congr 2
        simp only [map_div₀, map_add, map_mul, map_intCast]
        rw [← neg_div]; congr 1 <;> ring
  · exact extends_of_pos c.toNat a b c d hc (by omega) hdet

end QOU.MassTheory.McSpiritRolenModularResurgence
