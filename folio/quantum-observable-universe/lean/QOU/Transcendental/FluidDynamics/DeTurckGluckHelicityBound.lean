import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.MeanInequalities
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# DeTurck–Gluck, Theorem 7: upper bounds for the Biot–Savart operator and helicity

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space* (report version), §13, Thm 7, p. 33
--   (`sections/sec-012-13-upper-bounds-for-helicity-in-r3-s3-and-h3.md` l. 12–78).
-- Ref: [cantarella-deturck-gluck2000] J. Cantarella, D. DeTurck, H. Gluck, *Upper bounds for
--   the writhing of knots and the helicity of vector fields* (2000) — the `ℝ³` proof.

## Statement

`Ω` a compact smoothly bounded subdomain of `ℝ³`, `S³` or `H³`; `R = R(Ω)` the radius of a ball
of the same volume; `V` a smooth vector field on `Ω`. With
`BS(V)(y) = ∫_Ω P_{yx}V(x) × ∇_y φ(x, y) dx` (`P_{yx} = id` in `ℝ³`) and the `L²(Ω)` norm,
`|BS(V)| ≤ N(R)|V|`, where `N(R) = R` (`ℝ³`), `(1/π)(2(1 − cos R) + (π − R) sin R)` (`S³`),
`sinh R` (`H³`); hence `|H(V)| ≤ N(R)|V|²`, `H(V) = ⟨BS(V), V⟩`. Kernels:
`φ(α) = −1/(4πα)` (`ℝ³`), `−(1/4π²)(π − α) csc α` (`S³`), `−(1/4π) csch α` (`H³`).

## The `ℝ³` clause, with Mathlib

`ℝ³ = EuclideanSpace ℝ (Fin 3)` with Lebesgue measure; `×` is `crossProduct`;
`∇_y φ(|x − y|) = (y − x)/(4π|y − x|³)`; `BS` is a Bochner set integral (`biotSavart`).
`DeTurckGluckR3` is the `ℝ³` clause as a named Prop. It is proved in `DeTurckGluckR3/NormBound.lean`
(`deTurckGluckR3`), and the bound for the helicity in `DeTurckGluckR3/HelicityBound.lean`.

**Reading chosen (a stronger statement).** "Compact, smoothly bounded" is replaced by "compact of
positive volume", and "smooth" by "continuous on `Ω`": Mathlib has no smoothly bounded domains,
and the `ℝ³` proof (Schur's test with the kernel `1/(4π|x − y|²)` plus the rearrangement bound
`sup_y ∫_Ω dx/(4π|x−y|²) ≤ ∫_{B_R} dx/(4π|x|²) = R`) uses only that `Ω` has finite positive
measure and `V ∈ L²(Ω)`. So the Prop is a strengthening of the source's clause, still true by the
same proof. The norm bound is stated squared, `∫_Ω |BS V|² ≤ R² ∫_Ω |V|²`.

**Proved here.** `helicity_bound_of_norm_bound`: the "hence" clause, `|H(V)| ≤ N |V|²`, follows
from `|BS(V)|² ≤ N² |V|²` by Cauchy–Schwarz, for any `N ≥ 0`, given `BS(V), V ∈ L²(Ω)`. It is
geometry-free, so it serves all three clauses: `abs_helicity_le` (`ℝ³`), `abs_helicity_le_S3`
(`Sphere3/HelicityBound.lean`) and `abs_helicity_le_H3` (`HyperbolicSpace3/HelicityBound.lean`).

## The `S³` and `H³` clauses, over a foundation

Mathlib has no Riemannian parallel transport on `S³`/`H³`. `ConstCurvature3Space` carries the
space as a metric measure space with a parallelisation `TM ≅ M × ℝ³` (both spaces are
parallelisable) in which parallel transport along the minimal geodesic, `P_{yx}`, is a linear
isometry, and the unit gradient `∇_y d(x, y)`; it pins the space by its volume of balls
(`2π(R − sin R cos R)`, `R ≤ π`, on `S³`; `2π(sinh R cosh R − R)` on `H³`). `DeTurckGluckS3H3` is
the clause for it. The kernels and `N(R)` are explicit.

`DeTurckGluckS3H3` is proved for every such space in `DeTurckGluckS3H3/NormBound.lean`.

**Vacuity.** The foundation fields are free data; a degenerate parallelisation (e.g. transport
the identity on a space that is not `S³`) is excluded only as far as the ball-volume pin goes. The
actual `S³` and `H³`, with their distance, volume, parallel transport and gradient of the distance, are
`sphereSpace` (`Sphere3/DeTurckGluck.lean`) and `hyperbolicSpace` (`HyperbolicSpace3/DeTurckGluck.lean`).

**Source note.** The report says the constants should be checked against the journal version;
the `S³` and `H³` arguments are sketched only. No error found in the `ℝ³` constant `N(R) = R`.

## Base ring (§7c)

`ℝ`: vector fields, volumes and `L²` norms are real in the source.
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

/-- Euclidean `ℝ³`. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- The cross product on `ℝ³`. -/
noncomputable def cross (u v : E3) : E3 :=
  WithLp.toLp 2 (crossProduct (WithLp.ofLp u) (WithLp.ofLp v))

/-- `∫_Ω |F|²`, the squared `L²(Ω)` norm. -/
noncomputable def l2sq {M : Type*} [MeasurableSpace M] (μ : Measure M) (Ω : Set M) (F : M → E3) :
    ℝ :=
  ∫ x in Ω, ‖F x‖ ^ 2 ∂μ

/-- `H(V) = ⟨BS(V), V⟩ = ∫_Ω BS(V) · V`. -/
noncomputable def helicity {M : Type*} [MeasurableSpace M] (μ : Measure M) (Ω : Set M)
    (B V : M → E3) : ℝ :=
  ∫ x in Ω, inner ℝ (B x) (V x) ∂μ

/-! ## The `ℝ³` clause -/

/-- `∇_y φ(|x − y|)` for `φ(α) = −1/(4πα)`: `(y − x)/(4π|y − x|³)`. -/
noncomputable def gradKernelR3 (x y : E3) : E3 :=
  ((4 * π) ⁻¹ * ‖y - x‖⁻¹ ^ 3) • (y - x)

/-- `BS(V)(y) = ∫_Ω V(x) × ∇_y φ(x, y) dx` on `ℝ³`. -/
noncomputable def biotSavart (Ω : Set E3) (V : E3 → E3) (y : E3) : E3 :=
  ∫ x in Ω, cross (V x) (gradKernelR3 x y)

/-- **DeTurck–Gluck Thm 7, the `ℝ³` clause** (weakened hypotheses, so a stronger statement; see
the module docstring): for `Ω ⊂ ℝ³` compact of positive volume, `R > 0` the radius of a ball of
the same volume, and `V` continuous on `Ω`, `|BS(V)|_{L²(Ω)} ≤ R |V|_{L²(Ω)}`.

Cited result: 0406276v1#theorem:7 -/
def DeTurckGluckR3 : Prop :=
  ∀ (Ω : Set E3), IsCompact Ω → 0 < volume Ω →
    ∀ R : ℝ, 0 < R → volume (Metric.ball (0 : E3) R) = volume Ω →
      ∀ V : E3 → E3, ContinuousOn V Ω →
        l2sq volume Ω (biotSavart Ω V) ≤ R ^ 2 * l2sq volume Ω V

/-! ## The helicity bound from the norm bound (proved) -/

/-- **`|H(V)| ≤ N|V|²` from `|BS(V)| ≤ N|V|`** by Cauchy–Schwarz on `L²(Ω)`. -/
theorem helicity_bound_of_norm_bound {M : Type*} [MeasurableSpace M] {μ : Measure M} {Ω : Set M}
    {B V : M → E3} {N : ℝ} (hN : 0 ≤ N)
    (hB : MemLp B 2 (μ.restrict Ω)) (hV : MemLp V 2 (μ.restrict Ω))
    (h : l2sq μ Ω B ≤ N ^ 2 * l2sq μ Ω V) :
    |helicity μ Ω B V| ≤ N * l2sq μ Ω V := by
  set ν := μ.restrict Ω
  have hB' : MemLp (fun x => ‖B x‖) (ENNReal.ofReal 2) ν := by
    simpa using hB.norm
  have hV' : MemLp (fun x => ‖V x‖) (ENNReal.ofReal 2) ν := by
    simpa using hV.norm
  have hprod : Integrable (fun x => ‖B x‖ * ‖V x‖) ν := by
    exact hB.norm.integrable_mul hV.norm
  have h1 : |helicity μ Ω B V| ≤ ∫ x, ‖B x‖ * ‖V x‖ ∂ν := by
    unfold helicity
    rw [← Real.norm_eq_abs]
    refine (norm_integral_le_integral_norm _).trans ?_
    refine integral_mono_of_nonneg (Filter.Eventually.of_forall fun x => norm_nonneg _) hprod
      (Filter.Eventually.of_forall fun x => ?_)
    simpa [Real.norm_eq_abs] using abs_real_inner_le_norm (B x) (V x)
  have h2 := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := ν) Real.HolderConjugate.two_two
    (Filter.Eventually.of_forall fun x => norm_nonneg (B x))
    (Filter.Eventually.of_forall fun x => norm_nonneg (V x)) hB' hV'
  have hsq : ∀ F : M → E3, ∫ x, ‖F x‖ ^ (2 : ℝ) ∂ν = l2sq μ Ω F := fun F => by
    unfold l2sq; congr 1; funext x; exact Real.rpow_two _
  rw [hsq, hsq] at h2
  have hA0 : 0 ≤ l2sq μ Ω B := integral_nonneg fun x => by positivity
  have hV0 : 0 ≤ l2sq μ Ω V := integral_nonneg fun x => by positivity
  have h3 : l2sq μ Ω B ^ (1 / 2 : ℝ) ≤ N * l2sq μ Ω V ^ (1 / 2 : ℝ) := by
    rw [← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow]
    calc Real.sqrt (l2sq μ Ω B) ≤ Real.sqrt (N ^ 2 * l2sq μ Ω V) := Real.sqrt_le_sqrt h
      _ = N * Real.sqrt (l2sq μ Ω V) := by
        rw [Real.sqrt_mul (sq_nonneg N), Real.sqrt_sq hN]
  calc |helicity μ Ω B V| ≤ _ := h1
    _ ≤ _ := h2
    _ ≤ N * l2sq μ Ω V ^ (1 / 2 : ℝ) * l2sq μ Ω V ^ (1 / 2 : ℝ) :=
      mul_le_mul_of_nonneg_right h3 (by positivity)
    _ = N * l2sq μ Ω V := by
      rw [mul_assoc, ← Real.rpow_add' hV0 (by norm_num)]
      norm_num

/-! ## The `S³` and `H³` clauses, over a foundation -/

/-- The two geometries. -/
inductive Geometry
  | sphere
  | hyperbolic

/-- The Biot–Savart kernel `φ(α)`. -/
noncomputable def kernel : Geometry → ℝ → ℝ
  | .sphere, α => -(1 / (4 * π ^ 2)) * (π - α) / Real.sin α
  | .hyperbolic, α => -(1 / (4 * π)) / Real.sinh α

/-- `N(R)`. -/
noncomputable def normBound : Geometry → ℝ → ℝ
  | .sphere, R => (1 / π) * (2 * (1 - Real.cos R) + (π - R) * Real.sin R)
  | .hyperbolic, R => Real.sinh R

/-- The volume of a ball of radius `R`. -/
noncomputable def ballVolume : Geometry → ℝ → ℝ
  | .sphere, R => 2 * π * (R - Real.sin R * Real.cos R)
  | .hyperbolic, R => 2 * π * (Real.sinh R * Real.cosh R - R)

/-- **The unit 3-sphere or hyperbolic 3-space, parallelised** (foundation; Mathlib has no
Riemannian parallel transport). `M` with its geodesic distance and Riemannian volume; tangent
vectors are read in an orthonormal, orientation-compatible parallelisation `TM ≅ M × ℝ³`, so a
vector field is `M → ℝ³` and the cross product of `T_yM` is that of `ℝ³`; `transport y x` is
`P_{yx}`, parallel transport along the minimal geodesic from `x` to `y`; `gradDist x y` is
`∇_y d(x, y)`, a unit vector for `x ≠ y`. The ball volumes pin the geometry up to the radius `π` on
`S³`, and `dist_le_pi` says that there are no larger distances. Without it the bound fails: two
copies of `S³` at a constant distance close to `2π`, where the kernel is unbounded, satisfy every
other field. -/
structure ConstCurvature3Space (g : Geometry) where
  M : Type
  [metric : MetricSpace M]
  [meas : MeasurableSpace M]
  [borel : BorelSpace M]
  vol : Measure M
  transport : M → M → (E3 ≃ₗᵢ[ℝ] E3)
  transport_self : ∀ x, transport x x = LinearIsometryEquiv.refl ℝ E3
  gradDist : M → M → E3
  gradDist_norm : ∀ x y, x ≠ y → ‖gradDist x y‖ = 1
  ball_volume : ∀ x (R : ℝ), 0 < R → (g = .sphere → R ≤ π) →
    vol (Metric.ball x R) = ENNReal.ofReal (ballVolume g R)
  /-- The unit 3-sphere has diameter `π`. -/
  dist_le_pi : g = .sphere → ∀ x y : M, dist x y ≤ π

attribute [instance] ConstCurvature3Space.metric ConstCurvature3Space.meas
  ConstCurvature3Space.borel

/-- `BS(V)(y) = ∫_Ω P_{yx}V(x) × ∇_y φ(x, y) dx`, `∇_y φ(d(x, y)) = φ'(d) ∇_y d`. -/
noncomputable def biotSavartM {g : Geometry} (X : ConstCurvature3Space g) (Ω : Set X.M)
    (V : X.M → E3) (y : X.M) : E3 :=
  ∫ x in Ω, cross (X.transport y x (V x)) (deriv (kernel g) (dist x y) • X.gradDist x y) ∂X.vol

/-- **DeTurck–Gluck Thm 7, the `S³` and `H³` clauses**, relative to the space `X`: for `Ω ⊂ X`
compact of positive volume (strengthened as in `ℝ³`), `R` the radius of a ball of the same
volume, `V` continuous on `Ω`: `|BS(V)| ≤ N(R)|V|` in `L²(Ω)`.

Cited result: 0406276v1#theorem:7 -/
def DeTurckGluckS3H3 {g : Geometry} (X : ConstCurvature3Space g) : Prop :=
  ∀ (Ω : Set X.M), IsCompact Ω → 0 < X.vol Ω →
    ∀ R : ℝ, 0 < R → (g = .sphere → R ≤ π) → X.vol Ω = ENNReal.ofReal (ballVolume g R) →
      ∀ V : X.M → E3, ContinuousOn V Ω →
        l2sq X.vol Ω (biotSavartM X Ω V) ≤ normBound g R ^ 2 * l2sq X.vol Ω V

end QOU.FluidDynamics.DeTurckGluck
