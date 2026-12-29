import QOU.Transcendental.MathlibExt.BostConnes.Strip
import Mathlib.Analysis.CStarAlgebra.Basic
import Mathlib.Analysis.CStarAlgebra.Spectrum
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.Convex.Extreme

/-!
# The KMS condition for a one-parameter group of a C*-algebra

`IsKMSFor σ β φ`: for all `x`, `y` there is a bounded continuous function on the strip `0 ≤ Im z ≤ β`,
holomorphic inside, with the values `φ (x σ_t(y))` at `t` and `φ (σ_t(y) x)` at `t + iβ`. For an eigenvector
`σ_t m = e^{ilt} m` it says `φ (m x) = e^{-lβ} φ (x m)` (`IsKMSFor.eigen`, `exists_joins_eigen`), and for fixed `x`
the `y` with such a function form a closed subspace (`joinsSub`, `isClosed_joinsSub`).
-/

set_option autoImplicit false

namespace BostConnes

open Complex Filter Topology
open scoped ComplexConjugate

variable {A : Type*} [CStarAlgebra A] {σ : ℝ → A →⋆ₐ[ℂ] A} {β l : ℝ} {φ : A →L[ℂ] ℂ}

/-- The KMS condition at inverse temperature `β`. -/
def IsKMSFor (σ : ℝ → A →⋆ₐ[ℂ] A) (β : ℝ) (φ : A →L[ℂ] ℂ) : Prop :=
  ∀ x y, ∃ F, Joins β (fun t => φ (x * σ t y)) (fun t => φ (σ t y * x)) F

theorem IsKMSFor.eigen (h : IsKMSFor σ β φ) (hβ : 0 < β) {m : A}
    (hm : ∀ t : ℝ, σ t m = cexp (l * t * I) • m) (x : A) :
    φ (m * x) = (Real.exp (-(l * β)) : ℝ) * φ (x * m) := by
  obtain ⟨F, hF⟩ := h x m
  have h1 : Joins β (fun t => φ (x * m) * cexp (l * t * I)) (fun t => φ (m * x) * cexp (l * t * I)) F := by
    simpa only [hm, mul_smul_comm, smul_mul_assoc, map_smul, smul_eq_mul, mul_comm (cexp _)] using hF
  rw [h1.eq_of_exp hβ, mul_comm]

theorem exists_joins_eigen {m x : A} (hm : ∀ t : ℝ, σ t m = cexp (l * t * I) • m)
    (h : φ (m * x) = (Real.exp (-(l * β)) : ℝ) * φ (x * m)) :
    ∃ F, Joins β (fun t => φ (x * σ t m)) (fun t => φ (σ t m * x)) F := by
  refine ⟨fun z => φ (x * m) * cexp (l * z * I), ?_⟩
  have h1 := (joins_exp (β := β) l).const_mul (φ (x * m))
  simp only [hm, mul_smul_comm, smul_mul_assoc, map_smul, smul_eq_mul, h]
  convert h1 using 2 with t t
  · rw [mul_comm]
  · rw [← ofReal_exp]; ring

/-- The elements `y` with a strip function for the given `x`. -/
def joinsSub (σ : ℝ → A →⋆ₐ[ℂ] A) (β : ℝ) (φ : A →L[ℂ] ℂ) (x : A) : Submodule ℂ A where
  carrier := {y | ∃ F, Joins β (fun t => φ (x * σ t y)) (fun t => φ (σ t y * x)) F}
  zero_mem' := ⟨_, by
    simpa only [Set.mem_setOf_eq, map_zero, mul_zero, zero_mul] using (joins_exp (β := β) 0).const_mul 0⟩
  add_mem' := by
    rintro y z ⟨F, hF⟩ ⟨G, hG⟩
    exact ⟨_, by simpa only [map_add, mul_add, add_mul] using hF.add hG⟩
  smul_mem' := by
    rintro c y ⟨F, hF⟩
    exact ⟨_, by simpa only [map_smul, mul_smul_comm, smul_mul_assoc, smul_eq_mul] using hF.const_mul c⟩

theorem isClosed_joinsSub (hβ : 0 ≤ β) (x : A) : IsClosed (joinsSub σ β φ x : Set A) := by
  refine isClosed_of_closure_subset fun y hy => ?_
  obtain ⟨w, hw, hwy⟩ := mem_closure_iff_seq_limit.1 hy
  choose Φ hΦ using hw
  have h0 : Tendsto (fun n => ‖φ‖ * ‖x‖ * ‖w n - y‖) atTop (𝓝 0) := by
    simpa using (tendsto_iff_norm_sub_tendsto_zero.1 hwy).const_mul (‖φ‖ * ‖x‖)
  refine exists_joins_of_tendsto hΦ hβ h0 (fun n t => ?_) fun n t => ?_
  · rw [← map_sub, ← mul_sub, ← map_sub]
    calc _ ≤ ‖φ‖ * ‖x * σ t (w n - y)‖ := φ.le_opNorm _
      _ ≤ ‖φ‖ * (‖x‖ * ‖w n - y‖) := by
          gcongr
          exact (norm_mul_le _ _).trans
            (mul_le_mul_of_nonneg_left (NonUnitalStarAlgHom.norm_apply_le (σ t) _) (norm_nonneg _))
      _ = _ := by ring
  · rw [← map_sub, ← sub_mul, ← map_sub]
    calc _ ≤ ‖φ‖ * ‖σ t (w n - y) * x‖ := φ.le_opNorm _
      _ ≤ ‖φ‖ * (‖w n - y‖ * ‖x‖) := by
          gcongr
          exact (norm_mul_le _ _).trans
            (mul_le_mul_of_nonneg_right (NonUnitalStarAlgHom.norm_apply_le (σ t) _) (norm_nonneg _))
      _ = _ := by ring

/-- The elements with a continuous orbit, for a family of endomorphisms over a space `T`. -/
def orbitSub {T : Type*} [TopologicalSpace T] (σ : T → A →⋆ₐ[ℂ] A) : Submodule ℂ A where
  carrier := {x | Continuous fun t => σ t x}
  zero_mem' := by simpa only [Set.mem_setOf_eq, map_zero] using continuous_const
  add_mem' hx hy := by simpa only [Set.mem_setOf_eq, map_add, Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using Continuous.add hx hy
  smul_mem' c x hx := by simpa only [Set.mem_setOf_eq, map_smul, Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using Continuous.const_smul hx c

theorem isClosed_orbitSub {T : Type*} [TopologicalSpace T] {σ : T → A →⋆ₐ[ℂ] A} : IsClosed (orbitSub σ : Set A) := by
  refine isClosed_of_closure_subset fun y hy => ?_
  refine continuous_of_uniform_approx_of_continuous fun u hu => ?_
  obtain ⟨ε, hε, hu'⟩ := Metric.mem_uniformity_dist.1 hu
  obtain ⟨w, hw, hwy⟩ := Metric.mem_closure_iff.1 hy ε hε
  refine ⟨_, hw, fun t => hu' (lt_of_le_of_lt ?_ hwy)⟩
  rw [dist_eq_norm, dist_eq_norm, ← map_sub]
  exact NonUnitalStarAlgHom.norm_apply_le (σ t) _

theorem sum_star_mul (φ : A →L[ℂ] ℂ) {n : ℕ} (c : Fin n → ℂ) (y : Fin n → A) :
    ∑ i, ∑ j, conj (c i) * c j * φ (star (y i) * y j) = φ (star (∑ i, c i • y i) * ∑ i, c i • y i) := by
  rw [star_sum, Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [star_smul, smul_mul_smul_comm, map_smul, smul_eq_mul]; rfl

/-- The condition `φ (m x) = c φ (x m)` for all `x` can be checked on a dense set. -/
theorem eigen_of_ext (φ : A →L[ℂ] ℂ) (m : A) (c : ℂ) {S : A → Prop}
    (hS : ∀ f g : A →L[ℂ] ℂ, (∀ x, S x → f x = g x) → f = g) (h : ∀ x, S x → φ (m * x) = c * φ (x * m))
    (x : A) : φ (m * x) = c * φ (x * m) :=
  DFunLike.congr_fun (hS (φ.comp (ContinuousLinearMap.mul ℂ A m))
    (c • φ.comp ((ContinuousLinearMap.mul ℂ A).flip m)) h) x

/-- An injective linear map preserves and reflects extreme points. -/
theorem mem_extremePoints_iff_image {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]
    (f : E →ₗ[ℝ] F) (hf : Function.Injective f) {S : Set E} {T : Set F} (hST : f '' S = T) (x : E) :
    x ∈ S.extremePoints ℝ ↔ f x ∈ T.extremePoints ℝ := by
  subst hST
  have hs : ∀ y z, f '' openSegment ℝ y z = openSegment ℝ (f y) (f z) :=
    fun y z => image_openSegment ℝ f.toAffineMap y z
  rw [mem_extremePoints, mem_extremePoints]
  constructor
  · rintro ⟨hx, h⟩
    refine ⟨⟨x, hx, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ h1
    rw [← hs] at h1
    obtain ⟨w, hw, hw'⟩ := h1
    obtain rfl := hf hw'
    obtain ⟨h2, h3⟩ := h y hy z hz hw
    exact ⟨congrArg f h2, congrArg f h3⟩
  · rintro ⟨⟨x', hx', h0⟩, h⟩
    obtain rfl := hf h0
    refine ⟨hx', fun y hy z hz h1 => ?_⟩
    have h2 := h _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ ((hs y z).le ⟨x', h1, rfl⟩)
    exact ⟨hf h2.1, hf h2.2⟩

/-- An injective linear map identifies extreme points. -/
theorem exists_extremeEquiv {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]
    (f : E →ₗ[ℝ] F) (hf : Function.Injective f) {S : Set E} {T : Set F} (hST : f '' S = T) :
    ∃ X : S.extremePoints ℝ ≃ T.extremePoints ℝ, ∀ x, (X x : F) = f x :=
  ⟨Equiv.ofBijective
    (fun x => ⟨f x.1, (mem_extremePoints_iff_image f hf hST _).1 x.2⟩)
    ⟨fun _ _ h => Subtype.ext (hf (congrArg Subtype.val h)), fun y => by
      obtain ⟨x, -, hx⟩ := hST.ge (extremePoints_subset y.2)
      exact ⟨⟨x, (mem_extremePoints_iff_image f hf hST _).2 (hx ▸ y.2)⟩, Subtype.ext hx⟩⟩, fun _ => rfl⟩

end BostConnes
