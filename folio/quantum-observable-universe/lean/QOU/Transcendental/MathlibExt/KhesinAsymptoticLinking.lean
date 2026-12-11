import MathlibExt.KhesinHelicityInvariance
import Mathlib.Topology.Path
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# QOU.Transcendental.MathlibExt.KhesinAsymptoticLinking — Helicity as Average Asymptotic Linking

-- Ref: [khesin2003] Khesin, *Geometry of higher helicities*, Moscow Math. J. 3 (2003),
-- §2, Definition 2.4, Theorem 2.5 and Remark 2.6, p. 992 (proofs: Arnold 1974 [1];
-- the `L¹` version Vogel [25]).

Relocated behind `QOU/Transcendental/` (`qou-dk7p`) because `KhesinTheorem25` is stated over
Bochner `L¹(M × M)` integration and `Filter.Tendsto` along `atTop ×ˢ atTop` on real 3-manifolds.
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
