import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Flat.IsBigOOfFlat

/-!
# `hasDerivAt_moebius`

A step of `Flat`.

Archimedean step: T2 hasDerivAt_moebius
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- `γ` maps the upper half-plane to itself, with derivative `(cz + d)⁻²`. -/
theorem hasDerivAt_moebius {γ : SL2Z} {z : ℂ} (hz : z ∈ upperHalf) :
    (γ.c : ℂ) * z + γ.d ≠ 0 ∧ moebius γ z ∈ upperHalf ∧
      HasDerivAt (moebius γ) (((γ.c : ℂ) * z + γ.d) ^ 2)⁻¹ z := by
  have hz' : 0 < z.im := hz
  have hdet : γ.a * γ.d - γ.b * γ.c = 1 := MathlibExt.SLTwoEntries.det_eq γ
  have hd : (γ.c : ℂ) * z + γ.d ≠ 0 := fun h => by
    have h1 := congrArg Complex.im h
    have h2 := congrArg Complex.re h
    simp at h1 h2
    rcases h1 with h1 | h1
    · rw [h1] at h2 hdet; simp at h2; rw [h2] at hdet; simp at hdet
    · exact hz'.ne' h1
  refine ⟨hd, ?_, ?_⟩
  · have hdetR : (γ.a : ℝ) * γ.d - γ.b * γ.c = 1 := by exact_mod_cast hdet
    show 0 < (moebius γ z).im
    have : (moebius γ z).im = z.im / normSq ((γ.c : ℂ) * z + γ.d) := by
      rw [moebius, div_im, ← sub_div]
      congr 1
      simp
      linear_combination z.im * hdetR
    rw [this]
    exact div_pos hz' (normSq_pos.2 hd)
  · have h1 : HasDerivAt (fun z : ℂ => (γ.a : ℂ) * z + γ.b) γ.a z := by
      simpa using ((hasDerivAt_id z).const_mul (γ.a : ℂ)).add_const (γ.b : ℂ)
    have h2 : HasDerivAt (fun z : ℂ => (γ.c : ℂ) * z + γ.d) γ.c z := by
      simpa using ((hasDerivAt_id z).const_mul (γ.c : ℂ)).add_const (γ.d : ℂ)
    have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by exact_mod_cast hdet
    refine (h1.div h2 hd).congr_deriv ?_
    rw [div_eq_mul_inv, show (γ.a : ℂ) * (γ.c * z + γ.d) - (γ.a * z + γ.b) * γ.c = 1 by
      linear_combination h, one_mul]

end QOU.MassTheory.McSpiritRolenModularResurgence
