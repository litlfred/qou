/-
  The Lobachevsky derivative bridge: `Λ' = −log(2 sin t)` and `Λ'' = −cot t`
  (bean `qou-idvt`, tier T1-remainder).

  WHAT WAS ACTUALLY MISSING.  `qou-idvt` scoped T1 as "build the Lobachevsky
  function `Λ` on top of the existing `Cl₂`".  Most of that already exists and
  the bean's note that the corpus has "no Lobachevsky function" is stale:

    * `BlochWignerLobachevsky.Lob t = Cl_2 (2*t) / 2`         (BlochWignerLobachevsky)
    * `Lob_neg`, `Lob_zero`, `Lob_pi_div_two`, `Lob_pi`          (same file)
    * `QOU.Knot.hasDerivAt_Cl_2_series` — `Cl₂'(θ) = −log(2 sin(θ/2))` on
      `(0, 2π)`, sorry-free                                     (Knot/Clausen)

  What genuinely did not exist is the DERIVATIVE OF `Λ` ITSELF, and its second
  derivative.  That is this file, and it is a chain rule away from the above —
  `Λ(t) = Cl₂(2t)/2` differentiates to `Λ'(t) = Cl₂'(2t) = −log(2 sin t)`, the
  factor 2 from the chain rule cancelling the 1/2 in the definition.  This is
  what makes `Λ` the primitive `Λ(x) = −∫₀ˣ log|2 sin t| dt` that the bean's T1
  asks for, rather than merely a rescaled `Cl₂`.

  WHY IT IS THE PIECE WORTH HAVING.  `QOU/Archimedean/IdealTetrahedronConcavity`
  proves the ideal-tetrahedron Hessian is negative definite (T3-core), but it
  does so for a Hessian whose entries are WRITTEN IN `cot` — the identification
  `Λ'' = −cot` lives only in that file's docstring, as prose.  `Lob_second_deriv`
  below turns that prose into a theorem, so the concavity work is about `Λ` and
  not about an unnamed function that happens to have those second derivatives.

  WHAT THIS DOES NOT DO.  It does not close `qou-krvm` (iv).  Still open, and
  unchanged by this file:

    * T2 — `Vol(α,β,γ) = Λ(α) + Λ(β) + Λ(γ)` as the ideal-tetrahedron volume.
      That is a GEOMETRIC identification (that this sum is the hyperbolic volume
      of the simplex), not an analytic one; nothing here supplies it.
    * T3-plumbing — "Hessian negative definite ⇒ strictly concave" needs
      Mathlib's `C²` second-derivative-test machinery.

  So this file is a link in the chain, not the chain.  Per the bean's GUARD, no
  concavity claim is axiomatised here: what is not proved is left absent, not
  assumed.

  Domain note: `(0, π)` throughout, which is where an ideal-tetrahedron dihedral
  angle lives (`AngleTriple.hα` etc. give exactly `0 < α` and `α < π`), and
  exactly where `sin t > 0` makes `log (2 sin t)` real and `cot t` finite.

  Archimedean (ℝ): logs, `sin`, ordering — §7c.

  -- Ref: [thurston1978] Ch. 7 (Λ and the ideal-simplex volume)
  -- Ref: [milnor1982] https://doi.org/10.1090/S0273-0979-1982-14958-8

Archimedean step: T1 `hasDerivAt_Lob` (T1: analyticity in a continuous variable; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

Archimedean step: T3 `hasDerivAt_Lob`. The remaining 7 statement(s) of this file are one per module in the `LobachevskyDerivative/` chain; import `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DerivDerivLobPos` for all of them.
-/

import Mathlib.Tactic
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

namespace QOU.Archimedean
open _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

open Real

/-- **`Λ'(t) = −log(2 sin t)` on `(0, π)`.**

The chain rule through `Λ(t) = Cl₂(2t)/2`: the inner derivative `2` cancels the
outer `1/2`, and `Cl₂'(2t) = −log(2 sin(2t/2)) = −log(2 sin t)`.

This is the statement that `Λ` is the primitive `Λ(x) = −∫₀ˣ log|2 sin t| dt` in
the standard normalisation — the form in which the Lobachevsky function is
usually defined, recovered here from the `Cl₂` series rather than assumed. -/
theorem hasDerivAt_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasDerivAt Lob (-Real.log (2 * Real.sin t)) t := by
  have h2t0 : 0 < 2 * t := by linarith
  have h2tπ : 2 * t < 2 * π := by linarith
  have hCl : HasDerivAt Cl_2 (-Real.log (2 * Real.sin (2 * t / 2))) (2 * t) :=
    QOU.Knot.hasDerivAt_Cl_2_series h2t0 h2tπ
  rw [show 2 * t / 2 = t by ring] at hCl
  have hinner : HasDerivAt (fun s : ℝ => 2 * s) 2 t := by
    simpa using (hasDerivAt_id t).const_mul (2 : ℝ)
  have hcomp : HasDerivAt (fun s : ℝ => Cl_2 (2 * s))
      (-Real.log (2 * Real.sin t) * 2) t := hCl.comp t hinner
  have hdiv := hcomp.div_const 2
  have hval : (-Real.log (2 * Real.sin t) * 2) / 2 = -Real.log (2 * Real.sin t) := by
    ring
  rw [hval] at hdiv
  exact hdiv

end QOU.Archimedean
