import QOU.Nuclear.FiveTwoUnitCubic
import QOU.Core.ComplexCutDomains

/-!
# `VSide`: every root of the deformed 5₂ curve on the open arc is off the cuts

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoTransport`**
(per-theorem transcendental strangler, milestone `qou-tnz0`; `skills/local/qou-lean-rules.md`
§7e). Every declaration keeps its old name and namespace.

`VSide x y` collects the six side conditions the envelope step needs at a root `y` of
`curve x y = 0`: `y ≠ 0`, `y`, `x·y`, `y/x` off the cut `[1,∞)` (`notCut`), and
`x·y, y/x ≠ 0`. On `|x| = 1` with `Im x ≠ 0` all six follow from the curve
(`vSide_of_root`). The proof is sign arithmetic on real and imaginary parts, the reduction
of the `y`-cubic to `unitCubic (Re x)` on the circle, and the quintic `r⁵ − r³ + 1` that
pins the one point where `x·y` is real (`quintic_of_mul_real`, `quintic_root_lt_one`).
`curve_inv` is now proved with `x·x⁻¹ = 1` and `linear_combination` instead of `field_simp`.

-- Ref: [leitner2026] bean qou-trns
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open QOU.MathlibExt

/-- The side conditions under which `V` is differentiable at `(x, y)`: each
`Li₂` argument off the cut `[1,∞)` and nonzero. Bundled so the main statement
stays readable.

⚠ `−y ∈ slitPlane` is deliberately **absent**. An earlier draft included it, and
Route 31 G4 showed that made the whole statement **vacuous at the positive real
root** — which on this arc is one of the three roots at every `φ`. The `log(−y)`
derivative is passed separately instead, by whichever of
`hasDerivAt_log_neg_of_slitPlane` / `hasDerivAt_log_neg_ofReal` applies.

## ⚠⚠ `VSide` is FALSE at `φ = π`. Prove it over `Ico 0 π`, never `Icc 0 π`.

Route 36 G7. At the endpoint `x = −1` the three roots are the level-7 roots and
are **all real**, so for each of them `Im(x·y) = y·sin φ` vanishes — every
imaginary part goes at once. Two are still carried by `Re < 1`; the third,
`y = −2.2469796`, gives `x·y = +2.2469796`, real with `Re ≥ 1`. That is exactly
Li₂'s cut, so `hc₂` and `hc₃` fail there. Attempting `VSide` on the closed
interval is attempting something false.

The transport is **unaffected**, and it is worth seeing why rather than
assuming it: `envelopeS_total` asks for `ContinuousOn … (Icc 0 π)` but for
`HasDerivAt` only on `Ico 0 π`. The endpoint needs a *value*, not
differentiability — and `sum_re_deformedV_at_neg_one` already supplies that
value at `x = −1`, with no differentiability hypothesis anywhere in it. So the
two results meet exactly at the point where this one has to stop.

`hasDerivAt_envelopeS` below carries `hhi : φ ≤ π` for `arcX_arg`'s principal
range. That is not wrong — the theorem holds — but at `φ = π` its `VSide`
hypotheses cannot be met by the actual roots, so it has no instance there.

⚠ And this is invisible to a naive check. `exp(I * π)` evaluates to
`−1 + 4.1e-43·I`, and that spurious imaginary part satisfies `notCut`'s first
disjunct, so a numerical probe reports the endpoint as fine. Route 36 G7 builds
`x = −1` exactly for that reason — the same trap `root_mem_notCut` documents,
in a second place. -/
structure VSide (x y : ℂ) : Prop where
  hy0 : y ≠ 0
  hc₁ : y ∈ notCut
  hc₂ : x * y ∈ notCut
  hc₃ : y / x ∈ notCut
  hn₂ : x * y ≠ 0
  hn₃ : y / x ≠ 0

/-- **No root of the curve vanishes**, for `x ≠ 0`: `curve x 0 = −x`. -/
theorem root_ne_zero {x y : ℂ} (hx0 : x ≠ 0) (hc : curve x y = 0) : y ≠ 0 := by
  rintro rfl
  refine hx0 (neg_eq_zero.mp ?_)
  rw [← hc]; unfold curve; ring

/-- **Every root of the curve on `|x| = 1` lies in `notCut`** — the real/complex
case split, discharged.

`notCut = {w | Im w ≠ 0 ∨ Re w < 1}`. A root with `Im ≠ 0` takes the first
disjunct outright. A **real** root takes the second: on `|x| = 1` the `y`-cubic
is `unitCubic (Re x)` with real coefficients, and no real root of that reaches
`1` when `Re x ≤ 1` (`unitCubic_root_lt_one`).

⚠ Both branches are live on the arc, so neither is defensive. Route 36 G5: the
arc crosses the discriminant at `c* = −0.74221766588`, giving **three** real
roots at 46 of 199 sampled points and one real plus a conjugate pair at the other
153. That is also why the real branch leans on `unitCubic_root_lt_one` — which
bounds *every* real root — rather than on `exists_pinning_data`'s distinguished
`t ∈ (0,1)`, which would leave two of the three unhandled at those 46 points.

⚠ And the disjunct attribution here is the *exact* one, not the numerical one.
`polyroots` returns `|Im| ~ 2.6e-41` for the real root at one arc point, so a
split driven by a floating `Im ≠ 0` test would route that root through the first
disjunct — which is false in exact arithmetic, and is the branch this proof
cannot take. Route 36 G2 classifies by root type for that reason.

⚠ **`hx` is load-bearing — do not weaken it.** The statement reads as though it
might hold for general `x`, and it does not. The curve is *quadratic* in `x`, so
fixing a bad `y` and solving produces a counterexample outright: at `y = 2` it is
`2x² − 9x + 2 = 0`, giving `x = (9 ± √65)/4`, both real and neither on the unit
circle, with `y = 2` real and `Re y ≥ 1` — so `y ∉ notCut`. Route 36 G6 carries
it exactly. `hx` is used twice and essentially: once for `curve_eq_unitCubic`,
once for `Re x ≤ 1`. -/
theorem root_mem_notCut {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) (hx0 : x ≠ 0)
    (hc : curve x y = 0) : y ∈ notCut := by
  rcases eq_or_ne y.im 0 with him | him
  · -- a REAL root: `Im = 0`, so only `Re < 1` can carry it
    refine Or.inr ?_
    have hy : y = ((y.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [him]
    have hcu : x * (y ^ 3 - 2 * (x.re : ℂ) * y ^ 2 + (2 * (x.re : ℂ) + 1) * y - 1) = 0 := by
      rw [← curve_eq_unitCubic hx y]; unfold curve at hc; exact hc
    have hbr : y ^ 3 - 2 * (x.re : ℂ) * y ^ 2 + (2 * (x.re : ℂ) + 1) * y - 1 = 0 :=
      (mul_eq_zero.mp hcu).resolve_left hx0
    rw [hy] at hbr
    have hreal : unitCubic x.re y.re = 0 := by
      have hcast : ((unitCubic x.re y.re : ℝ) : ℂ) = 0 := by
        rw [← hbr]; unfold unitCubic; push_cast; ring
      exact_mod_cast hcast
    exact unitCubic_root_lt_one (re_le_one_of_normSq_eq_one hx) hreal
  · exact Or.inl him

/-- `x·y ≠ 0` at a root — `VSide.hn₂`. -/
theorem mul_root_ne_zero {x y : ℂ} (hx0 : x ≠ 0) (hc : curve x y = 0) : x * y ≠ 0 :=
  mul_ne_zero hx0 (root_ne_zero hx0 hc)

/-- `y/x ≠ 0` at a root — `VSide.hn₃`. -/
theorem div_root_ne_zero {x y : ℂ} (hx0 : x ≠ 0) (hc : curve x y = 0) : y / x ≠ 0 :=
  div_ne_zero (root_ne_zero hx0 hc) hx0

/-- For **real** `y ≠ 0` and `x` off the real axis, `Im(x·y) = Im x · Re y ≠ 0`.

This is what carries every *real* root on the **open** arc, with no case
analysis — and it is exactly what expires at `φ = π`, where `Im x = 0` and the
root `−2.2469796` is left with `Re(x·y) = 2.2469796` on the cut. See the `VSide`
docstring. -/
theorem mul_mem_notCut_of_real {x y : ℂ} (hxim : x.im ≠ 0) (hy : y.im = 0) (hy0 : y ≠ 0) :
    x * y ∈ notCut := by
  refine Or.inl ?_
  have hre : y.re ≠ 0 := fun h => hy0 (Complex.ext (by simpa using h) (by simpa using hy))
  simpa [Complex.mul_im, hy] using mul_ne_zero hxim hre

/-- The `y/x` counterpart: `Im(y/x) = −Re y · Im x / ‖x‖²`. -/
theorem div_mem_notCut_of_real {x y : ℂ} (hx0 : x ≠ 0) (hxim : x.im ≠ 0) (hy : y.im = 0)
    (hy0 : y ≠ 0) : y / x ∈ notCut := by
  refine Or.inl ?_
  have hre : y.re ≠ 0 := fun h => hy0 (Complex.ext (by simpa using h) (by simpa using hy))
  have hns : Complex.normSq x ≠ 0 := by
    simpa [Complex.normSq_eq_zero] using hx0
  have hval : (y / x).im = -(y.re * x.im) / Complex.normSq x := by
    rw [Complex.div_im, hy]; ring
  rw [hval]
  exact div_ne_zero (neg_ne_zero.mpr (mul_ne_zero hre hxim)) hns

/-- **If `x·y` is real on the arc, its value satisfies `r⁵ − r³ + 1 = 0`.**

This is the exact characterisation of Route 36 G3's crossing — the one the
retracted G3 asserted could not happen. The derivation needs no Vieta and no
root tracking:

* substituting `x·y = r` into `curve x y = 0` after multiplying by `x²` gives a
  **cubic in `x` with real coefficients** (`r` is real);
* on `|x| = 1` the quadratic `x² + 1 = 2·(Re x)·x` (`unitCircle_quadratic`) is
  the minimal polynomial of a non-real `x` over `ℝ`, so that cubic reduces to
  `α·x + β` with `α, β` **real** in `r` and `c = Re x`;
* `x.im ≠ 0` then forces `α = 0` *and* `β = 0` — two real equations;
* and `r⁵ − r³ + 1 = α + (r² + 2c)·β` identically.

`hxim` is doing real work at the third step: without it the two coefficients
could trade off against each other, and indeed at `φ = 0` and `φ = π` — the
exact points where `x.im = 0` — the conclusion fails, as it must, since `x·y` is
real there for *every* root. -/
theorem quintic_of_mul_real {x y : ℂ} {r : ℝ} (hx : x.re ^ 2 + x.im ^ 2 = 1)
    (hxim : x.im ≠ 0) (hc : curve x y = 0) (hxy : x * y = (r : ℂ)) :
    r ^ 5 - r ^ 3 + 1 = 0 := by
  set c : ℝ := x.re with hcdef
  -- the curve, cleared of `y` by `x·y = r`: a cubic in `x` with real coefficients
  have hA : (r : ℂ) ^ 3 - (x ^ 2 + 1) * (r : ℂ) ^ 2
      + x * (x ^ 2 + x + 1) * (r : ℂ) - x ^ 3 = 0 := by
    have hcc : x * y ^ 3 - (x ^ 2 + 1) * y ^ 2 + (x ^ 2 + x + 1) * y - x = 0 := by
      rw [← hc]; unfold curve; ring
    linear_combination x ^ 2 * hcc
      - ((r : ℂ) ^ 2 + (r : ℂ) * (x * y) + (x * y) ^ 2
          - (x ^ 2 + 1) * ((r : ℂ) + x * y) + x * (x ^ 2 + x + 1)) * hxy
  -- `x² − 2cx + 1 = 0`: the minimal polynomial of a non-real point of the circle
  have hg : x ^ 2 - 2 * (c : ℂ) * x + 1 = 0 := by
    have := unitCircle_quadratic hx
    rw [← hcdef] at this
    linear_combination -this
  -- reduce `hA` modulo `hg`: quotient `(r−1)(x + 2c − r)`, remainder `αx + β`
  have hsplit : ((-2 * c * r ^ 2 + 2 * c * (2 * c + 1) * r - (4 * c ^ 2 - 1) : ℝ) : ℂ) * x
      + ((r ^ 3 - (2 * c + 1) * r + 2 * c : ℝ) : ℂ) = 0 := by
    push_cast
    linear_combination hA - ((r : ℂ) - 1) * (x + 2 * (c : ℂ) - (r : ℂ)) * hg
  -- `α` and `β` are real and `x` is not, so both vanish
  have hα : -2 * c * r ^ 2 + 2 * c * (2 * c + 1) * r - (4 * c ^ 2 - 1) = 0 := by
    have him := congrArg Complex.im hsplit
    simp only [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, add_zero, Complex.zero_im] at him
    exact (mul_eq_zero.mp him).resolve_right hxim
  have hβ : r ^ 3 - (2 * c + 1) * r + 2 * c = 0 := by
    rw [show ((-2 * c * r ^ 2 + 2 * c * (2 * c + 1) * r - (4 * c ^ 2 - 1) : ℝ) : ℂ) = 0 by
      rw [hα]; norm_num] at hsplit
    have h0 : (r : ℂ) ^ 3 - (2 * (c : ℂ) + 1) * (r : ℂ) + 2 * (c : ℂ) = 0 := by
      simpa using hsplit
    exact_mod_cast h0
  linear_combination hα + (r ^ 2 + 2 * c) * hβ

/-- **No real root of `r⁵ − r³ + 1` reaches `1`** — because `r ≥ 1` forces
`r⁵ − r³ + 1 = r³(r² − 1) + 1 ≥ 1 > 0`.

This quintic is not decoration. Route 36 G3 originally claimed that `x·y` is
*never* real on the arc, so that `x·y ∈ notCut` would need no case split. That
was **false**, and the gate hid it by testing a grid minimum of `|Im(x·y)|`,
which is not a lower bound: refining the grid shrank the minimum like `1/N`,
the signature of a zero crossing. There is exactly one crossing on `(0,π)`.

At it, `x·y` is real with value `r = −1.2365057033914990243`, and `r` is exactly
the unique real root of this quintic — with `c = r(1+r)/2` and `t = 1/r²`,
matching to 20 digits. It falls out of Vieta: if `x·y₂ = r` is real with
`|x| = 1` then `y₂ = r·conj x`, so `y₃ = r·x`, and substituting into the curve
makes `x` a root of a cubic with **real** coefficients; `x` is non-real on the
open arc, so `conj x` is a root too and the third `−r²`.

So `x·y ∈ notCut` at the crossing holds via `Re < 1` — the *opposite* disjunct
from the retracted claim — and this lemma is what supplies it. -/
theorem quintic_root_lt_one {r : ℝ} (h : r ^ 5 - r ^ 3 + 1 = 0) : r < 1 := by
  by_contra hle
  push_neg at hle
  have h3 : (1 : ℝ) ≤ r ^ 3 := one_le_pow₀ hle
  have h2 : (0 : ℝ) ≤ r ^ 2 - 1 := by nlinarith
  nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ r ^ 3) h2]

/-- **`VSide` reduced to its two genuinely root-dependent fields.**

Given the two `notCut` memberships that need the labelling, the other four are
supplied. Stated this way so the residue is visible in a signature rather than in
prose: what is left of `VSide` is `x·y` and `y/x` off the cut, nothing else.

Route 36 G3 measured both — they are carried by `Im ≠ 0` at every one of the 597
checks with `min |Im| = 0.00676`, a genuine margin and never a near-miss, so
neither needs a case split of its own. `exists_pinning_data` already supplies
part: `(x·y₃).im < 0`, and `(x·y₂).im < 0` once `c < 0`. -/
theorem vSide_of_notCut_mul_div {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) (hx0 : x ≠ 0)
    (hc : curve x y = 0) (h₂ : x * y ∈ notCut) (h₃ : y / x ∈ notCut) : VSide x y :=
  { hy0 := root_ne_zero hx0 hc
    hc₁ := root_mem_notCut hx hx0 hc
    hc₂ := h₂
    hc₃ := h₃
    hn₂ := mul_root_ne_zero hx0 hc
    hn₃ := div_root_ne_zero hx0 hc }

/-- **`x ↦ x⁻¹` is an involution of the curve**: `curve x⁻¹ y · x² = curve x y`.

So `x·y` and `y/x` are the *same* `Li₂` argument, read at `x` and at `x⁻¹` —
and on `|x| = 1` the two points differ only by the sign of `Im x`. `hc₃` therefore
needs no argument of its own, and this is also why Route 36 G3 found the two
crossings at the same `φ` with the same value. -/
theorem curve_inv {x : ℂ} (hx0 : x ≠ 0) (y : ℂ) : curve x⁻¹ y * x ^ 2 = curve x y := by
  have h : x * x⁻¹ = 1 := mul_inv_cancel₀ hx0
  unfold curve
  linear_combination (x * y ^ 3 - (x * x⁻¹ + 1) * y ^ 2 + (x * x⁻¹ + 1 + x) * y - x) * h

/-- **`x·y ∈ notCut` for every root on the open arc** — `VSide.hc₂`, in full.

The disjunction, used as a disjunction. If `x·y` has nonzero imaginary part the
first disjunct closes it. If it is real — which Route 36 G3 shows *does* happen,
exactly once on `(0,π)`, contrary to that gate's retracted claim — then
`quintic_of_mul_real` pins its value to a root of `r⁵ − r³ + 1` and
`quintic_root_lt_one` puts that below `1`, closing the second.

Note which fact does the work in each branch. For a *real* root the first
disjunct is elementary: `Im(x·y) = Im x · Re y`, nonzero on the open arc — and
that is exactly what expires at `φ = π`, taking `VSide` with it. The quintic is
needed only for the complex pair, at the one point where its `Im` vanishes. -/
theorem mul_mem_notCut {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) (hxim : x.im ≠ 0)
    (hc : curve x y = 0) : x * y ∈ notCut := by
  rcases eq_or_ne (x * y).im 0 with him | him
  · refine Or.inr ?_
    have hxy : x * y = ((((x * y).re : ℝ)) : ℂ) := by
      apply Complex.ext <;> simp [him]
    exact quintic_root_lt_one (quintic_of_mul_real hx hxim hc hxy)
  · exact Or.inl him

/-- **`y/x ∈ notCut` for every root on the open arc** — `VSide.hc₃`, in full.

`mul_mem_notCut` at `x⁻¹`, via `curve_inv`. On `|x| = 1` the inverse has the same
real part and the negated imaginary part, so both hypotheses transport unchanged. -/
theorem div_mem_notCut {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) (hxim : x.im ≠ 0)
    (hc : curve x y = 0) : y / x ∈ notCut := by
  have hx0 : x ≠ 0 := fun h => hxim (by rw [h]; simp)
  have hns : Complex.normSq x = 1 := by
    rw [Complex.normSq_apply]; nlinarith [hx]
  have hre : (x⁻¹).re = x.re := by rw [Complex.inv_re, hns, div_one]
  have him : (x⁻¹).im = -x.im := by rw [Complex.inv_im, hns, div_one]
  have hxi : (x⁻¹).re ^ 2 + (x⁻¹).im ^ 2 = 1 := by rw [hre, him]; nlinarith [hx]
  have hxiim : (x⁻¹).im ≠ 0 := by rw [him]; exact neg_ne_zero.mpr hxim
  have hci : curve x⁻¹ y = 0 := by
    have h2 : curve x⁻¹ y * x ^ 2 = 0 := by rw [curve_inv hx0, hc]
    exact (mul_eq_zero.mp h2).resolve_right (pow_ne_zero 2 hx0)
  simpa [inv_mul_eq_div] using mul_mem_notCut hxi hxiim hci

/-- **`VSide` in full, at every root of the curve on the OPEN arc.**

All six fields, no root structure, no labelling, no case analysis left to the
caller. `hxim : x.im ≠ 0` is the open-arc condition and it is load-bearing, not
decorative: at `φ = π` it is exactly what fails, and `VSide` fails with it
(Route 36 G7). Proving this over `Icc 0 π` would be proving something false. -/
theorem vSide_of_root {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) (hxim : x.im ≠ 0)
    (hc : curve x y = 0) : VSide x y :=
  vSide_of_notCut_mul_div hx (fun h => hxim (by rw [h]; simp)) hc
    (mul_mem_notCut hx hxim hc) (div_mem_notCut hx hxim hc)

end QOU.QBeta.FiveTwoDeformedSaddle
