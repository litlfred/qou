import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Prod
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module

/-!
# Gauge inheritance of the `q`-connection

Block: `prop:categorical-q-connection-gauge-inheritance`.

`A` is an algebra over a commutative ring `R`, not assumed commutative. The one-forms `Ω`
are given by a left action `l` and a right action `r` of `A`. `ι : Ω → A` is a bimodule map
and `Θ ∈ Ω`.
-/

namespace QOU.QConnectionGauge

variable {R A Ω : Type*} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup Ω] [Module R Ω]

/-- An `A`-bimodule of one-forms with a contraction `ι` that is a bimodule map. -/
structure FormBimodule (R A Ω : Type*) [CommRing R] [Ring A] [Algebra R A]
    [AddCommGroup Ω] [Module R Ω] where
  l : A →ₗ[R] Ω →ₗ[R] Ω
  r : A →ₗ[R] Ω →ₗ[R] Ω
  l_mul : ∀ a b x, l (a * b) x = l a (l b x)
  r_mul : ∀ a b x, r (a * b) x = r b (r a x)
  l_r : ∀ a b x, l a (r b x) = r b (l a x)
  ι : Ω →ₗ[R] A
  ι_l : ∀ a x, ι (l a x) = a * ι x
  ι_r : ∀ a x, ι (r a x) = ι x * a

namespace FormBimodule

variable (F : FormBimodule R A Ω)

/-- `D(ab) = D(a) b + a D(b)`. -/
def IsDerivation (D : A →ₗ[R] Ω) : Prop := ∀ a b, D (a * b) = F.r b (D a) + F.l a (D b)

/-- The `q`-connection `∇_q = p ∇ + (1 - p) (ι ∇) Θ` with `p = q⁻¹`. -/
def nablaQ (p : R) (Θ : Ω) (nabla : A →ₗ[R] Ω) : A →ₗ[R] Ω :=
  p • nabla + (1 - p) • ((LinearMap.flip F.l Θ) ∘ₗ F.ι ∘ₗ nabla)

theorem nablaQ_apply (p : R) (Θ : Ω) (nabla : A →ₗ[R] Ω) (a : A) :
    F.nablaQ p Θ nabla a = p • nabla a + (1 - p) • F.l (F.ι (nabla a)) Θ := rfl

/-- `∇ ↦ ∇_q` is additive on differences. -/
theorem nablaQ_sub (p : R) (Θ : Ω) (n₁ n₂ : A →ₗ[R] Ω) :
    F.nablaQ p Θ n₂ - F.nablaQ p Θ n₁ = F.nablaQ p Θ (n₂ - n₁) := by
  ext a
  simp only [LinearMap.sub_apply, nablaQ_apply, map_sub, smul_sub]
  abel

/-- The defect of the Leibniz rule of `δ_q` is `(1 - p) ι(δ a) (Θ b - b Θ)`. -/
theorem leibniz_defect (p : R) (Θ : Ω) (δ : A →ₗ[R] Ω) (hδ : F.IsDerivation δ) (a b : A) :
    F.r b (F.nablaQ p Θ δ a) + F.l a (F.nablaQ p Θ δ b) - F.nablaQ p Θ δ (a * b)
      = (1 - p) • F.l (F.ι (δ a)) (F.r b Θ - F.l b Θ) := by
  simp only [nablaQ_apply, hδ a b, map_add, map_smul, F.ι_l, F.ι_r, F.l_mul, map_sub,
    LinearMap.add_apply, ← F.l_r]
  module

/-- **Gauge inheritance** (`prop:categorical-q-connection-gauge-inheritance`). Let
`δ = ∇₂ - ∇₁` be a derivation.

1. `∇_{q,2} - ∇_{q,1} = q⁻¹ δ + (1 - q⁻¹) (ι δ) Θ`.
2. If `Θ` commutes with `A`, this difference is a derivation.
3. In general it is a derivation if and only if
   `(1 - q⁻¹) ι(δ a) (Θ b - b Θ) = 0` for all `a, b`. -/
theorem gauge_inheritance (q : Rˣ) (Θ : Ω) (n₁ n₂ : A →ₗ[R] Ω)
    (hδ : F.IsDerivation (n₂ - n₁)) :
    (∀ a, (F.nablaQ ↑q⁻¹ Θ n₂ - F.nablaQ ↑q⁻¹ Θ n₁) a
        = (↑q⁻¹ : R) • (n₂ - n₁) a + (1 - (↑q⁻¹ : R)) • F.l (F.ι ((n₂ - n₁) a)) Θ) ∧
    ((∀ b, F.r b Θ = F.l b Θ) →
      F.IsDerivation (F.nablaQ ↑q⁻¹ Θ n₂ - F.nablaQ ↑q⁻¹ Θ n₁)) ∧
    (F.IsDerivation (F.nablaQ ↑q⁻¹ Θ n₂ - F.nablaQ ↑q⁻¹ Θ n₁) ↔
      ∀ a b, (1 - (↑q⁻¹ : R)) • F.l (F.ι ((n₂ - n₁) a)) (F.r b Θ - F.l b Θ) = 0) := by
  have key : F.IsDerivation (F.nablaQ ↑q⁻¹ Θ n₂ - F.nablaQ ↑q⁻¹ Θ n₁) ↔
      ∀ a b, (1 - (↑q⁻¹ : R)) • F.l (F.ι ((n₂ - n₁) a)) (F.r b Θ - F.l b Θ) = 0 := by
    rw [nablaQ_sub]
    refine forall_congr' fun a => forall_congr' fun b => ?_
    rw [← F.leibniz_defect _ Θ _ hδ a b, sub_eq_zero, eq_comm]
  refine ⟨fun a => by rw [nablaQ_sub, nablaQ_apply], fun h => key.mpr fun a b => ?_, key⟩
  rw [h b, sub_self, map_zero, smul_zero]

end FormBimodule

/-! ## Centrality of `Θ` is needed -/

section Counterexample

/-- `End(ℤ²)`, the ring `M₂(ℤ)`. -/
abbrev A2 := Module.End ℤ (ℤ × ℤ)

/-- `Ω = A ⊕ A` with the diagonal bimodule structure and `ι` the first projection. -/
def pairForms : FormBimodule ℤ A2 (A2 × A2) where
  l := LinearMap.mk₂ ℤ (fun a x => (a * x.1, a * x.2))
    (by intros; simp [add_mul])
    (fun c a x => Prod.ext (smul_mul_assoc c a x.1) (smul_mul_assoc c a x.2))
    (by intros; simp [mul_add])
    (fun c a x => Prod.ext (mul_smul_comm c a x.1) (mul_smul_comm c a x.2))
  r := LinearMap.mk₂ ℤ (fun a x => (x.1 * a, x.2 * a))
    (by intros; simp [mul_add])
    (fun c a x => Prod.ext (mul_smul_comm c x.1 a) (mul_smul_comm c x.2 a))
    (by intros; simp [add_mul])
    (fun c a x => Prod.ext (smul_mul_assoc c x.1 a) (smul_mul_assoc c x.2 a))
  l_mul a b x := by simp [mul_assoc]
  r_mul a b x := by simp [mul_assoc]
  l_r a b x := by simp [mul_assoc]
  ι := LinearMap.fst ℤ A2 A2
  ι_l a x := rfl
  ι_r a x := rfl

/-- `E₁₂`, the map `(x, y) ↦ (y, 0)`. -/
def e12 : A2 := LinearMap.inl ℤ ℤ ℤ ∘ₗ LinearMap.snd ℤ ℤ ℤ

/-- `E₂₁`, the map `(x, y) ↦ (0, x)`. -/
def e21 : A2 := LinearMap.inr ℤ ℤ ℤ ∘ₗ LinearMap.fst ℤ ℤ ℤ

/-- The inner derivation `a ↦ ([E₁₂, a], 0)`. -/
def innerD : A2 →ₗ[ℤ] A2 × A2 :=
  LinearMap.inl ℤ A2 A2 ∘ₗ (LinearMap.mulLeft ℤ e12 - LinearMap.mulRight ℤ e12)

theorem innerD_isDerivation : pairForms.IsDerivation innerD := by
  intro a b
  ext1
  · show e12 * (a * b) - a * b * e12 = (e12 * a - a * e12) * b + a * (e12 * b - b * e12)
    noncomm_ring
  · show (0 : A2) = 0 * b + a * 0
    simp

/-- **Without centrality the inheritance fails.** With `Θ = (1, E₂₁)`, so that
`ι Θ = 1`, and any unit `q ≠ 1`, here `q = -1`, the `q`-deformation of the derivation
`innerD` is not a derivation. -/
theorem inheritance_fails :
    pairForms.ι (1, e21) = 1 ∧
      ¬ pairForms.IsDerivation (pairForms.nablaQ (((-1 : ℤˣ)⁻¹ : ℤˣ) : ℤ) (1, e21) innerD) := by
  refine ⟨rfl, fun h => ?_⟩
  have hd := pairForms.leibniz_defect (((-1 : ℤˣ)⁻¹ : ℤˣ) : ℤ) (1, e21) innerD
    innerD_isDerivation e21 e12
  rw [← h e21 e12, sub_self] at hd
  have h2 := congrArg (fun x : A2 × A2 => (x.2 (1, 0)).1) hd
  revert h2
  decide

end Counterexample

end QOU.QConnectionGauge
