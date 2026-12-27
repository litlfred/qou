import QOU.Transcendental.HyperbolicVolume.Neumann.RealPart
import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.CLiTwoExtReflection
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtConj

/-!
# The Rogers dilogarithm of the regular ideal tetrahedron

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight`.

Archimedean step: T3 rogers_regular_re
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.MathlibExt QOU.Archimedean
open _root_.DilogReflection

/-- **The real part of the Rogers dilogarithm at `e^{iπ/3}`** is `π²/12`. The conjugate of `z = e^{iπ/3}` is `1 - z`, so the reflection relation gives twice
the real part. -/
theorem rogers_regular_re {z : ℂ} (hz : 0 < z.im) (h1 : star z = 1 - z) : (rogers z).re = Real.pi ^ 2 / 12 := by
  have h2 := cLiTwoExt_conj hz.ne'
  have h3 : z ∈ reflDomain := Or.inl hz.ne'
  have h4 := cLiTwoExt_reflection h3
  have h5 : log (1 - z) = star (log z) := by
    rw [← h1, star_def, log_conj _ fun e => by
      have := (arg_eq_pi_iff.1 e).2
      exact hz.ne' this]
  have h6 : cLiTwoExt (1 - z) = star (cLiTwoExt z) := by rw [← h1]; exact h2
  rw [h5, h6] at h4
  have h7 : star (cLiTwoExt z) + cLiTwoExt z = ((2 * (cLiTwoExt z).re : ℝ) : ℂ) := by rw [star_def, add_comm, add_conj]
  have h8 : log z * star (log z) = ((normSq (log z) : ℝ) : ℂ) := mul_conj _
  have h9 : rogers z = ((normSq (log z) / 2 : ℝ) : ℂ) + cLiTwoExt z := by
    rw [rogers, h5, mul_assoc, h8]; push_cast; ring
  rw [add_comm, h7, h8, show (Real.pi : ℂ) ^ 2 / 6 - (normSq (log z) : ℝ) = ((Real.pi ^ 2 / 6 - normSq (log z) : ℝ) : ℂ) by push_cast; ring] at h4
  have h10 := ofReal_injective h4
  rw [h9, add_re, ofReal_re]
  linarith

end QOU.HyperbolicVolume.Neumann
