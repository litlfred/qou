/-
  Kummer's identity on the unit circle: `D(e^{iθ}) = Cl₂(θ)`.

  Bean `qou-kmmr`, first increment.

  ═══ CONTEXT ═══

  `QOU/Archimedean/BlochWignerLobachevsky.lean` *defines*

      BlochWigner_lob z := Λ(arg z) + Λ(arg(1/(1−z))) + Λ(arg(1 − 1/z))

  and correctly **forbids** transporting dilogarithm facts onto that symbol,
  because the identity relating it to `Im Li₂(z) + log|z|·arg(1−z)` — Kummer's
  identity — is a theorem the corpus has not proved.

  ═══ WHAT THIS FILE PROVES ═══

  Kummer **on the unit circle**, which is where it collapses to something
  elementary.  For `θ ∈ (0, π)` the three tetrahedron angles of `z = e^{iθ}` are

      (θ, (π−θ)/2, (π−θ)/2)

  — an *isosceles* ideal tetrahedron — so the Λ-sum is `Λ(θ) + 2Λ((π−θ)/2)`, and
  that equals `Cl₂(θ)` by the Clausen duplication formula the corpus already has
  (`Cl_2_duplication`).  Since `log|z| = 0` on the unit circle, the dilogarithm
  side of Kummer reduces to `Im Li₂(e^{iθ})`, classically `Cl₂(θ)`.

  So on `|z| = 1`, **Kummer's identity is exactly Clausen duplication**.  That is
  the content of this file, and it is why the unit circle is the cheap case.

  ═══ WHAT IS NOT PROVED ═══

  * **General `z`.**  Off the unit circle the angles are no longer isosceles and
    `log|z| ≠ 0`; the identity genuinely needs a two-variable argument
    (`dD = log|z| d arg(1−z) − log|1−z| d arg z` against
    `dΛ(θ) = −log|2 sin θ| dθ`).  Nothing here does that.  **The 5₂ shape
    `y₁` has `|y₁| = 1.5236 ≠ 1`, so this file does not reach `Vol(5₂)`.**
  * ~~`Im Li₂(e^{iθ}) = Cl₂(θ)` for the corpus's `cLiTwoExt`.~~  **Done** —
    `QOU/Knot/KummerDilogHalf.lean` (`im_cLiTwoExt_exp`), which combines with
    `blochWigner_lob_exp` below into `kummer_unit_circle`: the two halves of
    Kummer now meet on `|z| = 1`.  This file still proves only the Λ-side, and
    still states its own conclusion in terms of `Cl₂` alone — that separation is
    deliberate, not stale.

  So what is delivered is the **geometric** side on `|z| = 1`, stated in terms of
  `Cl₂` alone, with no dilogarithm claim.


  ═══ ⚠ NAMING: THIS IS NOT THE CORPUS'S OTHER KUMMER ═══

  "Kummer" appears in QOU in **two unrelated senses**, both after Ernst Kummer,
  and a grep for the name will mix them:

  1. **Kummer's identity** (Lewin, *Polylogarithms*, p. 121 eq. (5.5)) — the
     dilogarithm identity relating the Λ-sum to `Im Li₂(z) + log|z|·arg(1−z)`.
     That is this file, and the `QOU.Knot.Kummer` namespace.
  2. **The Kummer sequence / filtration / tower** — `1 → μₙ → 𝔾ₘ → 𝔾ₘ → 1` and
     the obstruction classes `κₙ ∈ H²(𝒮, ℬ)` of the Yekutieli lifting tower
     (`lifting-and-descent/`, `stochastic-mechanics/`, `conj:q-gl-kummer-filtration`,
     `conj:ns-kummer-specialisation`, `rem:hochschild-kummer-connection`). The
     "**central element**" language belongs to *that* story — the crossed-module
     boundary `∂ : 𝒪_M^× → SU_{qₙ}(2)` sending a unit to the central element
     `a·𝟙` — and has nothing to do with dilogarithms.

  They are mathematically unrelated. Do not let a search for one surface the
  other as if it were relevant.

  ═══ WHERE THE TWO STORIES DO TOUCH ═══

  Not through Kummer, but through `Vol(5₂)`. `predicted-spectra/yekutieli-transcendence-shadow.md`
  conjectures that `Vol(4₁)`, `Vol(5₂)`, `Vol(ℬ₃)` are **algebraically
  independent** — a polynomial relation among them over `ℚ[q,q^{-1}]` would force
  the obstruction tower to close up at finite height, which the corpus's
  perpetual-obstruction argument needs not to happen.

  Worth stating plainly, because it is the obvious worry: **the proved 5₂ sum
  rule does not threaten that conjecture.** The sum rule is a closed form for
  `A = Σ Li₂(yⱼ)` over the Galois orbit, and the Bloch–Wigner `D` — which is
  what carries the volume — **cancels identically on that orbit**. So the sum
  rule constrains a quantity from which `Vol(5₂)` has already dropped out, and
  says nothing about algebraic independence of volumes.

  -- Ref: [zagier1986], [milnor1982], [thurston1978]
-/
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

/-! ### The unit-circle geometry 

Archimedean step: T3 `arg_exp_mul_I`. The remaining 8 statement(s) of this file are one per module in the `KummerUnitCircle/` chain; import `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum` for all of them.

-/

/-- `arg (e^{iθ}) = θ` on `(−π, π]`. -/
theorem arg_exp_mul_I {θ : ℝ} (h : θ ∈ Set.Ioc (-π) π) :
    Complex.arg (Complex.exp ((θ : ℂ) * Complex.I)) = θ := by
  rw [Complex.exp_mul_I]
  simpa using Complex.arg_cos_add_sin_mul_I h


end QOU.Knot.Kummer
