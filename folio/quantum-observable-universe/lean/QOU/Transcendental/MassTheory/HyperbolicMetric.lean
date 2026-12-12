/-
# HyperbolicMetric.lean — the GENUINE hyperbolic path-length metric on `H³`, and
# the engine that DERIVES isometry-invariance.

This file replaces an *adoption* with a *construction*.  Elsewhere in the corpus
the hyperbolic geometry of the upper half-space model is introduced by fiat:
`HyperbolicVolume.hypVolume := dx dy dz / z³` names the volume, `hypAngle` names
the angle, and `GeodesicFaceH3` / `IdealBoundaryGeodesicPlane` name the geodesic
faces by citing Thurston's classification.  Here the **distance** is built from
the ground up as the infimum of hyperbolic path lengths, and the two boundary
isometries (a vertical reflection, an inversion in a boundary sphere) are then
*derived* to preserve it — no metric, angle, or isometry adoption is needed for
`dH`.

## What is built

* `pathLenH γ a b := ∫⁻ t in [a,b], ‖γ'(t)‖ / γ(t)_z` — the hyperbolic length of
  a path, the Riemannian line element `ds = ‖dx‖ / z` integrated (Thurston GT3M
  Ch. 2 §2.3, p. 12: `ds² = (dx²+dy²+dz²)/z²`).
* `AdmissiblePath γ x y` — a differentiable path in `H³` from `x` to `y`.
* `dH x y := ⨅ over admissible γ, pathLenH γ 0 1` — the hyperbolic distance, a
  DERIVED object (an infimum of lengths), not an adopted `ds²`.

## What is PROVED here (sorry-free)

* `dH_self` — `dH x x = 0` (the constant path realises length `0`).
* `dH_comm` — `dH x y = dH y x` (symmetry).  DERIVED (no longer a bean): the
  reverse path `t ↦ γ(1−t)` is admissible with equal hyperbolic length, the length
  equality resting on the antitone one-dimensional change of variables
  (`reflect_lintegral_Icc`, from Mathlib's `JacobianOneDim` reflection Jacobian —
  which sidesteps the `IsNegInvariant` route and needs no measurability of the
  integrand).  So `dH y x ≤ pathLenH γ` for every admissible `γ : x → y`, hence
  `dH y x ≤ dH x y`; symmetric.
* `IsDHIsometry φ` + its methods — **the isometry engine.**  A map `φ` that is
  *conformal with the same factor on the height* — Fréchet derivative `Dφ(p)`
  scaling every tangent vector by `lam(p)` and height by the SAME `lam(p)` —
  preserves the line element `‖v‖/z` POINTWISE (`speed_comp`), hence preserves
  `pathLenH` (`pathLenH_comp`), hence `dH` (`dH_le`; `dH_eq` for involutions).
  This is the single reusable interface that Files `HyperbolicIsometryReflection`
  (`lam ≡ 1`) and `HyperbolicIsometryInversion` (`lam = R²/‖p-c‖²`) instantiate,
  and that `HyperbolicGeodesic`'s totally-geodesic classification consumes.

  The pointwise cancellation is the mathematical content: for the reflection the
  factor is `1` on both norm and height; for the inversion the conformal factor
  `R²/‖p-c‖²` and the height factor are literally the SAME real number, so the
  ratio `‖v‖/z` is untouched.  No change of variables, no cited geometry.

## What is NOT proved here (honest walls, tracked as a bean, NOT stubbed)

These are the remaining pseudometric axioms.  Per AGENTS.md ("if you cannot close
a derivation, CREATE A BEAN — not a `sorry`"), they are NOT stated as sorried
theorems: this file stays 100 % sorry-free, and the gap is tracked in bean
`qou-322e`.  None is needed for the isometry results (pure pointwise congruences)
or the geodesic classification.  `dH_comm` and `dH_triangle` have since been
CLOSED (below), and separation is now CLOSED too: `dH_eq_zero_eq` in
`QOU.Archimedean.HyperbolicMetricSeparation` (sorry-free). The notes below record
the route as it stood when this file was written.

* Separation `dH x y = 0 → x = y` is **half proved**: the *height coordinate*
  is CLOSED unconditionally — `dH_eq_zero_height` derives `y₂ = x₂` from the
  vertical lower bound `dH x y ≥ |log(y₂/x₂)|` (`dH_ge_logHeight`,
  `pathLenH_ge_logHeight`), via the FTC applied to `t ↦ log(γ(t)₂)`.  Finite
  length makes `deriv γ` integrable (`hasFiniteIntegral_iff_ofReal`), defeating
  the Cantor obstruction; `measurable_deriv` supplies measurability with no
  global-differentiability hypothesis.  The *horizontal coordinates* remain
  open (bean `qou-v8u3`): they need the height bound `γ(t)₂ ≤ x₂·e^L` (FTC on
  `[0,t]`) plus the infimum-sequence argument `‖y_h − x_h‖ ≤ x₂·e^L·L → 0`.
  This vertical half is unconditional — independent of the sibling z-axis route
  (`HyperbolicGeodesicZAxis`), which reaches separation only through the
  `HypMinimizerUnique` conjecture.

The carrier is `EuclideanSpace ℝ (Fin 3)` (NOT the plain `Fin 3 → ℝ` of
`HyperbolicVolumeMeasure`, whose Haar/Lebesgue structure needs the sup-free Pi
type): the metric needs the *inner product* — norms of tangent vectors and the
inversion's conformal derivative — which only the Euclidean structure carries.
`upperH` here is the same predicate `{p | 0 < p 2}` transported to that carrier.

Archimedean (ℝ): `‖·‖`, `deriv`, ordering `0 < z` — §7c.

  -- Ref: [thurston1978] Ch. 2 §2.3 p. 12 (the metric `ds² = (dx²+dy²+dz²)/z²`)
  -- Ref: [milnor1982] §1 (upper half-space model, isometries by boundary inversion)
  -- Ref: [leitner2026] beans qou-473l (T2), qou-idvt (T2), qou-322e (metric-axiom walls)

Archimedean step: T3 `mem_upperH`. The remaining 34 statement(s) of this file are one per module in the `HyperbolicMetric/` chain; import `QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight` for all of them.

-/

import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set

open scoped ENNReal


/-- The carrier of the upper half-space model: `ℝ³` with its Euclidean inner
product (needed for tangent-vector norms and the inversion's conformal
derivative). -/
abbrev E := EuclideanSpace ℝ (Fin 3)

/-- **Upper half-space** `H³ = {(x,y,z) : z > 0}`, the same predicate as
`HyperbolicVolume.upperHalfSpace` on the Euclidean carrier. -/
def upperH : Set E := {p | 0 < p 2}

@[simp] theorem mem_upperH {p : E} : p ∈ upperH ↔ 0 < p 2 := Iff.rfl

/-- **Hyperbolic path length** `∫ ‖γ'(t)‖ / γ(t)_z dt` over `[a,b]`: the
Riemannian line element `ds = ‖dx‖ / z` of `ds² = (dx²+dy²+dz²)/z²` integrated
along `γ`.  Written with the real ratio inside `ENNReal.ofReal` so that the
conformal cancellation of the isometry engine is an elementary real identity. -/
noncomputable def pathLenH (γ : ℝ → E) (a b : ℝ) : ℝ≥0∞ :=
  ∫⁻ t in Set.Icc a b, ENNReal.ofReal (‖deriv γ t‖ / (γ t) 2)

/-- **An admissible path** from `x` to `y`: a path landing in `H³` on `[0,1]`,
differentiable there, with the right endpoints.  Differentiability on `[0,1]`
(not merely continuity) is what makes `pathLenH` measure the honest length — a
continuous-only class admits length-`0` Cantor paths between distinct points. -/
structure AdmissiblePath (γ : ℝ → E) (x y : E) : Prop where
  source : γ 0 = x
  target : γ 1 = y
  mem : ∀ t ∈ Set.Icc (0 : ℝ) 1, γ t ∈ upperH
  diff : ∀ t ∈ Set.Icc (0 : ℝ) 1, DifferentiableAt ℝ γ t

/-- **The hyperbolic distance** `dH x y`: the infimum of hyperbolic lengths over
admissible paths from `x` to `y`.  A DERIVED object — an infimum of the line
element — not an adopted metric tensor. -/
noncomputable def dH (x y : E) : ℝ≥0∞ :=
  ⨅ γ, ⨅ _ : AdmissiblePath γ x y, pathLenH γ 0 1

/-- **Conformal height-scaling data for `φ`.**  A choice of derivative field `Dφ`
and conformal factor `lam` witnessing that `φ` is, on `H³`, differentiable with a
derivative that scales every tangent norm by `lam(p)` and scales the height
coordinate by the SAME `lam(p)`.  Carries data (`Dφ`, `lam`), so it is a
`structure`, not a `Prop`. -/
structure IsDHIsometry (φ : E → E) where
  /-- the Fréchet derivative field of `φ`. -/
  Dφ : E → (E →L[ℝ] E)
  /-- the conformal factor. -/
  lam : E → ℝ
  hderiv : ∀ p ∈ upperH, HasFDerivAt φ (Dφ p) p
  hlam : ∀ p ∈ upperH, 0 < lam p
  hconf : ∀ p ∈ upperH, ∀ v, ‖Dφ p v‖ = lam p * ‖v‖
  hheight : ∀ p ∈ upperH, (φ p) 2 = lam p * (p 2)


/-- Smooth monotone reparametrisation profile `s(t) = 3t² − 2t³`. -/
noncomputable def sprof (t : ℝ) : ℝ := 3 * t ^ 2 - 2 * t ^ 3

theorem sprof_zero : sprof 0 = 0 := by unfold sprof; ring

theorem sprof_one : sprof 1 = 1 := by unfold sprof; ring


/-- `sprof` maps `[0,1]` into `[0,1]`: `sprof w = w²(3−2w) ≥ 0` and
`1 − sprof w = (1−w)²(1+2w) ≥ 0`. -/
theorem sprof_mem {w : ℝ} (hw : w ∈ Set.Icc (0:ℝ) 1) : sprof w ∈ Set.Icc (0:ℝ) 1 := by
  obtain ⟨h0, h1⟩ := hw
  constructor
  · have : sprof w = w ^ 2 * (3 - 2 * w) := by unfold sprof; ring
    rw [this]; have : (0:ℝ) ≤ 3 - 2 * w := by linarith
    positivity
  · have : (1:ℝ) - sprof w = (1 - w) ^ 2 * (1 + 2 * w) := by unfold sprof; ring
    nlinarith [sq_nonneg (1 - w), h0, h1]


/-- The zero-speed reparametrised concatenation of `γ` and `δ`. -/
noncomputable def concat (γ δ : ℝ → E) (t : ℝ) : E :=
  if t ≤ 1/2 then γ (sprof (2*t)) else δ (sprof (2*t - 1))


/-- Left branch as a standalone function. -/
noncomputable def concatL (γ : ℝ → E) : ℝ → E := fun s => γ (sprof (2*s))

/-- Right branch as a standalone function. -/
noncomputable def concatR (δ : ℝ → E) : ℝ → E := fun s => δ (sprof (2*s - 1))


theorem concat_eq_L (γ δ : ℝ → E) {t : ℝ} (ht : t ≤ 1/2) :
    concat γ δ t = concatL γ t := by simp only [concat, concatL, if_pos ht]


theorem concat_eq_R (γ δ : ℝ → E) {t : ℝ} (ht : ¬ t ≤ 1/2) :
    concat γ δ t = concatR δ t := by simp only [concat, concatR, if_neg ht]


/-- On `[1/2, ∞)` the concatenation agrees with the right branch, using the
join-matching `γ 1 = δ 0`. -/
theorem concat_eq_R_ge (γ δ : ℝ → E) (hmatch : γ 1 = δ 0) {t : ℝ} (ht : 1/2 ≤ t) :
    concat γ δ t = concatR δ t := by
  rcases eq_or_lt_of_le ht with h | h
  · subst h
    rw [concat_eq_L γ δ (le_refl _)]
    simp only [concatL, concatR]
    rw [show (2:ℝ)*(1/2) = 1 by norm_num, sprof_one, show (1:ℝ) - 1 = 0 by norm_num,
       sprof_zero, hmatch]
  · exact concat_eq_R γ δ (by linarith)


/-- Component `p ↦ p i` as a continuous linear functional on `E`. -/
noncomputable def coordCLM (i : Fin 3) : E →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj i).comp (EuclideanSpace.equiv (Fin 3) ℝ).toContinuousLinearMap


/-- `|p i| ≤ ‖p‖` in Euclidean space. -/
theorem abs_coord_le_norm (p : E) (i : Fin 3) : |p i| ≤ ‖p‖ := by
  have hle : |p i| ^ 2 ≤ ‖p‖ ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq, ← Real.norm_eq_abs]
    exact Finset.single_le_sum (f := fun j => ‖p j‖ ^ 2) (fun j _ => sq_nonneg _)
      (Finset.mem_univ i)
  nlinarith [abs_nonneg (p i), norm_nonneg p]



namespace IsDHIsometry


variable {φ : E → E} (h : IsDHIsometry φ)

include h


/-- A conformal height-scaling map sends `H³` into `H³` (the height stays
positive: `lam·z > 0`). -/
theorem maps {p : E} (hp : p ∈ upperH) : φ p ∈ upperH := by
  rw [mem_upperH, h.hheight p hp]; exact mul_pos (h.hlam p hp) hp

end IsDHIsometry

end QOU.Archimedean.HyperbolicMetric
