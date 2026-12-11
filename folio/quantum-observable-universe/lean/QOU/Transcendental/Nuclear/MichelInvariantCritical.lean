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

theorem fderiv_orbit_sum (f : E → F) (H : Finset (E →L[𝕜] E)) (x : E)
    (hx : ∀ h ∈ H, h x = x) (hinv : ∀ h ∈ H, f ∘ h = f) (hf : DifferentiableAt 𝕜 f x) (v : E) :
    fderiv 𝕜 f x (∑ h ∈ H, h v) = H.card • fderiv 𝕜 f x v := by
  rw [map_sum, Finset.sum_congr rfl fun h hh => fderiv_comp_fixed f h x (hx h hh) (hinv h hh) hf v,
    Finset.sum_const]

theorem fderiv_eq_zero_of_orbit_sum_zero [CharZero 𝕜] (f : E → F) (H : Finset (E →L[𝕜] E))
    (hH : H.Nonempty) (x : E) (hx : ∀ h ∈ H, h x = x) (hinv : ∀ h ∈ H, f ∘ h = f)
    (hf : DifferentiableAt 𝕜 f x) (v : E) (hv : ∑ h ∈ H, h v = 0) :
    fderiv 𝕜 f x v = 0 := by
  have h1 := fderiv_orbit_sum f H x hx hinv hf v
  rw [hv, map_zero] at h1
  have hc : (H.card : 𝕜) ≠ 0 := Nat.cast_ne_zero.mpr (Finset.card_ne_zero.mpr hH)
  rw [← Nat.cast_smul_eq_nsmul 𝕜] at h1
  exact (smul_eq_zero.mp h1.symm).resolve_left hc

/-- Scale invariance near `t = 1` kills the derivative along `x` itself. -/
theorem fderiv_self_eq_zero_of_scale_invariant (f : E → F) (x : E)
    (hf : DifferentiableAt 𝕜 f x) (hscale : ∀ᶠ t in nhds (1 : 𝕜), f (t • x) = f x) :
    fderiv 𝕜 f x x = 0 := by
  have hline : HasDerivAt (fun t : 𝕜 => t • x) x 1 := by
    simpa using (hasDerivAt_id (1 : 𝕜)).smul_const x
  have hf1 : HasFDerivAt f (fderiv 𝕜 f x) ((1 : 𝕜) • x) := by rw [one_smul]; exact hf.hasFDerivAt
  have hcomp : HasDerivAt (fun t : 𝕜 => f (t • x)) (fderiv 𝕜 f x x) 1 :=
    hf1.comp_hasDerivAt 1 hline
  have hconst : HasDerivAt (fun t : 𝕜 => f (t • x)) 0 1 :=
    (hasDerivAt_const (1 : 𝕜) (f x)).congr_of_eventuallyEq hscale
  exact hcomp.unique hconst

/-- Michel, linear form: if the fixed directions of `H` are only the scale line through `x`,
`x` is a critical point of every `H`-invariant, scale-invariant differentiable function. -/
theorem fderiv_eq_zero_of_fixed_scale_only [CharZero 𝕜] (f : E → F) (H : Finset (E →L[𝕜] E))
    (hH : H.Nonempty) (x : E) (hx : ∀ h ∈ H, h x = x) (hinv : ∀ h ∈ H, f ∘ h = f)
    (hf : DifferentiableAt 𝕜 f x) (hscale : ∀ᶠ t in nhds (1 : 𝕜), f (t • x) = f x)
    (hsplit : ∀ v : E, ∃ c : 𝕜, ∃ w : E, v = c • x + w ∧ ∑ h ∈ H, h w = 0) :
    fderiv 𝕜 f x = 0 := by
  ext v
  obtain ⟨c, w, rfl, hw⟩ := hsplit v
  rw [map_add, map_smul, fderiv_self_eq_zero_of_scale_invariant f x hf hscale,
    fderiv_eq_zero_of_orbit_sum_zero f H hH x hx hinv hf w hw]
  simp

end QOU.Nuclear.Michel
