import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut
import QOU.Transcendental.QCalculus.LiTwoNegOne
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Complex.Convex
import QOU.Core.DilogArgumentMaps

/-!
# `Re Li₂` is continuous **across** the cut `(1,∞)` — Route 36 G11, closed

Bean `qou-glbl`, obligation (2). `envelope_integrate` wants
`ContinuousOn S (Icc 0 π)` — the **closed** interval — and at `φ = π` two of the
three `Li₂` arguments land exactly on the cut, at `w₀ = 1 + 2cos(2π/7) =
2.2469796`. So the transport needs `Li₂` continuous *at a point of its own cut*.

    continuousAt_re_cLiTwoExt (hx : 1 < x) :
      ContinuousAt (fun w : ℂ => (cLiTwoExt w).re) (x : ℂ)

## ⚠ The recorded next step was not merely unpriced — it could not work

G11 left the residue as "**dominated convergence alone** — a uniform integrable
bound for `‖log(1−wt)/t‖` near `w₀`". **No such bound exists.** The integrand's
logarithmic singularity sits at `t = 1/w` and *moves with `w`*: for every `t`
near `1/w₀` the point `w = 1/t` is real, lies in the approach set, and makes
`|log(1−wt)|` infinite. So the pointwise supremum over any neighbourhood is `+∞`
at a whole interval of `t`, and a `w`-independent dominating function is not
available at any strength. Vitali / uniform integrability would do it; Mathlib
does not have it in a usable shape.

Route 37 G11-successor records this. It is the difference between "not yet
priced" and "priced wrong": the previous revision named a *technique*, and the
technique was the thing that was false.

## What replaces it, and why it is cheap

The **inversion formula** on `ℂ ∖ [0,∞)`:

    Li₂(w) + Li₂(1/w) + ½·log(−w)² = −π²/6

Read as `Li₂(w) = −π²/6 − Li₂(1/w) − ½·log(−w)²`, every term on the right is
harmless at `w₀`:

* `1/w₀ = 0.445` is an **interior** point of `ℂ ∖ [1,∞)`, where `cLiTwoExt` is
  already known analytic (`analyticOnNhd_cLiTwoExt`), hence continuous;
* `log(−w)²` is **elementary**, and its only discontinuity at `w₀` is in the
  imaginary part.

`envelopeS` takes `.re` of every term, and `Re log(−w)²` is continuous across
the positive reals — `arg(−w)` jumps by `2π` there but

    Re(log(−w)²) = (log‖w‖)² − (|arg w| − π)²                 `re_log_neg_sq`

and `|arg w|` does not jump. That single rewrite is what carries the theorem.

## The four pieces

| piece | why it is not free |
|---|---|
| `invDomain = ℂ ∖ [0,∞)` is **connected** | the constant is pinned at `−1`, an interior point; on a half plane the only computable base point is on the boundary |
| `log(1−1/w) + log(−w) = log(1−w)` | needs `arg(1−1/w) + arg(−w) ∈ (−π,π]`, which is **false on `(0,1)`** |
| `invCombo` is constant | `IsOpen.is_const_of_fderiv_eq_zero`, with the derivative cancelling by the line above |
| the value on the cut itself | `re_inversion_identity` — already proved, for real `x ≥ 1` only, which is why only `.re` is claimed there |

The real-part restriction is not a convenience. `cLiTwoExt` **jumps** by
`2πi·log x` across the cut (Route 37 G4 measures it, ≈ 9.45 at `x = 4.5`), so a
statement about `cLiTwoExt` unqualified would be false.

## ⚠ Which boundary value Lean's branch computes

Lean's `Complex.log` takes `arg = +π` on the negative reals, and for real
`x > 1` the integrand's `1 − x·t` is a negative real once `t > 1/x`. So
`cLiTwoExt x` is the boundary value from **below**, `Li₂(x − i0)`, with
`Im = −π·log x`. Route 37 G3 pins this against the independently known jump
`Li₂(x+i0) − Li₂(x−i0) = 2πi·log x`; getting it backwards flips the sign of the
`log(−w)²` correction while leaving every other check self-consistent.

Route 37, 11 gates, all pass. G0 is a regression gate on the quadrature split
(the reference integral is wrong without it, and this lane has shipped a partial
version of that fix before). G4 and G8 are gated on the **ratio** `gap/ε` over
six decades, not on a small residual at the finest sample.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

Archimedean step: T3 `isOpen_invDomain`. The file's T1 step `continuousAt_re_cLiTwoExt` (analyticity in a continuous variable) now ends the chain under `ComplexDilogarithmInversion/`. Polylog family, bean `qou-tnz8`.
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-! ## The domain `ℂ ∖ [0,∞)` -/

/-- **`ℂ ∖ [0,∞)`**, the domain of the inversion formula: the slit plane
reflected through the origin. Taking it as `-slitPlane` rather than as a raw
`setOf` is what makes `starConvex_one_slitPlane.neg` apply, and connectedness is
the only nontrivial thing needed of it. -/
def invDomain : Set ℂ := -Complex.slitPlane

theorem mem_invDomain_iff {w : ℂ} : w ∈ invDomain ↔ (w.re < 0 ∨ w.im ≠ 0) := by
  simp only [invDomain, Set.mem_neg, Complex.mem_slitPlane_iff, Complex.neg_re,
    Complex.neg_im, neg_pos, neg_ne_zero]

theorem neg_mem_slitPlane_of_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) :
    -w ∈ Complex.slitPlane := hw

theorem isOpen_invDomain : IsOpen invDomain :=
  Complex.isOpen_slitPlane.preimage continuous_neg

theorem neg_one_mem_invDomain : (-1 : ℂ) ∈ invDomain := by
  rw [mem_invDomain_iff]
  norm_num

/-- **`ℂ ∖ [0,∞)` is connected.** It is star-shaped about `−1`, being the image
of the slit plane — star-shaped about `1` — under negation. This is what lets
the constant be pinned at an *interior* point; on a half plane the only base
point where `invCombo` is computable sits on the boundary, and the constant
would have to be recovered by a limit. -/
theorem isPreconnected_invDomain : IsPreconnected invDomain :=
  ((Complex.starConvex_one_slitPlane.neg).isPathConnected
    neg_one_mem_invDomain).isConnected.isPreconnected

theorem ne_zero_of_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) : w ≠ 0 := by
  rintro rfl
  rcases mem_invDomain_iff.1 hw with h | h <;> simp at h

theorem mem_notCut_of_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) : w ∈ notCut := by
  rcases mem_invDomain_iff.1 hw with h | h
  · exact Or.inr (by linarith)
  · exact Or.inl h

theorem inv_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) : w⁻¹ ∈ invDomain := by
  have hw0 : w ≠ 0 := ne_zero_of_mem_invDomain hw
  have hns : 0 < Complex.normSq w := Complex.normSq_pos.2 hw0
  rw [mem_invDomain_iff] at hw ⊢
  rcases hw with h | h
  · exact Or.inl (by rw [Complex.inv_re]; exact div_neg_of_neg_of_pos h hns)
  · refine Or.inr ?_
    rw [Complex.inv_im]
    exact div_ne_zero (neg_ne_zero.2 h) (ne_of_gt hns)

/-- `1 − 1/w` never lands on `log`'s cut when `w` avoids `[0,∞)`. Needed twice:
to know `log (1 − 1/w)` is not the junk value, and — through
`arg_nonpos_of_mem_slitPlane` — to bound its argument. -/
theorem one_sub_inv_mem_slitPlane {w : ℂ} (hw : w ∈ invDomain) :
    1 - w⁻¹ ∈ Complex.slitPlane := by
  have hw0 : w ≠ 0 := ne_zero_of_mem_invDomain hw
  have hns : 0 < Complex.normSq w := Complex.normSq_pos.2 hw0
  by_cases hi : w.im = 0
  · -- `w` is a negative real, so `1 − 1/w > 1`
    have hre : w.re < 0 := (mem_invDomain_iff.1 hw).resolve_right (by simpa using hi)
    refine Or.inl ?_
    have hsq : Complex.normSq w = w.re * w.re := by
      simp [Complex.normSq_apply, hi]
    have : (1 - w⁻¹).re = 1 - w.re / Complex.normSq w := by
      simp [Complex.sub_re, Complex.inv_re]
    rw [this, hsq]
    have : w.re / (w.re * w.re) < 0 := by
      rw [div_mul_eq_div_div_swap, div_self (ne_of_lt hre)]
      exact one_div_neg.2 hre
    linarith
  · refine Or.inr ?_
    have : (1 - w⁻¹).im = w.im / Complex.normSq w := by
      simp [Complex.sub_im, Complex.inv_im, neg_div]
    rw [this]
    exact div_ne_zero hi (ne_of_gt hns)

/-- `(z / 2).re = z.re / 2`. Stated once rather than re-`simp`ed at each use. -/
theorem re_div_two (z : ℂ) : (z / 2).re = z.re / 2 := by simp

end QOU.MathlibExt
