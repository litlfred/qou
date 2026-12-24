import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.TwoPiMulReOfDivTwoPiI
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Transcendental.MathlibExt.ExponentialGrowthRate
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Core.FiveTwoFormalGaussian
import QOU.MassTheory.FiveTwoOhtsukiAlgebra

/-!
# `FiveTwoOhtsukiBridge`, step 8 of 15: `two_pi_re_zeta_eq_three_blochWigner`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_pi_re_zeta_eq_three_blochWigner
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **(B), in the form the bridge consumes.** `2π·Re ζ = 3·D(y₀)` when `ζ` is
Ohtsuki's `ζ` — i.e. the `hzeta` hypothesis of `volume_conjecture_five_two`,
discharged.

`hζ` is not an extra assumption about the world: it is the *definition* of `ζ`
in Ohtsuki's Theorem 1.1, transcribed. What used to be an unproved identity
between two independently-named quantities is now a substitution. -/
theorem two_pi_re_zeta_eq_three_blochWigner
    (Li₂ : ℂ → ℂ) (y ζ : ℂ) (hy : IsOhtsukiShape y)
    (hbw : IsKummerAtOhtsukiArgs Li₂ y)
    (hone : (Li₂ 1).im = 0)
    (hζ : ζ = ohtsukiSum Li₂ y / (2 * (Real.pi : ℂ) * Complex.I)) :
    2 * Real.pi * ζ.re = 3 * BlochWigner_lob y := by
  rw [two_pi_mul_re_of_div_two_pi_I hζ]
  exact ohtsuki_sum_im_eq_three_blochWigner Li₂ y hy hbw hone

/-! ### (D) — the corpus already has the geometric input, at the *conjugate*
shape

`BlochWignerLobachevsky.FiveTwoTriangulation` states `Vol(5₂) = 3·D(y₊)` where
`y₊` is the upper-half-plane root of the **saddle** cubic `y³ − 2y² + 3y − 1`.
Ohtsuki's `y₀` is a root of the **reciprocal** cubic `y³ − 3y² + 2y − 1`. These
are not the same number and the file must not pretend they are:

```
y₀ = 0.3376410213… + 0.5622795120…i        y₊ = 0.7849201454… + 1.3071412786…i
y₊ = conj (1/y₀)
```

`inv_root_of_ohtsuki_cubic` is the algebraic half of that reconciliation and was
already here; the conjugation half is `BlochWigner_lob_conj` in
`BlochWignerSymmetry.lean`. Composed, `D(y₊) = D(y₀)` — so the corpus's own
geometric axiom discharges `hvol` purely from the exact reciprocal-conjugate
identity `y₊ = conj(1 / y₀)` between the two integer cubics. -/

/-! ## (A) — the one assumed input, and (C) — what it gives

Compare what it replaces. "VC holds for `5₂`" is a conjecture. This is a
published quantitative estimate with a named author and a page number — still
assumed, but assumed at the smallest surface that does the job. -/

/-- **(A), the shrunk axiom** — the leading (`d = 0`) asymptotic relation of Ohtsuki's Theorem 1.1.

Deliberately carries no instance (AGENTS.md §3b-tax): the honest representation
of an input this corpus has not proved. -/
class OhtsukiAsymptotic (kashaev : ℕ → ℂ) (y ζ ω : ℂ) : Prop where
  /-- `y` is the root of `(y−1)³ = y` in the upper half plane. -/
  shape : IsOhtsukiShape y
  /-- `ω` is Ohtsuki's explicit prefactor `e^{iπ/4}·((y−1)/(2y+1))^{1/2}`,
  stated through its square so that no branch has to be chosen — and so that
  `ω ≠ 0` becomes derivable rather than assumed. -/
  omega_sq : ω ^ 2 = ohtsukiOmegaSq y
  /-- `⟨5₂⟩_N / (e^{Nζ}·N^{3/2}·ω) → 1`. This is the only analytic content.

  `N^{3/2}` is written as a *real* power cast into `ℂ`, not as `Complex.cpow`.
  That is the faithful reading — Ohtsuki's `N^{3/2}` is a positive real, and
  `cpow` would drag in a branch choice he does not make — and it is also what
  lets `Real.log_rpow` reach it in the proof of (C). -/
  ratio_tendsto_one :
    Filter.Tendsto
      (fun N : ℕ =>
        kashaev N / (Complex.exp (N * ζ) * (((N : ℝ) ^ (3 / 2 : ℝ) : ℝ) : ℂ) * ω))
      Filter.atTop (nhds 1)


end QOU.Archimedean.FiveTwoOhtsukiBridge
