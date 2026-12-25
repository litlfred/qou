import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm.BlochDZeroPrime

/-!
# The term of a boundary triangle: `iVol_eq_blochD`

A step of `TriangleTerm.lean`.

Archimedean step: T3 iVol_eq_blochD
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

theorem iVol_eq_blochD (u v w : ℂ) :
    iVol ![none, some u, some v, some w] = blochD ((w - u) / (v - u)) := by
  by_cases h : u = v
  · have hd : det4 (liftB ∘ ![none, some u, some v, some w]) = 0 := by
      rw [det4_infty, h]; ring
    rw [iVol, hd, h, sub_self, div_zero, blochD_zero', sign_zero]; simp
  have hn : 0 < Complex.normSq (v - u) := Complex.normSq_pos.2 (sub_ne_zero.2 (Ne.symm h))
  have him : ((w - u) / (v - u)).im * Complex.normSq (v - u) =
      det4 (liftB ∘ ![none, some u, some v, some w]) := by
    rw [det4_infty, Complex.div_im]
    field_simp
    simp only [Complex.sub_re, Complex.sub_im]
    ring
  rw [iVol, vol_idealTet_infty h, ENNReal.toReal_ofReal (abs_nonneg _), ← him, sign_mul,
    sign_pos hn, mul_one]
  rcases lt_trichotomy ((w - u) / (v - u)).im 0 with hi | hi | hi
  · rw [sign_neg hi, abs_of_neg (blochD_neg_of_im_neg hi)]; simp
  · have h0 : blochD ((w - u) / (v - u)) = 0 := by
      have := blochD_conj ((w - u) / (v - u))
      rw [Complex.conj_eq_iff_im.2 hi] at this
      linarith
    rw [h0]; simp
  · rw [sign_pos hi, abs_of_pos (blochD_pos' hi)]; simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
