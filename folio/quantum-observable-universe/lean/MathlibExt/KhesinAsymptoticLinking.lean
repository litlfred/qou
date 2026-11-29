import MathlibExt.KhesinHelicityInvariance
import Mathlib.Topology.Path
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# MathlibExt.KhesinAsymptoticLinking — helicity is the average asymptotic linking number

-- Ref: [helicity03mmj] Khesin, *Geometry of higher helicities*, Moscow Math. J. 3 (2003),
-- §2, Definition 2.4, Theorem 2.5 and Remark 2.6, p. 992 (proofs: Arnold 1974 [1];
-- the `L¹` version Vogel [25]).

**Source statement.** `M` compact and simply connected with volume form `μ`, `ξ` divergence-free
with flow `gᵗ`. For `x₁, x₂ ∈ M`, `T₁, T₂ > 0`, close the trajectory segments `{gᵗx_k : 0 ≤ t ≤ T_k}`
by short paths from `g^{T_k}x_k` back to `x_k`, giving loops `Γ_{T_k}(x_k)`, and set
`lk_ξ(x₁, x₂; T₁, T₂) = lk(Γ_{T₁}(x₁), Γ_{T₂}(x₂))` (defined for almost all data). Def. 2.4:
`λ_ξ(x₁, x₂) = lim lk_ξ/(T₁T₂)` as `T₁, T₂ → ∞`, which exists in `L¹(M × M)` and does not depend
on the closing system (Remark 2.6). **Thm 2.5:** `H(ξ) = ∫_M ∫_M λ_ξ(x₁, x₂) μ₁ μ₂`.

**What comes from Mathlib.** Loops (`Path x x`, concatenation `Path.trans`), simple connectivity
(`SimplyConnectedSpace`), compactness, measures, product measure, Bochner integral, `Integrable`,
limits along `atTop ×ˢ atTop`, and the manifold derivative `HasMFDerivAt` (integral curves are
written out from it, as Mathlib's `IsMIntegralCurve`, whose `.olean` is not in the restored
cache).

**Foundation structures** (relative to `KhesinHelicityInvariance.FormsCalculus`):

* `Flow C ξ` — a global flow `g : ℝ → M → M` of `ξ` (`g⁰ = id`, every `t ↦ gᵗx` an integral curve
  of `ξ`, continuous). Mathlib has local existence of integral curves, not complete flows.
* `LinkingSetup C` — the volume measure `vol` of `μ` (finite, tied to the forms integral by
  `∫_M g·μ = ∫ g dvol`, through an injective evaluation of 0-forms as functions), a system of
  closing paths `closing x y : Path y x` (Arnold's "system of short paths"; the source uses
  shortest geodesics of a Riemannian metric, and Remark 2.6 says the result does not depend on
  the choice), and the linking number `lk` of two loops in `M` (meaningful for disjoint loops;
  Mathlib has no linking numbers), assumed symmetric. Mathlib cannot express the Gauss/Seifert
  definition of `lk`, so an instance with the wrong `lk` makes the statement false, not vacuously
  true: the statement equates `λ`'s integral to the helicity `H(ξ)` of the forms layer.

**Reading.** Def. 2.4, the existence assertion after it, and Thm 2.5 are stated together, since
Thm 2.5 presupposes the existence of `λ_ξ`: there is an `L¹` function `λ` with
`‖lk_ξ/(T₁T₂) − λ‖_{L¹} → 0` and `H(ξ) = ∫ λ`. The standing hypotheses of §2 are carried over:
`ξ` null-homologous and tangent to `∂M`, and the helicity well posed. `M` compact and simply
connected, as the source states.

**Named hypothesis.** `KhesinTheorem25`. Nothing in it is proved here. Cited result:
helicity03mmj#theorem:2.5

§7c: helicity, linking densities and the volume measure are real, as in the source (`ℝ`).
-/

namespace MathlibExt.KhesinAsymptoticLinking

open MathlibExt.KhesinHelicityInvariance MathlibExt.KhesinHelicityInvariance.FormsCalculus
open MeasureTheory Filter Topology
open scoped Manifold

noncomputable section

variable {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Ω : ℕ → Type*} [∀ k, AddCommGroup (Ω k)] [∀ k, Module ℝ (Ω k)]

/-- A global flow of the vector field `ξ` (foundation structure). -/
structure Flow (ξ : VF I M) where
  g : ℝ → M → M
  g_zero : ∀ x, g 0 x = x
  /-- `t ↦ gᵗx` is an integral curve of `ξ` (Mathlib's `IsMIntegralCurve`, written out) -/
  integral : ∀ x t, HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => g s x) t
    ((1 : ℝ →L[ℝ] ℝ).smulRight (ξ (g t x)))
  cont : ∀ x, Continuous fun t => g t x

/-- The volume measure, a closing-path system, and linking numbers of loops
(foundation structure). -/
structure LinkingSetup (C : FormsCalculus I M Ω) where
  vol : Measure M
  vol_finite : IsFiniteMeasure vol
  /-- function times 3-form -/
  mul03 : Ω 0 →ₗ[ℝ] Ω 3 →ₗ[ℝ] Ω 3
  /-- a 0-form as a function -/
  ofFun : Ω 0 → M → ℝ
  ofFun_injective : Function.Injective ofFun
  /-- `vol` is the measure of `μ` -/
  integral_eq : ∀ g, C.integral (mul03 g C.μ) = ∫ x, ofFun g x ∂vol
  /-- Arnold's system of short paths: a path from `y` back to `x` -/
  closing : ∀ x y : M, Path y x
  /-- linking number of two loops (meaningful when they are disjoint) -/
  lk : ∀ {x y : M}, Path x x → Path y y → ℤ
  lk_symm : ∀ {x y : M} (a : Path x x) (b : Path y y), lk a b = lk b a

variable {C : FormsCalculus I M Ω}

/-- The trajectory segment `s ↦ g^{sT}x`, `s ∈ [0, 1]`, from `x` to `g^T x`. -/
def segment {ξ : VF I M} (F : Flow ξ) (x : M) (T : ℝ) : Path x (F.g T x) where
  toFun s := F.g ((s : ℝ) * T) x
  continuous_toFun := (F.cont x).comp (continuous_subtype_val.mul continuous_const)
  source' := by simp [F.g_zero]
  target' := by simp

/-- The closed loop `Γ_T(x)`: the trajectory segment followed by the closing path. -/
def loop {ξ : VF I M} (F : Flow ξ) (A : LinkingSetup C) (T : ℝ) (x : M) : Path x x :=
  (segment F x T).trans (A.closing x (F.g T x))

/-- `lk_ξ(x₁, x₂; T₁, T₂) = lk(Γ_{T₁}(x₁), Γ_{T₂}(x₂))`. -/
def lkXi {ξ : VF I M} (F : Flow ξ) (A : LinkingSetup C) (T : ℝ × ℝ) (p : M × M) : ℝ :=
  (A.lk (loop F A T.1 p.1) (loop F A T.2 p.2) : ℝ)

/-- **Theorem 2.5** (with Def. 2.4 and Remark 2.6): the normalised linking numbers converge in
`L¹(M × M)` to an asymptotic linking function `λ_ξ`, whose integral is the helicity.

Cited result: helicity03mmj#theorem:2.5 -/
def KhesinTheorem25 (C : FormsCalculus I M Ω) (A : LinkingSetup C) : Prop :=
  CompactSpace M → SimplyConnectedSpace M → C.WellPosed →
    ∀ ξ : VF I M, C.NullHomologous ξ → C.Tangent ξ → ∀ F : Flow ξ,
      ∃ lam : M × M → ℝ, Integrable lam (A.vol.prod A.vol) ∧
        (∀ᶠ T in atTop ×ˢ atTop,
          Integrable (fun p => lkXi F A T p / (T.1 * T.2)) (A.vol.prod A.vol)) ∧
        Tendsto (fun T : ℝ × ℝ => ∫ p, |lkXi F A T p / (T.1 * T.2) - lam p| ∂(A.vol.prod A.vol))
          (atTop ×ˢ atTop) (𝓝 0) ∧
        C.helicity ξ = ∫ p, lam p ∂(A.vol.prod A.vol)

end

end MathlibExt.KhesinAsymptoticLinking
