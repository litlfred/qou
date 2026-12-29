import QOU.Transcendental.MathlibExt.IdealTetrahedron.PtSmul

/-!
# The volume integral of an ideal tetrahedron

The limit at four different lines of the plane inherits the five-term relation and the signs, and it
depends only on the lines.

Archimedean step: T3 `MathlibExt.GeneralLinear.idealIntegral_scale`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The integral depends only on the first three lines, not on the vectors. -/
theorem idealIntegral_scale {a b c e : Fin 2 → ℂ} (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0)
    (h₃ : area a e ≠ 0) (h₄ : area b c ≠ 0) (h₅ : area b e ≠ 0) (h₆ : area c e ≠ 0) {l m k : ℂ} (hl : l ≠ 0) (hm : m ≠ 0)
    (hk : k ≠ 0) : idealIntegral (l • a) (m • b) (k • c) e = idealIntegral a b c e := by
  have n₁ {x y : Fin 2 → ℂ} {l m : ℂ} (hl : l ≠ 0) (hm : m ≠ 0) (h : area x y ≠ 0) : area (l • x) (m • y) ≠ 0 := by
    rw [area_smul_left, area_smul_right]; exact mul_ne_zero hl (mul_ne_zero hm h)
  have n₂ {x y : Fin 2 → ℂ} {l : ℂ} (hl : l ≠ 0) (h : area x y ≠ 0) : area (l • x) y ≠ 0 := by
    rw [area_smul_left]; exact mul_ne_zero hl h
  refine tendsto_nhds_unique (tendsto_idealIntegral (n₁ hl hm h₁) (n₁ hl hk h₂) (n₂ hl h₃) (n₁ hm hk h₄) (n₂ hm h₅) (n₂ hk h₆))
    ((tendsto_idealIntegral h₁ h₂ h₃ h₄ h₅ h₆).congr fun n => ?_)
  obtain ⟨a', ha⟩ := exists_pt (ne_zero_left h₁) n
  obtain ⟨b', hb⟩ := exists_pt (ne_zero_left h₄) n
  obtain ⟨c', hc⟩ := exists_pt (ne_zero_left h₆) n
  obtain ⟨e', he⟩ := exists_pt (ne_zero_right h₆) n
  obtain ⟨a'', ha'⟩ := exists_pt (smul_ne_zero hl (ne_zero_left h₁)) n
  obtain ⟨b'', hb'⟩ := exists_pt (smul_ne_zero hm (ne_zero_left h₄)) n
  obtain ⟨c'', hc'⟩ := exists_pt (smul_ne_zero hk (ne_zero_left h₆)) n
  rw [← ha, ← hb, ← hc, ← he, ← ha', ← hb', ← hc']
  rw [tetraIntegral_scale₀ (ha'.trans ((pt_smul l a n).trans (congrArg _ ha.symm))),
    tetraIntegral_scale₁ (hb'.trans ((pt_smul m b n).trans (congrArg _ hb.symm))),
    tetraIntegral_scale₂ (hc'.trans ((pt_smul k c n).trans (congrArg _ hc.symm)))]

end MathlibExt.GeneralLinear
