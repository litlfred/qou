import Mathlib.Analysis.Meromorphic.Divisor
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Meromorphic.FactorizedRational
import Mathlib.Analysis.Calculus.LogDeriv
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# The argument principle — scaffold (PI-3, bean `qou-bmyx`)

For `f` meromorphic on a closed disc `\overline{B}(c,R)` with **no zeros or poles
on the bounding circle**, the contour integral of the logarithmic derivative
counts zeros minus poles with multiplicity:

$$\frac{1}{2\pi i}\oint_{|z-c|=R} \frac{f'(z)}{f(z)}\,dz
   \;=\; \sum_{w\in B(c,R)} \operatorname{ord}_w f
   \;=\; \#\{\text{zeros}\} - \#\{\text{poles}\}\quad(\text{with multiplicity}).$$

This is the **argument principle**. It is the least-Analysis-blocked of the three
`PentagonRigidity` infra walls (PI-1 Hadamard factorization, PI-2 elliptic
divisor-degree, PI-3 here): PI-2's degree-zero theorem and PI-1's canonical-product
zero-counting BOTH reduce to it (`elliptic_divisor_degree_zero` is now proved in
`LiouvilleThird` via the annulus version of this theorem,
`ArgumentPrincipleAnnulus`; a canonical product's zero count is this
integral applied to an entire `f`). The `f'/f`-integrand carries the *analytic*
content; the RHS is the purely-combinatorial divisor sum.

MOTIVATION (epic `qou-lbth`). The residual analytic leg of
`PentagonRigidity.uniqueUpToScalar` needs to pin the canonical minimal Faddeev
solution `phiBProd` among its elliptic multiples by counting zeros; the
argument principle is the tool that turns "a contour integral of `f'/f`" into
"an integer count of zeros", and is the shared engine under both PI-1 and PI-2.

## What is authored here — bricks vs. open core

**Elementary bricks (full proofs, Mathlib-only cone — see the verification caveat):**

* `toNat_sub_toNat_neg` — the integer identity `n.toNat - (-n).toNat = n`.
* `zeroCount` / `poleCount` and `zeroCount_sub_poleCount_eq_sum_divisor` — the
  RHS bookkeeping: `#zeros - #poles = Σ ord`, decomposing the divisor sum into its
  positive (zero) and negative (pole) parts. This is the combinatorial half of the
  argument principle, complete and independent of any analysis.
* `two_pi_I_ne_zero'` — the normalization `2πi ≠ 0`, making the `(2πi)⁻¹` factor
  well-defined (Mathlib also has `Complex.two_pi_I_ne_zero`; reproved locally to
  keep the cone explicit).
* `logDeriv_zpow_sub_mul_split` — **brick 1**: the log-derivative split
  `logDeriv ((·-w)^n·g) = n·(z-w)⁻¹ + logDeriv g` (pure `logDeriv` algebra).
* `inv_two_pi_I_mul_integral_nat_sub_center_inv` — **brick 2**: the Cauchy simple-pole
  term `(2πi)⁻¹ ∮_{C(w,r)} n·(z-w)⁻¹ = n`.
* `circleIntegral_logDeriv_eq_zero_of_analyticOnNhd` — **brick 3**: the Cauchy–Goursat
  vanishing `∮_{C(w,r)} logDeriv g = 0` for `g` analytic + nonvanishing on the disc.

**Now PROVED sorry-free (the full local argument principle):**

* `residue_logDeriv_eq_order` — the **local** argument principle: for `f`
  meromorphic at `w` and analytic + nonvanishing on the punctured open neighborhood
  `U \ {w}` of the closed disc, the small-circle integral `(2πi)⁻¹ ∮_{C(w,r)} f'/f`
  equals the order `ord_w f`. **Fully sorry-free (2026-07-20):** the residue-
  computation (bricks 1–3) plus the global factorization `f = (·-w)^n·g` are both
  discharged. The factor is built explicitly, `g := (·-w)^(-n)·f` off `w` patched to
  the germ value `g₀ w` at `w` (`meromorphicOrderAt_eq_int_iff` supplies `g₀`); it
  agrees with `g₀` on a full neighborhood of `w` (removable singularity ⇒ analytic
  at `w`) and is a product of analytic nonvanishing factors away from `w`. The
  earlier pointwise-`hsmall` hypothesis was too weak to build an OPEN-neighborhood
  factor and is replaced by the honest `AnalyticOnNhd`/no-other-zeros pair — exactly
  what a real argument-principle setup provides.

**Now PROVED sorry-free (2026-07-20 — the global statements, via factorization):**

* `argument_principle` — the global statement (contour integral = divisor sum), **proved
  fully sorry-free** via the **global Weierstrass factorization**
  `MeromorphicOn.extract_zeros_poles`: on the closed disc,
  `f = (∏ᶠ_w (·-w)^{ord_w f}) · g` with `g` analytic and nonvanishing, so
  `logDeriv f = Σ_w (ord_w f)·(·-w)⁻¹ + logDeriv g` on the bounding circle `C(c,R)`.
  Then `∮_{C(c,R)} logDeriv f = Σ_w (ord_w f)·2πi + 0` — the analytic part vanishes by
  Cauchy–Goursat (`circleIntegral_logDeriv_eq_zero_of_analyticOnNhd`) and each bare simple
  pole gives `∮_{C(c,R)} (z-w)⁻¹ = 2πi` for **every interior** `w`
  (`circleIntegral.integral_sub_inv_of_mem_ball`). This route needs **no** contour
  deformation, so the off-centre / multi-puncture difficulty never arises. The
  hypotheses `∀ u, ord_u f ≠ ⊤` and `divisor.support.Finite` (needed by
  `extract_zeros_poles`) are discharged from `hf` + a boundary witness + connectedness
  (`exists_meromorphicOrderAt_ne_top_iff_forall`) and disc compactness
  (`locallyFinsuppWithin.finiteSupport`).
* `entire_zero_count` — the PI-3 **canonical-product application**, **proved sorry-free**
  by specializing `argument_principle` to entire `f`: no poles ⇒ `divisor ≥ 0`
  (`AnalyticAt.meromorphicOrderAt_nonneg`), so `Σ ord = zeroCount`.

**Supporting lemmas (all sorry-free):**

* `residue_logDeriv_eq_order` — the **local** argument principle (per-puncture residue
  `(2πi)⁻¹ ∮_{C(w,r)} f'/f = ord_w f`). Retained as an independently useful lemma; it is
  no longer needed by `argument_principle`, which now factors globally rather than
  deforming onto small circles.
* `circleIntegrable_sum_simple_poles` / `circleIntegral_sum_simple_poles` — the sum side:
  a finite sum of interior simple poles is circle-integrable and integrates to
  `Σ_u a_u·2πi` (off-centre Cauchy pole integral, applied term by term).

## Why the contour-deformation gap was dissolved, not closed

An earlier revision isolated a single `sorry` — `residue_theorem_deformation`, the
multiply-connected (off-centre / multi-hole homology) contour deformation
`∮_{C(c,R)} h = Σ_w ∮_{C(w,ρ w)} h` for *general* analytic `h`. That deformation is a
**genuine Mathlib v4.24.0 gap** (below), and it is **not** needed for the argument
principle: `logDeriv f` is not an arbitrary `h`, and the global factorization route
above computes `∮_{C(c,R)} logDeriv f` directly. The deformation lemma was therefore
**removed** in favour of the factorization proof, and the file is now sorry-free. (The
general-`h` residue-sum deformation remains genuinely absent from Mathlib and would still
require a winding-number / homology engine to state and prove; it is simply unnecessary
here. The same factorization route is boundary-shape-agnostic: a *rectangular* outer
contour argument principle follows identically via the rectangle Cauchy integral formula
+ `integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`, with no crosscut
deformation.)

## Mathlib v4.24.0 gap — exactly what is present vs. absent

Present (and used here): the Cauchy integral formula and the off-centre bare-pole integral
`circleIntegral.integral_sub_inv_of_mem_ball` (`∮_{C(c,R)} (z-w)⁻¹ = 2πi`, any interior
`w`), Cauchy–Goursat `circleIntegral_eq_zero_of_differentiable_on_off_countable`, the
global Weierstrass factorization `MeromorphicOn.extract_zeros_poles`
(`Analysis/Meromorphic/FactorizedRational`), `MeromorphicOn.divisor`
(`divisor_apply`, `finiteSupport`), `meromorphicOrderAt`
(`exists_meromorphicOrderAt_ne_top_iff_forall`), and `logDeriv`
(`logDeriv_prod`, `logDeriv_fun_zpow`). The *concentric* annulus deformation
`circleIntegral_eq_of_differentiable_on_annulus_off_countable` is present but **not
needed** by this route.

Absent (and now avoided): `Complex.residue`, `windingNumber`, and every off-centre /
keyhole / multi-hole **homology** contour-deformation lemma (re-verified 2026-07-20 by
`#check` and an olean declaration sweep of `Analysis/Complex/CauchyIntegral` +
`MeasureTheory/Integral/CircleIntegral`: only the concentric annulus deformation, the
single on-disc Cauchy integral formula, and the rectangle vanishing are present).
The earlier design routed the argument principle through this missing engine; the
factorization route removes that dependence entirely.

-- Ref: [leitner2026] Argument principle / residue of the logarithmic derivative;
--   standard complex analysis (Ahlfors, *Complex Analysis*, Ch. 5 §2; Conway
--   VI.1). Proved here via the Weierstrass zero/pole factorization route. See
--   docs/audits/2026-07-20-argument-principle-scaffold.md.

## VERIFICATION STATUS (STRICT, honest)

**COMPILE-VERIFIED `lean`-direct, exit 0, SORRY-FREE** (2026-07-20, this environment;
the Analysis oleans present — `Complex.CauchyIntegral`, `CircleIntegral`,
`Meromorphic/*` incl. `FactorizedRational`, `Calculus/LogDeriv` — suffice to elaborate
the import cone via `LEAN_PATH` over the package olean dirs). **Every declaration in this
file is sorry-free**; `#print axioms argument_principle` and
`#print axioms entire_zero_count` report only `[propext, Classical.choice, Quot.sound]`
(no `sorryAx`). The former single topological `sorry` (`residue_theorem_deformation`) was
**eliminated** by re-proving `argument_principle` through the global factorization
`MeromorphicOn.extract_zeros_poles` rather than a contour deformation; the deformation
lemma is gone. A full `lake build QOU` on a host with the complete Analysis cone remains
the CI gate.

Archimedean step: T3 `two_pi_I_ne_zero'`. The remaining 8 statement(s) of this file are one per module in the `ArgumentPrinciple/` chain; import `QOU.Transcendental.MathlibExt.ArgumentPrinciple.EntireZeroCount` for all of them.
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-! ### Combinatorial brick: `#zeros − #poles = Σ ord` (analysis-free) -/

/-- **The integer split identity** `n = n⁺ − n⁻`, i.e. `n.toNat − (−n).toNat = n`.
For `n ≥ 0` this is `n − 0`; for `n < 0` it is `0 − (−n)`. This is the per-point
statement that a divisor value (zero-order minus pole-order) decomposes into a
zero contribution and a pole contribution. -/
theorem toNat_sub_toNat_neg (n : ℤ) : (n.toNat : ℤ) - ((-n).toNat : ℤ) = n := by
  omega

/-- **Zero count**: the sum of positive divisor values (orders of zeros) over a
finite set `S` of points. With `S` = the divisor's support inside a region, this is
`#zeros` counted with multiplicity. -/
def zeroCount (D : ℂ → ℤ) (S : Finset ℂ) : ℕ := ∑ w ∈ S, (D w).toNat

/-- **Pole count**: the sum of the magnitudes of negative divisor values (orders of
poles). With `S` = the divisor support inside a region, this is `#poles` counted
with multiplicity. -/
def poleCount (D : ℂ → ℤ) (S : Finset ℂ) : ℕ := ∑ w ∈ S, ((-(D w)).toNat)

/-- **The RHS of the argument principle, combinatorially.** For any ℤ-valued
divisor `D` and finite support set `S`, `#zeros − #poles = Σ ord`:
`(zeroCount D S) − (poleCount D S) = ∑_{w∈S} D w`. This is the whole right-hand
side, complete and analysis-free — the argument principle's remaining content is
entirely the *left*-hand (contour-integral) side. -/
theorem zeroCount_sub_poleCount_eq_sum_divisor (D : ℂ → ℤ) (S : Finset ℂ) :
    (zeroCount D S : ℤ) - (poleCount D S : ℤ) = ∑ w ∈ S, D w := by
  simp only [zeroCount, poleCount, Nat.cast_sum]
  rw [← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl (fun w _ => toNat_sub_toNat_neg (D w))

/-! ### Normalization brick: `2πi ≠ 0` -/

/-- **The Cauchy normalization `2πi ≠ 0`.** Makes the `(2πi)⁻¹` prefactor of the
argument principle a genuine inverse (Mathlib: `Complex.two_pi_I_ne_zero`; reproved
locally to keep this file's cited API explicit). -/
theorem two_pi_I_ne_zero' : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
  have hpi : (Real.pi : ℂ) ≠ 0 := by
    exact_mod_cast Real.pi_ne_zero
  exact mul_ne_zero (mul_ne_zero two_ne_zero hpi) Complex.I_ne_zero

/-! ### The local argument principle (deep core — stated open)

The single missing Mathlib brick: the residue of the logarithmic derivative at a
point equals the meromorphic order there. Everything global is this, summed.

The three lemmas below are the **sorry-free** analytic bricks the local argument
principle assembles from — the log-derivative split, the Cauchy simple-pole term,
and the Cauchy–Goursat vanishing of the analytic part. Only the *global
factorization on the closed disc* (extending the germ `meromorphicOrderAt_eq_int_iff`
gives to a nonvanishing analytic `g` on a neighborhood of the disc) remains open. -/

/-! ### The residue-SUM engine — via global zero/pole extraction (no contour deformation)

The argument principle is assembled here **without** any multiply-connected contour
deformation. The classical "deform the big contour onto small circles around each
puncture" route needs a homology/winding engine that Mathlib v4.24.0 lacks
(`Complex.residue`, `windingNumber`, and every off-centre / keyhole contour-deformation
lemma are absent — verified 2026-07-20 by `#check`; only the *concentric* annulus
deformation `circleIntegral_eq_of_differentiable_on_annulus_off_countable` and the
on-disc Cauchy integral formula are present). Instead we use the **global Weierstrass
factorization** `MeromorphicOn.extract_zeros_poles`: on the closed disc,
`f = (∏ᶠ_w (·-w)^{ord_w f}) · g` with `g` analytic and nonvanishing, so
`logDeriv f = Σ_w (ord_w f)·(·-w)⁻¹ + logDeriv g` on the bounding circle. The
off-centre difficulty dissolves because the Cauchy integral of a *bare* simple pole
`∮_{C(c,R)} (z-w)⁻¹ = 2πi` holds for **every** interior `w ∈ B(c,R)`
(`circleIntegral.integral_sub_center_inv`'s off-centre companion
`circleIntegral.integral_sub_inv_of_mem_ball`), and the analytic part integrates to `0`
by Cauchy–Goursat. Summing over the finite divisor support gives the argument principle
directly — **fully sorry-free**. -/

/-! ### The global argument principle — PROVED sorry-free (via global factorization) -/

/-! ### PI-3 canonical-product application: zero-counting for entire `f` -/

end ArgumentPrinciple
