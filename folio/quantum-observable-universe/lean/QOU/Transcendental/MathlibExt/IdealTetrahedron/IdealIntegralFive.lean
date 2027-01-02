import QOU.Transcendental.MathlibExt.IdealTetrahedron.TendstoIdealIntegral

/-!
# The volume integral of an ideal tetrahedron, step 7 of 14: `idealIntegral_five`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.idealIntegral_five`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The five-term relation for ideal tetrahedra. -/
theorem idealIntegral_five {a b c e f : Fin 2 → ℂ} (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0) (h₃ : area a e ≠ 0) (h₄ : area a f ≠ 0)
    (h₅ : area b c ≠ 0) (h₆ : area b e ≠ 0) (h₇ : area b f ≠ 0) (h₈ : area c e ≠ 0) (h₉ : area c f ≠ 0)
    (h₀ : area e f ≠ 0) : idealIntegral b c e f - idealIntegral a c e f + idealIntegral a b e f - idealIntegral a b c f + idealIntegral a b c e = 0 := by
  have T := ((((tendsto_idealIntegral h₅ h₆ h₇ h₈ h₉ h₀).sub (tendsto_idealIntegral h₂ h₃ h₄ h₈ h₉ h₀)).add
    (tendsto_idealIntegral h₁ h₃ h₄ h₆ h₇ h₀)).sub (tendsto_idealIntegral h₁ h₂ h₄ h₅ h₇ h₉)).add (tendsto_idealIntegral h₁ h₂ h₃ h₅ h₆ h₈)
  refine tendsto_nhds_unique T (tendsto_const_nhds.congr fun n => ?_)
  obtain ⟨a', ha⟩ := exists_pt (ne_zero_left h₁) n
  obtain ⟨b', hb⟩ := exists_pt (ne_zero_left h₅) n
  obtain ⟨c', hc⟩ := exists_pt (ne_zero_left h₈) n
  obtain ⟨e', he⟩ := exists_pt (ne_zero_left h₀) n
  obtain ⟨f', hf⟩ := exists_pt (ne_zero_right h₀) n
  rw [← ha, ← hb, ← hc, ← he, ← hf]
  exact (tetraIntegral_five a' b' c' e' f').symm

end MathlibExt.GeneralLinear
