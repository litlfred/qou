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
import QOU.MassTheory.FiveTwoOhtsukiConjugateShape

/-!
# QOU.Archimedean.FiveTwoOhtsukiBridge — shrinking the `5₂` volume-conjecture axiom

The corpus records the volume conjecture for `5₂` as **literature-cited**
(Ohtsuki, *On the asymptotic expansion of the Kashaev invariant of the 5₂
knot*; `library/ki52`, `library/104171-qt-83`). Cited is not derived: in Lean
it is still an axiom, and it used to be a *blanket* one — "VC holds for `5₂`".

This file shrinks that axiom. It separates the statement into four parts and
shows that only **one** of them is Ohtsuki's hard analysis:

| part | content | status |
|---|---|---|
| (A) | `⟨5₂⟩_N = e^{Nζ}·N^{3/2}·ω·(1 + O(1/N))` | **axiom** — Ohtsuki Thm 1.1, the 52-page part |
| (B) | `2π·Re ζ = 3·D(y₀)` | **PROVED**, sorry-free — no geometry |
| (C) | (A) ⟹ `(2π/N)·log‖⟨5₂⟩_N‖ → 2π·Re ζ` | **PROVED**, sorry-free |
| (D) | `Vol(5₂) = 3·D(y₊)` | already axiomatised as `FiveTwoTriangulation` |

The point of the split is (B). It looks like it should need hyperbolic
geometry, and it does not: it is an identity among dilogarithms at the root of
a cubic. **Nothing in (B) or (C) needs the method of steepest descent** — that
is required only to prove (A) itself, which we do not attempt.

**This file has no `sorry`.** `volume_conjecture_five_two_wired` derives the
volume conjecture for `5₂` from (A), (D) and the statement that `Li₂` is a
dilogarithm, and nothing else — (B) and the identification of `ζ` are theorems
here, not hypotheses. Its two class arguments are the honest residue:
`OhtsukiAsymptotic` is Ohtsuki's published analysis, `FiveTwoTriangulation` is
Thurston/SnapPea, and neither has an instance. **They are not instance-free for
the same reason** — see the ⚠ on `FiveTwoTriangulation`'s own declaration, which
is satisfiable at a derived `vol`, where `OhtsukiAsymptotic` is not satisfiable
at all. `exists_isOhtsukiShape` below shows the shape hypothesis both of them
carry is at least met.

The dilogarithm hypothesis is stated at the **five points** the proof applies it
to (`IsKummerAtOhtsukiArgs`), not on a half plane. Two are in the upper half
plane, where `QOU.Knot.KummerRadial.kummer` already proves Kummer's identity;
`IsKummerAtOhtsukiArgs.of_upper_half_plane` reaches the other three from those,
given only that `Li₂` commutes with conjugation off the real axis. So the file
no longer depends on continuing `kummer` across the branch cut.

⚠ **(D) is stated at the conjugate-inverse shape, and that is not cosmetic.**
`FiveTwoTriangulation` lives at `y₊`, the upper-half-plane root of the *saddle*
cubic `y³ − 2y² + 3y − 1`; Ohtsuki's `y₀` is a root of the *reciprocal* cubic
`y³ − 3y² + 2y − 1`. They are different numbers —
`y₀ = 0.3376… + 0.5623…i` against `y₊ = 0.7849… + 1.3071…i` — related by
`y₊ = conj (1/y₀)` (checked to 40 digits, difference exactly `0`). Writing the
instance at `y₀` would be wrong. `conj_inv_is_five_two_shape` proves the shape
supplied is admissible, and `BlochWigner_lob_conj_inv` proves the two `D` values
agree, so the reconciliation is derived rather than asserted.

## Ohtsuki's Theorem 1.1, verbatim

From `library/ki52` §1 (the published version is `library/104171-qt-83`,
Quantum Topology; note the section text renders `π` as a glyph the extractor
drops, so `2π√−1` reads as `2 √−1` there — the `π` is present in the PDF and
is required for the constants to come out right, see the numerics below).

Let `y₀` be the unique solution with positive imaginary part of `(y−1)³ = y`,
`y₀ = 0.3376410213… + √−1·0.5622795120…`. Put `x₀ = 1 − 1/y₀`,

```
ζ = (1/2π√−1)·( Li₂(x₀y₀) + Li₂(1/(x₀y₀)) + Li₂(y₀) − Li₂(1/y₀) − Li₂(1/x₀) − π²/6 )
  = 0.4501096100… + √−1·0.4813049796…
ω = e^{√−1 π/4}·( (y₀−1)/(2y₀+1) )^{1/2}
  = 0.0901905774… − √−1·0.6499757866…
```

> **Theorem 1.1.** The asymptotic expansion of the Kashaev invariant `⟨5₂⟩_N`
> of the `5₂` knot is given by the following form,
> `⟨5₂⟩_N = e^{Nζ}·N^{3/2}·ω·(1 + Σ_{i=1}^{d} κ_i·(2√−1/N)^i + O(1/N^{d+1}))`,
> for any `d`, where `κ_i` is some constant given by a polynomial in `y₀` with
> rational coefficients; in particular `κ₁` is given by
> `κ₁ = ((37/4)y₀² − (31/6)y₀ + 35/8)/(2y₀+1)³ + 1 = (1650y₀² − 3498y₀ + 2197)/12696 + 1`
> `   = 1.0537470859… − √−1·0.1055728779…`

## What this file assumes, and why it is less than the theorem

`OhtsukiAsymptotic` below assumes only the `d = 0` truncation — the ratio
tends to `1`. That is strictly **weaker** than Theorem 1.1, which is the right
direction for an assumed input: the volume conjecture needs only the leading
exponential, so assuming the full Poincaré expansion would be assuming more
than the conclusion requires. The `κ_i` play no part in the derivation; `κ₁`
appears below only as evidence that the transcription is faithful.

## The prefactor is explicit — so `ω ≠ 0` is a theorem, not a hypothesis

This is the concrete gain over the previous version of this file. Ohtsuki does
not leave `ω` as an unknown constant; he computes it. Squaring his formula
kills the branch ambiguity:

```
ω² = e^{√−1 π/2}·(y₀−1)/(2y₀+1) = √−1·(y₀−1)/(2y₀+1)
```

a **rational function of `y₀` times `i`** — no square root, no dilogarithm, no
analysis. So the class states `ω² = ohtsukiOmegaSq y` rather than carrying a
bare `ω ≠ 0` field, and non-vanishing is then derived (`omega_ne_zero`) from
the cubic alone. One hypothesis became a proof.

Stating the square rather than `ω` itself is also faithful rather than merely
convenient: the printed `ω` is the *negative* of the principal branch of
`e^{iπ/4}((y₀−1)/(2y₀+1))^{1/2}` (checked numerically), so `ω` is only pinned
up to sign by Ohtsuki's own formula. That is the same `±` that appears in
Ohtsuki–Takata's `ω²(D) = ±τ(K)/(2√−1)`.

## Numerical verification of the transcription

Every constant above was recomputed at 120 decimal digits from the polished
root of the cubic (residual `1.9e-121`) before this file was written:

* `y₀`, `ζ`, `ω`, `κ₁` reproduce Ohtsuki's printed digits;
* `2π·Re ζ = Vol(5₂)` and `2π·Im ζ = 3.024128376509301659719951…`, the
  Chern–Simons half, against `computations/substrate/knot_volumes.py`;
* three independent routes to `Vol(5₂)` — the five-term `Li₂` sum, Bloch–Wigner
  via `Im Li₂`, and the pure Lobachevsky sum that `BlochWigner_lob` actually
  uses — agree to 121 digits;
* `κ₁`'s two printed forms agree, and agree with the printed value: this is a
  real check on the transcription, since dropping the trailing `+ 1` from
  either form would have moved the answer by a whole unit;
* `2√−1·ω² = −2(y₀−1)/(2y₀+1) = 0.2344867660… − √−1·0.8286683659…`.

A numerical check is not a proof. It was, however, the thing that caught the
error: the `hinv` hypothesis (B) used to carry was refuted by exactly this kind
of check before any Lean was written — see the ⚠ block on
`ohtsuki_sum_im_eq_three_blochWigner`. Numbers are not evidence *for* a
theorem; they are excellent evidence *against* a wrong one.

Both (B) and (C) are now proved.

## The tier boundary lives in the type

`OhtsukiAsymptotic` deliberately carries **no instance** (AGENTS.md §3b-tax).
Any theorem that needs the `5₂` volume conjecture must take `[OhtsukiAsymptotic
…]`, so a reader sees the assumed input in the signature instead of having to
find the knot in a status table. That is the whole point of the refactor.

**A trap this makes it easier to fall into, so it is recorded here.** Ohtsuki–
Takata (*Geom. Topol.* 19 (2015) 853–952 — note **both** authors) prove
`ω²(D) = ±τ(K)/(2√−1)` for *any* two-bridge knot, and Garoufalidis–Yoon
(arXiv:2411.03801) prove 1-loop `=` adjoint torsion for all hyperbolic
two-bridge knots. Both are **unconditional**, and both are about `ω`, not about
`ζ`. Neither says the asymptotic expansion exists. The bridge from the Hessian
invariant to the *actual* asymptotic prefactor is Ohtsuki–Takata Prop. 4.9,
gated on their Assumption 4.8 (Poisson summation + saddle point), verified in
the literature only up to 7 crossings. So for `5₂` both links are theorems,
while for `8₁₁ = b(27,10)` — two-bridge, hyperbolic, hence covered by their
Theorem 1.1 — the volume conjecture **stays open**. Citing those papers as
closing `8₁₁` would be an overstatement.

Archimedean (ℝ, ℂ).

-- Ref: [ohtsuki2016] doi:10.4171/QT/83

Archimedean step: T3 `exists_isOhtsukiShape`. The remaining 14 statement(s) of this file are one per module in the `FiveTwoOhtsukiBridge/` chain; import `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt` for all of them.

-/

namespace QOU.Archimedean.FiveTwoOhtsukiBridge
open _root_.BlochWignerLobachevsky


open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint

open _root_.BlochWignerLobachevsky


/-- **`IsOhtsukiShape` is inhabited.** Bean `qou-6x46`.

Every theorem in this file takes `IsOhtsukiShape y` as a hypothesis, directly or
as the `shape` field of `OhtsukiAsymptotic`, and until this lemma **nothing in
the corpus showed that hypothesis was satisfiable** — `exact?` could not close
`∃ y, IsOhtsukiShape y` on 2026-08-31. A conditional theorem whose condition is
not known to be met is a different and weaker object than one conditional on a
published result, and the corpus's vacuity audits exist to keep the two apart.

**Constructed, not counted.** No root-multiset or discriminant machinery:

1. the intermediate value theorem gives the real root `t ∈ [2.3, 2.4]`, since
   `p(2.3) = −0.103 < 0 < 0.344 = p(2.4)`;
2. dividing out `(y − t)` leaves `y² + (t−3)y + (t²−3t+2)`, whose discriminant is
   `−(3t² − 6t − 1)` — and `3t² − 6t − 1 > 0` for `t ≥ 2.3`, which is exactly why
   the bracket is taken there rather than at the obvious `[2,3]`: at `t = 2`
   the quantity is `−1`, so the coarse bracket does not decide the sign;
3. its two roots are then written down, and the one with `+√d` has `Im > 0`.

The division in step 2 is legitimate only modulo the cubic — the cofactor's
constant term is `1/t`, and `t² − 3t + 2 = 1/t` *is* `p(t) = 0` rearranged, so
the whole identity is one `linear_combination` against `ht`. -/
theorem exists_isOhtsukiShape : ∃ y : ℂ, IsOhtsukiShape y := by
  -- (1) the real root, by IVT on a bracket tight enough for step (2)
  obtain ⟨t, htmem, ht⟩ : ∃ t ∈ Set.Icc (2.3 : ℝ) 2.4,
      t ^ 3 - 3 * t ^ 2 + 2 * t - 1 = 0 := by
    have hcont : ContinuousOn (fun u : ℝ => u ^ 3 - 3 * u ^ 2 + 2 * u - 1)
        (Set.Icc (2.3 : ℝ) 2.4) := by fun_prop
    have hsub := intermediate_value_Icc (by norm_num : (2.3 : ℝ) ≤ 2.4) hcont
    have h0 : (0 : ℝ) ∈ Set.Icc ((2.3 : ℝ) ^ 3 - 3 * (2.3 : ℝ) ^ 2 + 2 * (2.3 : ℝ) - 1)
        ((2.4 : ℝ) ^ 3 - 3 * (2.4 : ℝ) ^ 2 + 2 * (2.4 : ℝ) - 1) := by norm_num
    obtain ⟨t, htmem, hteq⟩ := hsub h0
    exact ⟨t, htmem, hteq⟩
  obtain ⟨ht23, ht24⟩ := htmem
  -- (2) the cofactor's discriminant is strictly negative on this bracket
  have hd : 0 < 3 * t ^ 2 - 6 * t - 1 := by
    nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ t) (by linarith : (0 : ℝ) ≤ t - 2.3)]
  set s : ℝ := Real.sqrt (3 * t ^ 2 - 6 * t - 1) with hsdef
  have hspos : 0 < s := Real.sqrt_pos.mpr hd
  have hs2 : s ^ 2 = 3 * t ^ 2 - 6 * t - 1 := Real.sq_sqrt hd.le
  have hs2c : ((s : ℝ) : ℂ) ^ 2 = 3 * ((t : ℝ) : ℂ) ^ 2 - 6 * ((t : ℝ) : ℂ) - 1 := by
    exact_mod_cast congrArg (fun r : ℝ => ((r : ℝ) : ℂ)) hs2
  have htc : ((t : ℝ) : ℂ) ^ 3 - 3 * ((t : ℝ) : ℂ) ^ 2 + 2 * ((t : ℝ) : ℂ) - 1 = 0 := by
    exact_mod_cast congrArg (fun r : ℝ => ((r : ℝ) : ℂ)) ht
  -- (3) the root with positive imaginary part
  set y : ℂ := ((3 - t : ℝ) : ℂ) / 2 + ((s : ℝ) : ℂ) / 2 * Complex.I with hydef
  have hq : y ^ 2 + (((t : ℝ) : ℂ) - 3) * y + (((t : ℝ) : ℂ) ^ 2 - 3 * ((t : ℝ) : ℂ) + 2)
      = 0 := by
    rw [hydef]
    push_cast
    linear_combination (((s : ℝ) : ℂ) ^ 2 / 4) * Complex.I_sq - (1 / 4 : ℂ) * hs2c
  refine ⟨y, ?_, ?_⟩
  · linear_combination (y - ((t : ℝ) : ℂ)) * hq + htc
  · rw [hydef]
    simp only [Complex.add_im, Complex.div_im, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.mul_re, Complex.div_re,
      Complex.normSq_ofNat]
    norm_num
    linarith

/-! `one_sub_re_pos` (`Re(1 − y) > 0` at every non-real root of Ohtsuki's cubic) is
algebra on `ℂ` and lives in `QOU.MassTheory.FiveTwoOhtsukiConjugateShape`, with the same
name. -/

/-! ### Kummer's identity is used at five points, not on a half plane

Part (B) below applies Kummer's identity exactly five times, at the five
non-unit arguments of `ohtsukiSum`. Stating the hypothesis as
`∀ z, z.im ≠ 0 → …`, as this file did until now, therefore charged the whole
punctured plane to a hypothesis that `QOU.Knot.KummerRadial.kummer` proves only
for `Im z > 0` — and made "extend `kummer` across the real axis" look like the
blocker. Naming the five points instead does three things: it makes the
dependency auditable, it makes it dischargeable one point at a time, and it
reduces the reflection step to a *pointwise* symmetry of `Li₂`.

Measured at Ohtsuki's shape `y₀ = 0.33764102137762698702 + 0.5622795120623012439i`
(`mpmath`, 40 dps; `x₀y₀ = y₀ − 1` exactly, residual `0.0`):

```
z                        Im z       dist to [1,∞)    half plane
y₀                    +0.5622795       0.8688370        upper
x₀y₀ = y₀ − 1         +0.5622795       1.7548777        upper
1/y₀                  −1.3071413       1.3247180        lower
1/x₀                  −0.7448618       1.1509639        lower
1/(x₀y₀)              −0.7448618       2.0198009        lower
```

Three of the five are below the axis — that is the entire gap — and none is
within `0.86` of the branch cut, so nothing here is a delicate branch question.

`IsKummerAtOhtsukiArgs.of_forall` recovers the old `∀`-form, so no caller that
already had a half-plane statement is worse off. `of_upper_half_plane` is the
new content: **conjugation symmetry of `Li₂` off the real axis is enough**, and
no continuation across the cut is required, because `kummer` is then only ever
evaluated where it is already proved.

**Is the conjugation hypothesis satisfiable?** (The check the false `hinv` below
should have been given.) It is stated at `w.im ≠ 0` and *must* be: the
unrestricted `∀ w, Li₂(w̄) = conj (Li₂ w)` is false for the principal branch on
the cut, where it degenerates to `Li₂ w ∈ ℝ` — at `w = 5`, `mpmath` gives
`Li₂(5) = 1.78371916127 − 5.05619832211i`. Off the axis it holds exactly:
residual `0.0` at 40 dps at all five points above, and still `0.0` at `1e−7`
from the cut on both sides of `Re = 5`. -/

/-- **Kummer's identity at one point**: the Λ-built `BlochWigner_lob` and the
`Li₂`-built Bloch–Wigner function agree at `z`.

Split out of the old `∀`-hypothesis so the bridge can name the points it uses.
Not a convenience abbreviation — `IsKummerAtOhtsukiArgs` is the honest statement
of everything the `5₂` bridge assumes about a dilogarithm away from `z = 1`. -/
def IsKummerAt (Li₂ : ℂ → ℂ) (z : ℂ) : Prop :=
  BlochWigner_lob z = (Li₂ z).im + Complex.arg (1 - z) * Real.log ‖z‖

/-- **The five points.** Exactly the Kummer instances
`ohtsuki_sum_im_eq_three_blochWigner` consumes, one per non-unit argument of
`ohtsukiSum`.

`z = 1` is deliberately absent: it is handled by the separate `hone`, because
there the identity holds only through Lean's `arg 0 = 0` convention. -/
structure IsKummerAtOhtsukiArgs (Li₂ : ℂ → ℂ) (y : ℂ) : Prop where
  /-- at `x₀y₀ = y₀ − 1` — upper half plane. -/
  at_xy : IsKummerAt Li₂ (xOf y * y)
  /-- at `1/(x₀y₀)` — lower half plane. -/
  at_inv_xy : IsKummerAt Li₂ (1 / (xOf y * y))
  /-- at `y₀` — upper half plane. -/
  at_y : IsKummerAt Li₂ y
  /-- at `1/y₀` — lower half plane. -/
  at_inv_y : IsKummerAt Li₂ (1 / y)
  /-- at `1/x₀` — lower half plane. -/
  at_inv_x : IsKummerAt Li₂ (1 / xOf y)

-- `xOf_im_ne_zero`, `xOf_mul_self_im_ne_zero`, `saddle_root_conj_inv`, `conj_inv_im_pos`
-- and `conj_inv_is_five_two_shape` are algebra on `ℂ`: `QOU.MassTheory.FiveTwoOhtsukiConjugateShape`.

end QOU.Archimedean.FiveTwoOhtsukiBridge
