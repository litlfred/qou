import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.ConeJacksonLimit.ContinuousBlochD

/-!
# The volume is continuous up to dihedral angle zero: `zpt_ne`

A step of `VolumeContinuity.lean`.

Archimedean step: T3 zpt_ne
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

/-- Points on different edges are different. -/
theorem zpt_ne (h : Signs x) {a b : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) (hb : b.1 ≠ b.2)
    (hab : a ≠ b) (hab' : ¬(b.1 = a.2 ∧ b.2 = a.1)) : idealPt x a ≠ idealPt x b := by
  intro hz
  obtain ⟨w, -, hw⟩ := exists_dual (det4_vert_ne_zero h)
  have ea := edgePt_eq h ha
  have eb := edgePt_eq h hb
  have rb : 0 < height x b := (edgePt_snd_pos h hb).2
  have hu : height x b • edgePt (vert x) (expNeg x) a = height x a • edgePt (vert x) (expNeg x) b := by
    rw [ea, eb, ← hz, smul_smul, smul_smul]
    exact congrArg (· • _) (mul_comm _ _)
  have sa := (expNeg_eq h ha).1
  have hm : ∀ m, height x b * ((if a.1 = m then 1 else 0) + expNeg x a.1 a.2 *
      if a.2 = m then 1 else 0) = height x a * ((if b.1 = m then 1 else 0) + expNeg x b.1 b.2 *
        if b.2 = m then 1 else 0) := by
    intro m
    have := congrArg (lin (w m)) hu
    simpa only [lin_smul, edgePt, lin_add, hw] using this
  have m1 := hm a.1
  have m2 := hm a.2
  rw [if_pos rfl, if_neg ha.symm, mul_zero, add_zero, mul_one] at m1
  rw [if_neg ha, if_pos rfl, zero_add, mul_one] at m2
  by_cases h1 : b.1 = a.1
  · have h2 : b.1 ≠ a.2 := fun h2 => ha (h1.symm.trans h2)
    rw [if_neg h2, zero_add] at m2
    by_cases h3 : b.2 = a.2
    · exact hab (Prod.ext h1.symm h3.symm)
    · rw [if_neg h3, mul_zero, mul_zero] at m2
      exact (mul_pos rb sa).ne' m2
  · rw [if_neg h1, zero_add] at m1
    by_cases h3 : b.2 = a.1
    · have h4 : b.2 ≠ a.2 := fun h4 => ha (h3.symm.trans h4)
      rw [if_neg h4, mul_zero, add_zero, if_neg fun h5 => hab' ⟨h5, h3⟩, mul_zero] at m2
      exact (mul_pos rb sa).ne' m2
    · rw [if_neg h3, mul_zero, mul_zero] at m1
      exact rb.ne' m1

end QOU.HyperbolicVolume.TruncatedTetrahedron
