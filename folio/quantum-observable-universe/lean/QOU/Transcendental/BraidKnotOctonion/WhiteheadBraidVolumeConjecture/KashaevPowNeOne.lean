import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.TendstoVdvWhiteheadLinkJones
import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# `WhiteheadBraidVolumeConjecture`, step 3 of 7: `kashaev_pow_ne_one`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 kashaev_pow_ne_one
-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-- The Kashaev point `s₀ = e^{πi/N}` satisfies `s₀^{2i} ≠ 1` for `1 ≤ i < N`. -/
theorem kashaev_pow_ne_one {N i : ℕ} (hi1 : 1 ≤ i) (hiN : i < N) :
    1 - Complex.exp (((Real.pi / N : ℝ) : ℂ) * I) ^ (2 * (i : ℤ)) ≠ 0 := by
  intro h
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  rw [← Complex.exp_int_mul, sub_eq_zero, eq_comm, Complex.exp_eq_one_iff] at h
  obtain ⟨n, hn⟩ := h
  have him := congrArg Complex.im hn
  simp at him
  -- `2 i π / N = 2 π n`, so `i = n N`
  have hre : (i : ℝ) = n * N := by
    field_simp at him
    nlinarith [Real.pi_pos]
  have hz : (i : ℤ) = n * N := by exact_mod_cast hre
  have hi1' : (1 : ℤ) ≤ i := by exact_mod_cast hi1
  have hiN' : (i : ℤ) < N := by exact_mod_cast hiN
  rcases le_or_gt n 0 with hn0 | hn0
  · nlinarith
  · nlinarith
end QOU.Knot.FigureEightVolume
