/-
  The dilogarithm half of Kummer on the unit circle:
  `Im (cLiTwoExt (e^{iθ})) = Cl₂(θ)` for `θ ∈ (0, 2π)`.

  Bean `qou-kmmr`, second increment.  Companion to `QOU/Knot/KummerUnitCircle.lean`,
  which proved the Λ-side.

  ═══ WHY THIS CLOSES A GAP THAT WAS EXPLICITLY FLAGGED ═══

  `KummerUnitCircle.blochWigner_lob_exp` proves `BlochWigner_lob(e^{iθ}) = Cl₂(θ)`
  and stops there, stating its conclusion in terms of `Cl₂` alone.  Route 72's G3
  recorded precisely why: the *dilogarithm* half was numerically true to `1e-45`
  but unproved for the corpus's own `cLiTwoExt`, so nothing licensed identifying
  the corpus's `BlochWigner_lob` with the Bloch–Wigner dilogarithm.

  This file supplies that half.  Together with `blochWigner_lob_exp` it gives
  **Kummer's identity on the unit circle in full** (`kummer_unit_circle`).

  ═══ THE PROOF ═══

  The technique is the one the 5₂ sum-rule lane used throughout: **same
  derivative, then pin the constant.**

  Along `z = e^{iθ}`, `dz/dθ = i·z`, so by `hasDerivAt_cLiTwoExt'`

      d/dθ cLiTwoExt(e^{iθ}) = −(log(1−z)/z)·(i·z) = −i·log(1−z)

  whose imaginary part is `−Re log(1−z) = −log|1−z| = −log(2 sin(θ/2))` — which
  is *verbatim* `Cl₂′(θ)` (`hasDerivAt_Cl_2_series`).  So the difference is
  constant on `(0, 2π)`, and `θ = π` kills it: `cLiTwoExt(−1) = −π²/12` is
  **real**, so its imaginary part is `0`, and `Cl₂(π) = 0`.

  A pleasant accident of the domain: the **whole** punctured circle lies in
  `notCut = {w | w.im ≠ 0 ∨ w.re < 1}`.  Off `θ = π` the imaginary part
  `sin θ ≠ 0`; at `θ = π` the point is `−1`, whose real part is `< 1`.  So no
  case split on the upper/lower half is needed, and the interval `(0, 2π)` can be
  treated in one piece — which is also what makes `θ = π` available as the
  basepoint.

  ═══ WHAT IS STILL NOT PROVED ═══

  ~~Kummer for general `z`.~~  **Now proved** — `QOU/Knot/KummerRadial.lean`
  (`kummer`), by a *radial* reduction that uses this file's result as its
  basepoint, not by the two-variable argument this note anticipated.  This file
  still proves only the `|z| = 1` case; that is deliberate, since the radial
  argument needs exactly that as input.

  Still true: nothing here or in `KummerRadial` reaches `Vol(5₂)` — Kummer is the
  *analytic* factor of `Vol = D`; the geometric factor is `qou-m015`/`qou-krvm`.

  **The 5₂ sum rule is PROVED**
  (`FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`); the 5₂ **volume**
  conjecture is Ohtsuki's published theorem and is not formalised anywhere here.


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

  -- Ref: [zagier1986], [milnor1982]

Archimedean step: T1 `kummer_unit_circle` (T1: analyticity in a continuous variable; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
-/
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

namespace QOU.Knot.Kummer

open Real Complex QOU.Archimedean _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

/-! ### A constancy helper on an open interval 

Archimedean step: T3 `eq_of_hasDerivAt_zero_Ioo`. The remaining 5 statement(s) of this file are one per module in the `KummerDilogHalf/` chain; import `QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle` for all of them.

-/

/-- If a real function has derivative `0` throughout `Ioo a b`, it is constant
there.  `Ioo` is convex and open, so `fderivWithin` collapses to `fderiv`. -/
theorem eq_of_hasDerivAt_zero_Ioo {f : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x ∈ Set.Ioo a b, HasDerivAt f 0 x) {x y : ℝ}
    (hx : x ∈ Set.Ioo a b) (hy : y ∈ Set.Ioo a b) : f x = f y := by
  refine (convex_Ioo a b).is_const_of_fderivWithin_eq_zero
    (fun z hz => ((hf z hz).differentiableAt).differentiableWithinAt) ?_ hx hy
  intro z hz
  have hF : HasFDerivAt f (ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (0 : ℝ)) z :=
    hf z hz
  rw [fderivWithin_of_isOpen isOpen_Ioo hz, hF.fderiv]
  ext
  simp


end QOU.Knot.Kummer
