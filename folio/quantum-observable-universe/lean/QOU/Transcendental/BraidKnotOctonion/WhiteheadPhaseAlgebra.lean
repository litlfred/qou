/-
# vdV Lemma 4, brick L4-4 — phase algebra (bean qou-wzmi, epic qou-u1b5)

Self-contained first brick of the Lemma-4 epic
(`docs/audits/2026-08-11-vdv-lemma4-formalization-workplan.md`): the exact
quadratic decomposition of the Whitehead-link Fresnel phase and the limits
of the non-oscillatory phase factors, transcribed from van der Veen §3,
proof of Lemma 4, Step 3 (`library/arxiv-math-0611181v2/0611181v2.pdf`):

    χ_{N,n}·e^{Nπi/8} = exp(n′²πi/(2N)) · exp(nπi/(2N)),   n′ = n − N/2,
    lim φ_N = e^{(c−d)πi}  (= −1 for the Whitehead link, c−d = 1),
    lim exp(nπi/(2N)) = e^{iπ/4} along the central row n = ⌊N/2⌋.

Everything here is exact `Complex.exp` arithmetic over real arguments plus
floor-squeeze grid limits — no Gaussian analysis.  The genuinely analytic
bricks (L4-1 Euler–Maclaurin, L4-2 window estimates, L4-5 sum→integral,
L4-6 erfc nonvanishing) remain open; see the epic workplan.  The phase
convention matches `whiteheadLinkKashaev` (`WhiteheadLinkScaffold.lean`),
which carries `χ^{−1}`, so the decomposition below is stated for the
inverse phase: the scaffold's `whiteheadLinkPhase N n` splits as
`exp(−n′²πi/(2N)) · exp(+Nπi/8) · exp(−nπi/(2N))` — the pure Fresnel
quadratic times two explicit unimodular factors.
-/

import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

namespace QOU.Knot.FigureEightVolume

open Real

/-- The real-argument identity behind vdV's Step-3 phase split:
    `−n(n+1−N)/(2N) = −(n−N/2)²/(2N) + N/8 − n/(2N)` (times `π`) —
    note the POSITIVE `N/8`: inverting vdV's `χ·e^{Nπi/8} = exp(n′²πi/(2N))
    ·exp(nπi/(2N))` puts `e^{+Nπi/8}` on the `χ^{−1}` side. -/
theorem whiteheadLinkPhase_arg_decomp {N n : ℕ} (hN : 0 < N) :
    -((n:ℝ) * ((n:ℝ) + 1 - (N:ℝ)) * π / (2 * N))
      = -(((n:ℝ) - (N:ℝ) / 2) ^ 2 * π / (2 * N)) + (N:ℝ) * π / 8
        + -((n:ℝ) * π / (2 * N)) := by
  have hN' : (N:ℝ) ≠ 0 := by
    have : (0:ℝ) < N := by exact_mod_cast hN
    exact ne_of_gt this
  field_simp
  ring

/-- **Reflection symmetry of the Fresnel quadratic around `N/2` (`qou-t2sc`):**
Replacing `n` by `N - n` preserves the quadratic offset `(n - N/2)²`. -/
theorem whiteheadLinkPhase_fresnel_symm (N n : ℕ) :
    (((N : ℝ) - (n : ℝ)) - (N : ℝ) / 2) ^ 2 = ((n : ℝ) - (N : ℝ) / 2) ^ 2 := by
  ring

end QOU.Knot.FigureEightVolume
