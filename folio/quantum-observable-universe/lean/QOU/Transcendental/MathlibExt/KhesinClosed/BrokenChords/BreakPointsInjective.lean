import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords.AeDisjointBrokenChordProd

/-!
# Broken chords with independent break points are disjoint: `breakPoints_injective`

One step towards `ae_disjoint_brokenChord`; see `BrokenChords.lean`.

Archimedean step: T2 breakPoints_injective
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- The two break points `(a + s b, a + s' b)`, as a function of `(a, b)`. -/
noncomputable def breakPoints (s s' : ℝ) : (R3 × R3) →ₗ[ℝ] R3 × R3 :=
  (LinearMap.fst ℝ R3 R3 + s • LinearMap.snd ℝ R3 R3).prod
    (LinearMap.fst ℝ R3 R3 + s' • LinearMap.snd ℝ R3 R3)

lemma breakPoints_injective {s s' : ℝ} (h : s ≠ s') : Function.Injective (breakPoints s s') := by
  rw [injective_iff_map_eq_zero]
  rintro ⟨a, b⟩ e
  have e1 : a + s • b = 0 := congrArg Prod.fst e
  have e2 : a + s' • b = 0 := congrArg Prod.snd e
  have e3 : (s - s') • b = 0 := by
    rw [sub_smul, ← add_sub_add_left_eq_sub _ _ a, e1, e2, sub_zero]
  have hb : b = 0 := (smul_eq_zero.1 e3).resolve_left (sub_ne_zero.2 h)
  subst hb
  simpa using e1

end MathlibExt.KhesinClosed
