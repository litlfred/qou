import QOU.Transcendental.MassTheory.LobAnalytic.AnalyticAtLob

/-
  Λ is real-analytic on `(0, π)` — the obtuse ideal-tetrahedron volume route's
  step-1 CLOSURE (bean `qou-w3eg`, H4-5).

  The acute Milnor Λ-sum is proved; the obtuse case closes by Milnor's
  "analytic continuation" route, whose three steps are

    1. `Λ` real-analytic on `(0, π)`   ← THIS FILE
    2. the base integral real-analytic in the angles `(α, β)`
    3. the identity theorem glues the acute equality onto the whole open simplex.

  Step 1 was previously measured as a Mathlib-gap keystone needing an
  antiderivative-of-analytic theorem Mathlib lacks (bean `qou-w3eg`, step-1a note).
  That measurement was too pessimistic: the corpus's complex-dilogarithm layer
  already carries the harder half of the work, so `Λ` analytic is a COMPOSITION,
  not a primitive construction.  Assembled here from:

    * `QOU.MathlibExt.analyticOnNhd_cLiTwoExt` — `cLiTwoExt` is analytic on the
      open cut-complement `notCut = ℂ ∖ [1,∞)` (holomorphic ⇒ analytic, via
      `DifferentiableOn.analyticOnNhd`).
    * `QOU.Knot.Kummer.exp_mem_notCut` — the punctured unit circle sits in `notCut`.
    * `QOU.Knot.Kummer.im_cLiTwoExt_exp` — `Im cLiTwoExt(e^{iθ}) = Cl₂(θ)` on `(0,2π)`.
    * `Lob t = Cl₂(2t)/2` (`BlochWignerLobachevsky.Lob`).

  So on `(0, π)`, `Λ t = Im cLiTwoExt(e^{2it}) / 2`, and the right-hand side is
  the entire `exp` precomposed with a real-analytic linear map, then the
  ℂ-analytic `cLiTwoExt` restricted to ℝ, then the ℝ-linear `Im` — analytic by
  composition, transported to `Λ` by the identity above (`AnalyticAt.congr`).

  This does NOT close the obtuse case: steps 2 and 3 remain open (`qou-w3eg`).

  Archimedean (ℝ): `Real.pi`, ordering — §7c.

  -- Ref: [milnor1982] https://doi.org/10.1090/S0273-0979-1982-14958-8
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-w3eg (H4-5 obtuse, step 1), qou-idvt

The earlier steps of this file are a chain of modules under `LobAnalytic/`, one
archimedean step each (issue #12834).

Archimedean step: T1 analyticOnNhd_Lob
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

open Real Set
open QOU.MathlibExt (cLiTwoExt notCut)

/-- **`Λ` is real-analytic on the whole open interval `(0, π)`** — the
`AnalyticOnNhd` form the identity-theorem step (step 3) consumes. -/
theorem analyticOnNhd_Lob : AnalyticOnNhd ℝ Lob (Ioo 0 π) :=
  fun _ ht => analyticAt_Lob ht.1 ht.2

end QOU.Archimedean
