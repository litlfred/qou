import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma3
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.LobQuarter
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainVolEq

/-!
# Whitehead chains: `tendsto_central_pow`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_central_pow

-- Ref: [vanderveen2008] van der Veen, *Proof of the volume conjecture for Whitehead chains*,
--      AGT 8 (2008) 603–624, arXiv math/0611181: Lemmas 2, 4 and 5
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- Lemma 3 for the powers of the central term: `S̃_N^p √(2N)^p ∼ exp(Vol N/(2π))`, `p = c + d`. -/
theorem tendsto_central_pow (c d : ℕ) :
    Tendsto (fun N : ℕ => Real.exp (chainVol c d * N / (2 * π))
      / (whiteheadTerm N (N / 2) (N / 4) * Real.sqrt (2 * N)) ^ (c + d)) atTop (𝓝 1) := by
  have h := (Real.continuous_exp.tendsto _).comp (lemma_3.const_mul (-((c + d : ℕ) : ℝ)))
  rw [mul_zero, Real.exp_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 4] with N hN
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hs : 0 < whiteheadTerm N (N / 2) (N / 4) := whiteheadTerm_pos (by omega)
  have hq : 0 < Real.sqrt (2 * N) := Real.sqrt_pos.mpr (by positivity)
  rw [Function.comp_apply, ← Real.exp_log (pow_pos (mul_pos hs hq) (c + d)), ← Real.exp_sub,
    Real.log_pow, Real.log_mul hs.ne' hq.ne', Real.log_sqrt (by positivity), chainVol_eq,
    lob_quarter]
  congr 1
  have := Real.pi_ne_zero
  field_simp
  ring

end QOU.Knot.WhiteheadChain
