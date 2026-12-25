import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Michel's lemma: an invariant function is critical where symmetry fixes only the scale

Issue #11208, bean `qou-usft`. Michel's theorem (L. Michel, C. R. Acad. Sci. Paris 272 (1971)
433; see Gaeta–Morando, arXiv:math-ph/0207002): if the orbit of a point is isolated in its
stratum, the point is critical for every invariant smooth function. This file proves the finite,
linear form used by `computations/probes/cluster_point_group_coulomb/`:

1. `fderiv_orbit_sum`: if `f ∘ h = f` and `h x = x` for every `h` in a finite set `H` of continuous
   linear maps, then `Df(x) (Σ_h h v) = |H| • Df(x) v`.
2. `fderiv_eq_zero_of_orbit_sum_zero`: so `Df(x)` vanishes on every direction `v` whose orbit sum
   is zero (over a field of characteristic zero).
3. `fderiv_self_eq_zero_of_scale_invariant`: if `f (t • x) = f x` for `t` near `1`, then
   `Df(x) x = 0`.
4. `fderiv_eq_zero_of_fixed_scale_only`: if every direction splits as a multiple of `x` plus a
   direction with zero orbit sum (the fixed subspace of `H` is the scale line), `x` is critical.

The probe checks the hypothesis of (4) exactly (`dim Fix(H) = 1`) for the cluster shapes. It does
not say whether `x` is a minimum; that needs the energy. No physical constant appears here.

Archimedean step: T3 `fderiv_comp_fixed`. The remaining 4 statement(s) of this file are one per module in the `MichelInvariantCritical/` chain; import `QOU.Transcendental.Nuclear.MichelInvariantCritical.FderivEqZeroOfFixedScaleOnly` for all of them.

-/

namespace QOU.Nuclear.Michel

open scoped BigOperators

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- The derivative of an `h`-invariant function at an `h`-fixed point is `h`-invariant. -/
theorem fderiv_comp_fixed (f : E → F) (h : E →L[𝕜] E) (x : E) (hx : h x = x)
    (hinv : f ∘ h = f) (hf : DifferentiableAt 𝕜 f x) (v : E) :
    fderiv 𝕜 f x (h v) = fderiv 𝕜 f x v := by
  have hf' : DifferentiableAt 𝕜 f (h x) := by rw [hx]; exact hf
  have key : fderiv 𝕜 (f ∘ h) x = (fderiv 𝕜 f (h x)).comp (fderiv 𝕜 h x) :=
    fderiv_comp x hf' h.differentiableAt
  rw [hinv, ContinuousLinearMap.fderiv, hx] at key
  have := congrArg (fun L : E →L[𝕜] F => L v) key
  simpa using this.symm


end QOU.Nuclear.Michel
