import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra`: `whiteheadLinkPhase_decomp`. Statement and proof unchanged. -/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **L4-4 — the Fresnel-phase decomposition (sorry-free, exact).**  The
    scaffold's phase `χ_{N,n}^{−1}` factors as the pure Gaussian quadratic
    `exp(−n′²πi/(2N))` times the constant `e^{+Nπi/8}` times the linear
    `exp(−nπi/(2N))` — vdV Step 3, inverted to the scaffold convention. -/
theorem whiteheadLinkPhase_decomp {N n : ℕ} (hN : 0 < N) :
    whiteheadLinkPhase N n
      = Complex.exp
          (((-(((n:ℝ) - (N:ℝ) / 2) ^ 2 * π / (2 * N)) : ℝ) : ℂ) * Complex.I)
        * Complex.exp (((((N:ℝ) * π / 8 : ℝ)) : ℂ) * Complex.I)
        * Complex.exp (((-((n:ℝ) * π / (2 * N)) : ℝ) : ℂ) * Complex.I) := by
  unfold whiteheadLinkPhase
  rw [← Complex.exp_add, ← Complex.exp_add, ← add_mul, ← add_mul]
  congr 1
  have h := whiteheadLinkPhase_arg_decomp (N := N) (n := n) hN
  have hc : ((-((n:ℝ) * ((n:ℝ) + 1 - (N:ℝ)) * π / (2 * N)) : ℝ) : ℂ)
      = ((-(((n:ℝ) - (N:ℝ) / 2) ^ 2 * π / (2 * N)) : ℝ) : ℂ)
        + ((((N:ℝ) * π / 8 : ℝ)) : ℂ)
        + ((-((n:ℝ) * π / (2 * N)) : ℝ) : ℂ) := by
    rw [← Complex.ofReal_add, ← Complex.ofReal_add]
    exact_mod_cast h
  rw [hc]

end QOU.Knot.FigureEightVolume
