import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Geometry.Manifold.ContMDiff.Defs
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Sign.Basic

/-!
# Khesin 2003, Theorem 2.5, with the linking number defined

Nothing is left free. The file states four results. The first is proved, on closed manifolds, in
`KhesinClosed.Theorem25` (`khesin_theorem_2_5`). That proof does not use the other three, which are
not proved.
* `KhesinTheorem25`: the source's theorem, for orbits closed by a suitable system of paths, and
  for shortest geodesics if the linking numbers exist for almost all pairs.
* `GeodesicsAreShort`: a linking form exists (§3.4, after Definition 3.13) for which shortest
  geodesics are short paths (Theorem 3.16, Vogel).
* `ShortPathsTheorem`: the theorem for any system of short paths, given a linking form with the
  bound `1/r²` for some Riemannian metric.
* `LimitsAgree`: the limit is the same for all such linking forms and all systems of short paths.

For shortest geodesics the linking numbers can fail to exist for a set of pairs of positive
measure. Take the Hopf field on `S³`, and a metric that is flat on a ball in which the orbits come
in along rays of a cone and go out along the opposite rays. Then the closing paths of an open set
of points, for an open set of times, all pass through the centre of the ball. Vogel
(arXiv math/0011159, Theorem 5) says that geodesics satisfy condition (iv) "by construction".

The last three are the steps of the source's proof of the first. Theorem 3.16 is not stated for every linking
form with the singularity `1/r²`: adding `d_x d_y log r²`, cut off away from the diagonal, gives
another such form, whose absolute integral over two crossing segments has no bound.

The linking number of two disjoint closed curves is the signed number of intersections of one with
a disc that spans the other (§2). Statements about large times leave out a null set of pairs
`(T₁, T₂)`, as in the source: they use the filter `large`.

The first two are for closed manifolds. With a boundary, shortest geodesics can run inside the
boundary surface and cross there for a set of pairs of positive measure. Then the linking number
that the source uses is not defined for almost all pairs. The other two allow a
boundary: a field with a flow for all times is tangent to it.

Archimedean step: T2 statements about linking integrals on a real 3-manifold
-/

set_option autoImplicit false

namespace MathlibExt.KhesinCorrected

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal

noncomputable section

abbrev E3 := EuclideanSpace ℝ (Fin 3)
abbrev E2 := EuclideanSpace ℝ (Fin 2)

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E3 H)
  (M : Type*) [TopologicalSpace M] [ChartedSpace H M]

abbrev Field := ∀ x : M, TangentSpace I x
abbrev OneForm := ∀ x : M, TangentSpace I x →L[ℝ] ℝ
abbrev ThreeForm := ∀ x : M, TangentSpace I x [⋀^Fin 3]→L[ℝ] ℝ

variable {I M}

/-- The tangent vector at `u` with the coordinates `v`, in the chart at `x₀`. -/
def chartVec (x₀ : M) (u v : E3) : TangentSpace I ((extChartAt I x₀).symm u) :=
  mfderivWithin 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u v

/-- `α(∂_v)` in the chart at `x₀`. -/
def coeff1 (α : OneForm I M) (x₀ : M) (v u : E3) : ℝ :=
  α ((extChartAt I x₀).symm u) (chartVec x₀ u v)

/-- `dα(∂_v, ∂_w)` in the chart at `x₀`. -/
def dCoeff (α : OneForm I M) (x₀ : M) (v w u : E3) : ℝ :=
  fderivWithin ℝ (coeff1 α x₀ w) (range I) u v - fderivWithin ℝ (coeff1 α x₀ v) (range I) u w

/-- `μ(a, b, c)` in the chart at `x₀`. -/
def coeff3 (μ : ThreeForm I M) (x₀ : M) (a b c u : E3) : ℝ :=
  μ ((extChartAt I x₀).symm u) ![chartVec x₀ u a, chartVec x₀ u b, chartVec x₀ u c]

/-- A `1`-form of class `C¹`. -/
def SmoothOne (α : OneForm I M) : Prop :=
  ∀ x₀ v, ContDiffOn ℝ 1 (coeff1 α x₀ v) (extChartAt I x₀).target

/-- The coordinates of the field `ξ` in the chart at `x₀`. -/
def coord (ξ : Field I M) (x₀ : M) (u : E3) : E3 :=
  mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (ξ ((extChartAt I x₀).symm u))

/-- A field of class `Cⁿ`. -/
def SmoothField (n : WithTop ℕ∞) (ξ : Field I M) : Prop :=
  ∀ x₀, ContDiffOn ℝ n (coord ξ x₀) (extChartAt I x₀).target

/-- A volume form: smooth and nowhere zero. -/
structure IsVolumeForm (μ : ThreeForm I M) : Prop where
  smooth : ∀ x₀ a b c, ContDiffOn ℝ ∞ (coeff3 μ x₀ a b c) (extChartAt I x₀).target
  ne_zero : ∀ x, μ x ≠ 0

/-- `ν` is the measure of `μ`: in every chart it has the density `|μ(e₁, e₂, e₃)|`. -/
def IsVolumeMeasure [MeasurableSpace M] (μ : ThreeForm I M) (ν : Measure M) : Prop :=
  ∀ x₀ : M, (ν.restrict (extChartAt I x₀).source).map (extChartAt I x₀) =
    (volume.restrict (extChartAt I x₀).target).withDensity fun u => ENNReal.ofReal
      |coeff3 μ x₀ (EuclideanSpace.single 0 1) (EuclideanSpace.single 1 1)
        (EuclideanSpace.single 2 1) u|

/-- `i_ξ μ = dα`. -/
def IsPotential (μ : ThreeForm I M) (ξ : Field I M) (α : OneForm I M) : Prop :=
  SmoothOne α ∧ ∀ x₀ : M, ∀ u ∈ (extChartAt I x₀).target, ∀ v w : E3,
    μ ((extChartAt I x₀).symm u) ![ξ _, chartVec x₀ u v, chartVec x₀ u w] = dCoeff α x₀ v w u

/-- `g` is the flow of `ξ`. -/
structure IsFlow (ξ : Field I M) (g : ℝ → M → M) : Prop where
  zero : ∀ x, g 0 x = x
  deriv : ∀ x t, HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => g s x) t
    ((1 : ℝ →L[ℝ] ℝ).smulRight (ξ (g t x)))

/-- The velocity of a curve. -/
def vel (a : ℝ → M) (t : ℝ) : TangentSpace I (a t) := mfderiv 𝓘(ℝ, ℝ) I a t (1 : ℝ)

/-- `a` is piecewise of class `C¹` on `[0, L]`. -/
def PiecewiseC1 (I : ModelWithCorners ℝ E3 H) (a : ℝ → M) (L : ℝ) : Prop :=
  ∃ S : Finset ℝ, ∀ s t, 0 ≤ s → s < t → t ≤ L → Disjoint (Ioo s t) (S : Set ℝ) →
    ContMDiffOn 𝓘(ℝ, ℝ) I 1 a (Icc s t)

/-- The point of the unit circle at the angle `2πr`. -/
def circ (r : ℝ) : E2 := !₂[Real.cos (2 * Real.pi * r), Real.sin (2 * Real.pi * r)]

/-- The orientation of a crossing at `F z = b s`: the sign of `μ(∂₁F, ∂₂F, b')`. -/
def crossSign (μ : ThreeForm I M) (F : E2 → M) (b : ℝ → M) (z : E2) (s : ℝ) (h : b s = F z) :
    SignType :=
  SignType.sign (μ (F z) ![mfderiv 𝓘(ℝ, E2) I F z (EuclideanSpace.single 0 1),
    mfderiv 𝓘(ℝ, E2) I F z (EuclideanSpace.single 1 1), h ▸ vel (I := I) b s])

/-- **The linking number** of the closed curves `a` on `[0, L]` and `b` on `[0, L']` is `n`: they
are disjoint, and a disc `F` that spans `a` meets `b` in finitely many points, transversally, with
the signed number `n`. -/
def IsLinkingNumber (μ : ThreeForm I M) (a : ℝ → M) (L : ℝ) (b : ℝ → M) (L' : ℝ) (n : ℤ) : Prop :=
  (∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L', a s ≠ b t) ∧
  ∃ F : E2 → M, ContinuousOn F (Metric.closedBall 0 1) ∧
    ContMDiffOn 𝓘(ℝ, E2) I 1 F (Metric.ball 0 1) ∧
    (∀ s ∈ Icc 0 L, F (circ (s / L)) = a s) ∧
    ∃ (Z : Finset (E2 × ℝ))
      (hZ : ∀ q : E2 × ℝ, q ∈ Z ↔ q.1 ∈ Metric.ball 0 1 ∧ q.2 ∈ Ico 0 L' ∧ b q.2 = F q.1),
      (∀ q ∈ Z, q.2 ≠ 0 ∧ MDifferentiableAt 𝓘(ℝ, ℝ) I b q.2 ∧
        ∀ h : b q.2 = F q.1, crossSign μ F b q.1 q.2 h ≠ 0) ∧
      n = ∑ q : Z, (crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 : ℤ)

/-! ## Riemannian metrics and shortest geodesics -/

variable (I M) in
/-- A bilinear form on each tangent space. -/
abbrev Metric2 := ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ

/-- A Riemannian metric. -/
structure IsMetric (G : Metric2 I M) : Prop where
  symm : ∀ x v w, G x v w = G x w v
  pos : ∀ x v, v ≠ 0 → 0 < G x v v
  smooth : ∀ x₀ v w, ContDiffOn ℝ ∞ (fun u => G ((extChartAt I x₀).symm u) (chartVec x₀ u v)
    (chartVec x₀ u w)) (extChartAt I x₀).target

/-- The length of a tangent vector. -/
def len (G : Metric2 I M) (x : M) (v : TangentSpace I x) : ℝ := Real.sqrt (G x v v)

/-- The length of the curve `a` on `[0, 1]`. -/
def curveLength (G : Metric2 I M) (a : ℝ → M) : ℝ≥0∞ :=
  ∫⁻ t in Icc (0 : ℝ) 1, ENNReal.ofReal (len G (a t) (vel a t))

/-- `a` is a piecewise `C¹` path from `x` to `y` on `[0, 1]`. -/
def IsPath (I : ModelWithCorners ℝ E3 H) (a : ℝ → M) (x y : M) : Prop :=
  a 0 = x ∧ a 1 = y ∧ PiecewiseC1 I a 1

/-- `c x y` is a shortest geodesic from `x` to `y`, with constant speed, chosen measurably. -/
structure IsGeodesicSystem [MeasurableSpace M] (G : Metric2 I M) (c : M → M → ℝ → M) : Prop where
  path : ∀ x y, IsPath I (c x y) x y
  shortest : ∀ x y a, IsPath I a x y → curveLength G (c x y) ≤ curveLength G a
  speed : ∀ x y, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ENNReal.ofReal (len G (c x y t) (vel (c x y) t)) = curveLength G (c x y)
  measurable : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2

/-- Large times, up to a null set of pairs `(T₁, T₂)`. -/
def large : Filter (ℝ × ℝ) := (atTop ×ˢ atTop) ⊓ ae volume

/-! ## Linking forms and short paths -/

variable (I M) in
/-- A kernel on pairs of tangent vectors. -/
abbrev Kernel := ∀ x y : M, TangentSpace I x →L[ℝ] TangentSpace I y →L[ℝ] ℝ

/-- **A linking form** (Definition 3.13), integrable over `M × M`. The source also asks for the
singularity `1/r²` on the diagonal; that is `HasInverseSquareBound`. -/
structure IsLinkingForm [MeasurableSpace M] (μ : ThreeForm I M) (ν : Measure M)
    (K : Kernel I M) : Prop where
  measurable : ∀ X Y : Field I M, SmoothField 0 X → SmoothField 0 Y →
    Measurable fun p : M × M => K p.1 p.2 (X p.1) (Y p.2)
  integrable : ∀ X Y : Field I M, SmoothField 0 X → SmoothField 0 Y →
    Integrable (fun p : M × M => K p.1 p.2 (X p.1) (Y p.2)) (ν.prod ν)
  linking : ∀ (a b : ℝ → M) (L L' : ℝ) (n : ℤ), 0 < L → 0 < L' → a L = a 0 → b L' = b 0 →
    PiecewiseC1 I a L → PiecewiseC1 I b L' → IsLinkingNumber μ a L b L' n →
    IntegrableOn (fun q : ℝ × ℝ => K (a q.1) (b q.2) (vel a q.1) (vel b q.2))
      (Icc 0 L ×ˢ Icc 0 L') ∧
    ∫ q in Icc 0 L ×ˢ Icc 0 L', K (a q.1) (b q.2) (vel a q.1) (vel b q.2) = n

/-- `|K(v, w)| ≤ C |v| |w| / r²`, where `r` is the length of some path from `x` to `y`. The length
is at least the distance, so this is the bound with the distance, up to the constant `C`. -/
def HasInverseSquareBound (G : Metric2 I M) (K : Kernel I M) : Prop :=
  ∃ C : ℝ, ∀ x y : M, x ≠ y → ∃ a, IsPath I a x y ∧
    ∀ (v : TangentSpace I x) (w : TangentSpace I y),
      ENNReal.ofReal |K x y v w| * curveLength G a ^ 2 ≤
        ENNReal.ofReal (C * len G x v * len G y w)

/-- The orbit of `x` for the time `T`, closed by the path from `g_T x` to `x`. -/
def closedOrbit (g : ℝ → M → M) (c : M → M → ℝ → M) (T : ℝ) (x : M) (s : ℝ) : M :=
  if s ≤ T then g s x else c (g T x) x (s - T)

/-- The integral of `|K|` over a piece of a pair of curves. -/
def absInt (K : Kernel I M) (a b : ℝ → M) (R : Set (ℝ × ℝ)) : ℝ≥0∞ :=
  ∫⁻ q in R, ‖K (a q.1) (b q.2) (vel a q.1) (vel b q.2)‖ₑ

/-- **A system of short paths** for the flow `g` (Definition 3.15): the three parts of the linking
integral that contain a short path vanish in the mean. -/
structure IsShortPaths [MeasurableSpace M] (ν : Measure M) (K : Kernel I M) (g : ℝ → M → M)
    (c : M → M → ℝ → M) : Prop where
  path : ∀ x y, IsPath I (c x y) x y
  measurable : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2
  small : Tendsto (fun T : ℝ × ℝ => (∫⁻ p : M × M,
      absInt K (closedOrbit g c T.1 p.1) (closedOrbit g c T.2 p.2)
        ((Icc 0 (T.1 + 1) ×ˢ Icc 0 (T.2 + 1)) \ (Icc 0 T.1 ×ˢ Icc 0 T.2)) ∂(ν.prod ν)) /
      ENNReal.ofReal (T.1 * T.2)) large (𝓝 0)

/-- `n` is the linking number of the closed orbits of the pair `p` for the times `T`. -/
def OrbitLinking (μ : ThreeForm I M) (g : ℝ → M → M) (c : M → M → ℝ → M) (T : ℝ × ℝ)
    (p : M × M) (n : ℤ) : Prop :=
  IsLinkingNumber μ (closedOrbit g c T.1 p.1) (T.1 + 1) (closedOrbit g c T.2 p.2) (T.2 + 1) n

/-- `N T p / (T₁ T₂)` converges to `lam` in `L¹(M × M)`. -/
def MeanLimit [MeasurableSpace M] (ν : Measure M) (N : ℝ × ℝ → M × M → ℤ)
    (lam : M × M → ℝ) : Prop :=
  (∀ᶠ T in large, AEStronglyMeasurable (fun p => (N T p : ℝ)) (ν.prod ν)) ∧
  Tendsto (fun T : ℝ × ℝ => ∫⁻ p, ‖(N T p : ℝ) / (T.1 * T.2) - lam p‖ₑ ∂(ν.prod ν)) large (𝓝 0)

/-- The volume form, its measure, the field and its flow. -/
structure IsSetting [MeasurableSpace M] (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M)
    (g : ℝ → M → M) : Prop where
  volume : IsVolumeForm μ
  measure : IsVolumeMeasure μ ν
  smooth : SmoothField ∞ ξ
  potential : ∃ α, IsPotential μ ξ α
  flow : IsFlow ξ g

/-! ## The statements -/

section Paths

variable [MeasurableSpace M]

/-- For the paths `c`: for almost all large times almost all pairs of closed orbits have a linking
number. -/
def HasLinkingNumbers (μ : ThreeForm I M) (ν : Measure M) (g : ℝ → M → M)
    (c : M → M → ℝ → M) : Prop :=
  ∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), ∃ n, OrbitLinking μ g c T p n

/-- For the paths `c`: every choice of linking numbers, divided by `T₁ T₂`, converges to `lam` in
`L¹`. -/
def LinkingLimit (μ : ThreeForm I M) (ν : Measure M) (g : ℝ → M → M) (c : M → M → ℝ → M)
    (lam : M × M → ℝ) : Prop :=
  ∀ N : ℝ × ℝ → M × M → ℤ,
    (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), OrbitLinking μ g c T p (N T p)) → MeanLimit ν N lam

/-- A system of piecewise `C¹` paths of bounded length, chosen measurably. -/
structure IsPathSystem (I : ModelWithCorners ℝ E3 H) (c : M → M → ℝ → M) : Prop where
  path : ∀ x y, IsPath I (c x y) x y
  bounded : ∀ G : Metric2 I M, IsMetric G → ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ x y, curveLength G (c x y) ≤ C
  measurable : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2

end Paths

section Statements

variable (I M) [MeasurableSpace M]

/-- **Khesin 2003, Theorem 2.5** on `M`. There is one function `lam`, whose integral is the
helicity. There is a system of paths of bounded length for which almost all pairs of closed orbits
have a linking number, and these numbers, divided by `T₁ T₂`, converge to `lam` in `L¹`. Shortest
geodesics of any Riemannian metric give the same limit, if almost all pairs of the orbits that they
close have a linking number. That condition can fail: see the module docstring. -/
def KhesinTheorem25 : Prop :=
  ∀ (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M) (g : ℝ → M → M), IsSetting μ ν ξ g →
    ∃ lam : M × M → ℝ, Integrable lam (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, lam p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      (∃ c : M → M → ℝ → M, IsPathSystem I c ∧ HasLinkingNumbers μ ν g c ∧
        LinkingLimit μ ν g c lam) ∧
      ∀ (G : Metric2 I M) (c : M → M → ℝ → M), IsMetric G → IsGeodesicSystem G c →
        LinkingLimit μ ν g c lam

/-- **A linking form exists for which shortest geodesics are short paths**, for every field
(Definition 3.13 and Theorem 3.16, Vogel). It has the singularity `1/r²`. -/
def GeodesicsAreShort : Prop :=
  ∀ (μ : ThreeForm I M) (ν : Measure M) (G : Metric2 I M), IsVolumeForm μ → IsVolumeMeasure μ ν →
    IsMetric G → ∃ K : Kernel I M, IsLinkingForm μ ν K ∧ HasInverseSquareBound G K ∧
      ∀ (ξ : Field I M) (g : ℝ → M → M) (c : M → M → ℝ → M), IsSetting μ ν ξ g →
        IsGeodesicSystem G c → IsShortPaths ν K g c

/-- **The theorem for short paths**, given a linking form with the bound `1/r²` for some
Riemannian metric. The limit does not depend on the paths. The bound is part of the hypothesis
(owner ruling 2026-12-27, bean `qou-uw6v`): `IsLinkingForm` alone allows any integrable
singularity, and the proof compares `K` with a kernel built from a fixed system of paths, which is
short for `K` only under such a bound. `GeodesicsAreShort` carries the same bound. -/
def ShortPathsTheorem : Prop :=
  ∀ (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M) (g : ℝ → M → M) (K : Kernel I M)
    (G : Metric2 I M),
    IsSetting μ ν ξ g → IsLinkingForm μ ν K → IsMetric G → HasInverseSquareBound G K →
    ∃ lam : M × M → ℝ, Integrable lam (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, lam p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      ∀ (c : M → M → ℝ → M) (N : ℝ × ℝ → M × M → ℤ), IsShortPaths ν K g c →
        (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), OrbitLinking μ g c T p (N T p)) → MeanLimit ν N lam

/-- **The limit does not depend on the linking form or on the paths**, among linking forms with
the bound `1/r²` (as in `ShortPathsTheorem`). -/
def LimitsAgree : Prop :=
  ∀ (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M) (g : ℝ → M → M) (K K' : Kernel I M)
    (G : Metric2 I M) (c c' : M → M → ℝ → M) (N N' : ℝ × ℝ → M × M → ℤ) (lam lam' : M × M → ℝ),
    IsSetting μ ν ξ g → IsLinkingForm μ ν K → IsLinkingForm μ ν K' → IsMetric G →
    HasInverseSquareBound G K → HasInverseSquareBound G K' →
    IsShortPaths ν K g c → IsShortPaths ν K' g c' →
    (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), OrbitLinking μ g c T p (N T p)) →
    (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), OrbitLinking μ g c' T p (N' T p)) →
    Integrable lam (ν.prod ν) → Integrable lam' (ν.prod ν) →
    MeanLimit ν N lam → MeanLimit ν N' lam' → lam =ᵐ[ν.prod ν] lam'

end Statements

/-- A statement for every closed simply connected `3`-manifold: compact, and every point is an
interior point. -/
def OnClosed (P : ∀ (H M : Type) [TopologicalSpace H] (_ : ModelWithCorners ℝ E3 H)
    [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M], Prop) : Prop :=
  ∀ (H M : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E3 H) [TopologicalSpace M]
    [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M] [CompactSpace M] [SimplyConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M],
    (∀ x : M, extChartAt I x x ∈ interior (range I)) → P H M I

/-- **Theorem 2.5** for every closed simply connected `3`-manifold. -/
def KhesinTheorem25Closed : Prop := OnClosed fun _ M _ I _ _ _ => KhesinTheorem25 I M

/-- Theorem 3.16 on every closed simply connected `3`-manifold. -/
def GeodesicsAreShortClosed : Prop := OnClosed fun _ M _ I _ _ _ => GeodesicsAreShort I M

/-- The theorem for short paths, and the independence of the limit, on every compact simply
connected `3`-manifold, with or without boundary. -/
def ShortPathsTheoremCompact : Prop :=
  ∀ (H M : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E3 H) [TopologicalSpace M]
    [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M] [CompactSpace M] [SimplyConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M],
    ShortPathsTheorem I M ∧ LimitsAgree I M

end

end MathlibExt.KhesinCorrected
