import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.ExistsPtAct

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 5 of 12: `idealIntegral_act`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.idealIntegral_act`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The ideal integral is invariant under the units. -/
theorem idealIntegral_act (g : Planeˣ) (hg : area (colVec (g : Plane) 0) (colVec (g : Plane) 1) ≠ 0) {a b c e : Fin 2 → ℂ} (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0)
    (h₃ : area a e ≠ 0) (h₄ : area b c ≠ 0) (h₅ : area b e ≠ 0) (h₆ : area c e ≠ 0) :
    idealIntegral (mulColumn g a) (mulColumn g b) (mulColumn g c) (mulColumn g e) = idealIntegral a b c e := by
  have m {x y : Fin 2 → ℂ} (h : area x y ≠ 0) : area (mulColumn g x) (mulColumn g y) ≠ 0 := by
    rw [area_mulColumn]; exact mul_ne_zero hg h
  refine tendsto_nhds_unique (tendsto_tetraIntegral (mulColumn g (perpVec a)) (mulColumn g (perpVec b)) (mulColumn g (perpVec c)) (mulColumn g (perpVec e))
    (m h₁) (m h₂) (m h₃) (m h₄) (m h₅) (m h₆)) ((tendsto_idealIntegral h₁ h₂ h₃ h₄ h₅ h₆).congr fun n => ?_)
  obtain ⟨a', ha, ha'⟩ := exists_pt_act (ne_zero_left h₁) g n
  obtain ⟨b', hb, hb'⟩ := exists_pt_act (ne_zero_left h₄) g n
  obtain ⟨c', hc, hc'⟩ := exists_pt_act (ne_zero_left h₆) g n
  obtain ⟨e', he, he'⟩ := exists_pt_act (ne_zero_right h₆) g n
  rw [← ha, ← hb, ← hc, ← he, ← ha', ← hb', ← hc', ← he']
  exact (tetraIntegral_smul g a' b' c' e').symm

end MathlibExt.GeneralLinear
