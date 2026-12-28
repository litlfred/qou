import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithm

/-!
# An analytic function that interpolates `(q; q)_l` at a root of unity

Let `q = exp (2πi/N)` and `Q u = qᵘ`. The products `(q; q)_l = ∏_{j ≤ l} (1 - qʲ)` satisfy `f (l + 1) = f l (1 - q^{l+1})`. This
directory constructs an analytic function `interp N` on the strip `|Re z| < 1` with `interp N 0 = 1` and
`interp N (z + 1) = interp N z (1 - q^{z+1})`.

**Why it exists.** Let `ψ u = d/du log (1 - qᵘ)`, which has period `N`, and let `B s = Σ_{k=1}^N ((k + s - N)/N) ψ (s + k)`. The
shift `s ↦ s + 1` moves each term to the next one, so `B (s + 1) - B s = ψ (s + 1)`. The only pole near `s = 0` is that of `ψ (s + N)`, and its
factor is `s/N`. So `B` is analytic on the strip, and `interp N z = exp ∫₀ᶻ B`.

**Why it is computable.** On the upper half plane `B` has the primitive `upperLog N`, a finite sum of logarithms and dilogarithms, which
tends to `0` at `i∞`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace MathlibExt.CyclicPoch

open QOU.MathlibExt Complex Finset

/-- `qᵘ` for `q = exp (2πi/N)`. -/
noncomputable def Q (N : ℕ) (u : ℂ) : ℂ := cexp (2 * Real.pi * I / N * u)

/-- `ψ u = d/du log (1 - qᵘ)`. -/
noncomputable def psi (N : ℕ) (u : ℂ) : ℂ := -(2 * Real.pi * I / N) * Q N u / (1 - Q N u)

/-- `B s = Σ_{k=1}^N ((k + s - N)/N) ψ (s + k)`, with the removable singularity of the last term at `s = 0` removed. -/
noncomputable def B (N : ℕ) (s : ℂ) : ℂ :=
  ∑ k ∈ range (N - 1), ((k + 1 + s - N) / N) * psi N (s + (k + 1)) - 2 * Real.pi * I / N ^ 2 * Q N s / dslope (fun u => 1 - Q N u) 0 s

/-- The interpolation `exp ∫₀ᶻ B` of `(q; q)_l`. -/
noncomputable def interp (N : ℕ) (z : ℂ) : ℂ := cexp (z * ∫ t in (0 : ℝ)..1, B N (t * z))

/-- A primitive of `((u - N)/N) ψ u` on the upper half plane. -/
noncomputable def tau (N : ℕ) (u : ℂ) : ℂ := (u - N) / N * log (1 - Q N u) + cLiTwo (Q N u) / (2 * Real.pi * I)

/-- The primitive of `B` on the upper half plane that vanishes at `i∞`. -/
noncomputable def upperLog (N : ℕ) (z : ℂ) : ℂ := ∑ k ∈ range N, tau N (z + (k + 1))

end MathlibExt.CyclicPoch
