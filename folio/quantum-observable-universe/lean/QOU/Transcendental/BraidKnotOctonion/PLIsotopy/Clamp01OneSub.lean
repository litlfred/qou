import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 1 of 10: `clamp01_one_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 clamp01_one_sub
-/

set_option autoImplicit false

/-!
# PL ambient isotopy of polygonal links (issue #8902, stage 2, part 8)

Owner ruling 2026-11-21 ("Both"): after the topological version, PL isotopy and the proof that
the two agree. This file defines the PL version over `ℝ`, consuming the ordered-field `IsPL ℝ`
closure from `BraidKnotOctonion/PLMaps.lean` and `IsPL.of_leftInverse` from
`QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The clamp of `ℝ` onto the unit interval. -/
noncomputable abbrev clamp01 (t : ℝ) : unitInterval := projIcc 0 1 zero_le_one t

lemma clamp01_one_sub (t : ℝ) : clamp01 (1 - t) = unitInterval.symm (clamp01 t) := by
  apply Subtype.ext
  simp only [clamp01, unitInterval.coe_symm_eq, coe_projIcc]
  rcases le_total t 0 with h | h
  · rw [min_eq_right (by linarith : t ≤ 1), max_eq_left h,
      min_eq_left (by linarith : (1:ℝ) ≤ 1 - t), max_eq_right zero_le_one]
    ring
  rcases le_total t 1 with h' | h'
  · rw [min_eq_right h', max_eq_right h, min_eq_right (by linarith : 1 - t ≤ 1),
      max_eq_right (by linarith : (0:ℝ) ≤ 1 - t)]
  · rw [min_eq_left h', max_eq_right zero_le_one, min_eq_right (by linarith : 1 - t ≤ 1),
      max_eq_left (by linarith : 1 - t ≤ 0)]
    ring
end QOU.MathlibExt.PL
