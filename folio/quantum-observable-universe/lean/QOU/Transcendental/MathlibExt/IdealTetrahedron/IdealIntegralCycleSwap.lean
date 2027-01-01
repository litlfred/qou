import QOU.Transcendental.MathlibExt.IdealTetrahedron.IdealIntegralSwap

/-!
# The volume integral of an ideal tetrahedron, step 9 of 14: `idealIntegral_cycle_swap`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.idealIntegral_cycle_swap`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Exchanging the second and the last line changes the sign. -/
theorem idealIntegral_cycle_swap {a b c e : Fin 2 → ℂ} (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0)
    (h₃ : area a e ≠ 0) (h₄ : area b c ≠ 0) (h₅ : area b e ≠ 0) (h₆ : area c e ≠ 0) : idealIntegral a e c b = -idealIntegral a b c e := by
  refine tendsto_nhds_unique (tendsto_idealIntegral h₃ h₂ h₁ (by rw [area_symm]; exact neg_ne_zero.2 h₆)
    (by rw [area_symm]; exact neg_ne_zero.2 h₅) (by rw [area_symm]; exact neg_ne_zero.2 h₄))
    ((tendsto_idealIntegral h₁ h₂ h₃ h₄ h₅ h₆).neg.congr fun n => ?_)
  obtain ⟨a', ha⟩ := exists_pt (ne_zero_left h₁) n
  obtain ⟨b', hb⟩ := exists_pt (ne_zero_left h₄) n
  obtain ⟨c', hc⟩ := exists_pt (ne_zero_left h₆) n
  obtain ⟨e', he⟩ := exists_pt (ne_zero_right h₆) n
  rw [← ha, ← hb, ← hc, ← he]
  exact (tetraIntegral_cycle_swap a' b' c' e').symm

end MathlibExt.GeneralLinear
