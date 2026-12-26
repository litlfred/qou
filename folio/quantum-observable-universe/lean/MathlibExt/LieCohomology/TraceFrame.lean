import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Star.Basic
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Trace frames of a star algebra

Let `A` be a star algebra over a commutative ring `R` with a trace form `τ`, and `u` a central
projection: the unit of a factor of `A`. A *trace frame* of the factor (`IsTraceFrame`) is a finite
family `m` with `∑ τ(x m*) m = u x` for which

* `∑ m x m* = d ∑ᵢ τ(x sᵢ*) sᵢ`, for `d` central elements `sᵢ`, orthonormal for the trace against
  products of two self-adjoint elements, and
* `∑ m x m = ε x*`.

The matrix units of `End(V)` over `R` are an example with `d = 1` and `ε = 1`. Over a quadratic
extension of `R` with its involution, `d = 2` and `ε = 0`.

From this we compute, for dual families `e` of the self-adjoint and `y` of the skew-adjoint elements
of the factor, that `∑ [e_a, e_b] ⊗ [e_a, e_b] = (d τ(u) + 2 ε) ∑ y ⊗ y` up to central skew-adjoint
elements (`IsTraceFrame.sum_bracket`).

The curvature is in `MathlibExt.LieCohomology.TraceFrameCurvature`.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

variable {R A : Type*} [CommRing R] [Ring A] [StarRing A] [Algebra R A]
variable {μ σ β γ : Type*} [Fintype μ] [Fintype σ] [DecidableEq σ] [Fintype β] [Fintype γ]

/-- A trace frame of the factor of `A` with unit `u`. -/
structure IsTraceFrame (τ : A →ₗ[R] R) (u : A) (m : μ → A) (s : σ → A) (i₀ : σ) (ε : R) : Prop where
  trace_mul_comm : ∀ x y, τ (x * y) = τ (y * x)
  trace_star : ∀ x, τ (star x) = τ x
  unit_comm : ∀ x, u * x = x * u
  unit_mul : ∀ k, u * m k = m k
  frame : ∀ x, ∑ k, τ (x * star (m k)) • m k = u * x
  scalar_comm : ∀ i x, s i * x = x * s i
  unit_mul_scalar : ∀ i, u * s i = s i
  scalar_zero : s i₀ = u
  scalar_mul_star : ∀ i, s i * star (s i) = u
  orthonormal : ∀ i j a b, star a = a → star b = b →
    τ (a * b * (s i * star (s j))) = if i = j then τ (u * (a * b)) else 0
  sum_conj : ∀ x, ∑ k, m k * x * star (m k) = (Fintype.card σ : R) • ∑ i, τ (x * star (s i)) • s i
  sum_sq : ∀ x, ∑ k, m k * x * m k = ε • (u * star x)

/-- `e` is a self-dual family of the self-adjoint elements of the factor with unit `u`. -/
structure IsHermFrame (τ : A →ₗ[R] R) (u : A) (e : β → A) : Prop where
  star_eq : ∀ b, star (e b) = e b
  unit_mul : ∀ b, u * e b = e b
  frame : ∀ p, star p = p → ∑ b, τ (p * e b) • e b = u * p

/-- `y` is a family of the skew-adjoint elements of the factor with unit `u`, dual to its
negative. -/
structure IsSkewFrame (τ : A →ₗ[R] R) (u : A) (y : γ → A) : Prop where
  star_eq : ∀ b, star (y b) = -y b
  unit_mul : ∀ b, u * y b = y b
  frame : ∀ k, star k = -k → ∑ a, τ (k * y a) • y a = -(u * k)

namespace IsTraceFrame

variable {τ : A →ₗ[R] R} {u : A} {m : μ → A} {s : σ → A} {i₀ : σ} {ε : R}
  (h : IsTraceFrame τ u m s i₀ ε)
include h

theorem unit_mul_unit : u * u = u := by
  have h1 := h.scalar_mul_star i₀
  have h2 : star u = u := by
    rw [h.scalar_zero] at h1
    rw [← h1, star_mul, star_star]
  rwa [h.scalar_zero, h2] at h1

theorem star_unit : star u = u := by
  have h1 := h.scalar_mul_star i₀
  rw [h.scalar_zero] at h1
  rw [← h1, star_mul, star_star]

/-- The expansion in the frame, under a linear map. -/
theorem sum_frame {M : Type*} [AddCommGroup M] [Module R M] (f : A →ₗ[R] M) (x : A) :
    ∑ k, τ (x * star (m k)) • f (m k) = f (u * x) := by
  rw [← h.frame, map_sum]
  simp only [map_smul]

/-- `∑ τ(x m*) τ(m y) = τ(u x y)`. -/
theorem sum_mul_left (x y : A) : ∑ k, τ (x * star (m k)) * τ (m k * y) = τ (u * x * y) :=
  h.sum_frame (τ ∘ₗ LinearMap.mulRight R y) x

/-- `∑ τ(x m*) τ(y m*) = τ(u x y*)`. -/
theorem sum_mul_star (x y : A) :
    ∑ k, τ (x * star (m k)) * τ (y * star (m k)) = τ (u * x * star y) := by
  rw [← h.sum_mul_left]
  refine sum_congr rfl fun k _ => ?_
  rw [← h.trace_star (y * star (m k)), star_mul, star_star]

/-- `∑ τ(m x) τ(m y) = τ(u x* y)`. -/
theorem sum_mul_mul (x y : A) :
    ∑ k, τ (m k * x) * τ (m k * y) = τ (u * star x * y) := by
  rw [← h.sum_mul_left]
  refine sum_congr rfl fun k _ => ?_
  rw [← h.trace_star (m k * x), star_mul]

/-- The self-adjoint parts of the frame are a self-dual family. -/
theorem isHermFrame [Invertible (2 : R)] (hs : ∀ (r : R) (x : A), star (r • x) = r • star x) :
    IsHermFrame τ u fun k => (⅟2 : R) • (m k + star (m k)) where
  star_eq b := by rw [hs, star_add, star_star, add_comm]
  unit_mul b := by
    rw [mul_smul_comm, mul_add, h.unit_mul, ← h.star_unit, ← star_mul, ← h.unit_comm, h.unit_mul]
  frame p hp := by
    have h1 : ∀ k, τ (p * (⅟2 : R) • (m k + star (m k))) = τ (p * star (m k)) := fun k => by
      have : τ (p * m k) = τ (p * star (m k)) := by
        rw [← h.trace_star, star_mul, hp, h.trace_mul_comm]
      rw [mul_smul_comm, map_smul, mul_add, map_add, this, ← two_mul, smul_eq_mul,
        invOf_mul_cancel_left]
    have h2 := congrArg star (h.frame p)
    rw [star_sum, star_mul, hp, h.star_unit, ← h.unit_comm] at h2
    simp only [h1]
    simp only [hs, smul_comm _ (⅟2 : R), smul_add, sum_add_distrib, ← smul_sum] at h2 ⊢
    rw [h2, h.frame, ← add_smul, invOf_two_add_invOf_two, one_smul]

/-- The skew-adjoint parts of the frame are a dual family. -/
theorem isSkewFrame [Invertible (2 : R)] (hs : ∀ (r : R) (x : A), star (r • x) = r • star x) :
    IsSkewFrame τ u fun k => (⅟2 : R) • (m k - star (m k)) where
  star_eq b := by rw [hs, star_sub, star_star, ← smul_neg, neg_sub]
  unit_mul b := by
    rw [mul_smul_comm, mul_sub, h.unit_mul, ← h.star_unit, ← star_mul, ← h.unit_comm, h.unit_mul]
  frame p hp := by
    have h1 : ∀ k, τ (p * (⅟2 : R) • (m k - star (m k))) = -τ (p * star (m k)) := fun k => by
      have : τ (p * m k) = -τ (p * star (m k)) := by
        rw [← h.trace_star, star_mul, hp, mul_neg, map_neg, h.trace_mul_comm]
      rw [mul_smul_comm, map_smul, mul_sub, map_sub, this, ← neg_add', ← two_mul, smul_eq_mul,
        mul_neg, invOf_mul_cancel_left]
    have h2 := congrArg star (h.frame p)
    rw [star_sum, star_mul, hp, h.star_unit, neg_mul, ← h.unit_comm] at h2
    simp only [h1]
    simp only [hs, neg_smul, smul_comm _ (⅟2 : R), smul_sub, sum_sub_distrib, sum_neg_distrib,
      ← smul_sum] at h2 ⊢
    rw [h2, h.frame, neg_neg, smul_neg, ← neg_add', ← add_smul, invOf_two_add_invOf_two, one_smul]

theorem trace_mul_scalar {a b : A} (ha : star a = a) (hb : star b = b) (i : σ) :
    τ (a * b * s i) = if i = i₀ then τ (u * (a * b)) else 0 := by
  rw [← h.orthonormal i i₀ a b ha hb, h.scalar_zero, h.star_unit, ← h.unit_comm, h.unit_mul_scalar]

/-- The central element `∑ m x m*`. -/
def conjSum (_ : IsTraceFrame τ u m s i₀ ε) (x : A) : A := ∑ k, m k * x * star (m k)

theorem conjSum_comm (x y : A) : h.conjSum x * y = y * h.conjSum x := by
  rw [conjSum, h.sum_conj, smul_mul_assoc, mul_smul_comm, sum_mul, mul_sum]
  refine congrArg _ (sum_congr rfl fun i _ => ?_)
  rw [smul_mul_assoc, mul_smul_comm, h.scalar_comm]

theorem star_conjSum {x : A} (hx : star x = -x) : star (h.conjSum x) = -h.conjSum x := by
  rw [conjSum, star_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun k _ => ?_
  rw [star_mul, star_mul, star_star, hx]
  noncomm_ring

/-- `2 (∑ m m + ∑ m m*) = …`: the sum of the squares is a multiple of the unit. -/
theorem sum_sq_add : ∑ k, m k * (m k + star (m k)) = (ε + Fintype.card σ * τ u) • u := by
  have h1 : ∑ k, m k * m k = ε • u := by
    have := h.sum_sq 1
    simpa only [mul_one, star_one] using this
  have h2 : ∑ k, m k * star (m k) = ((Fintype.card σ : R) * τ u) • u := by
    have h3 := h.sum_conj 1
    simp only [mul_one, one_mul] at h3
    have h4 : ∀ i, τ (star (s i)) = if i = i₀ then τ u else 0 := fun i => by
      have := h.trace_mul_scalar (star_one A) (star_one A) i
      simp only [mul_one, one_mul] at this
      rw [h.trace_star, this]
    simp only [h4, ite_smul, zero_smul, sum_ite_eq', mem_univ, if_true] at h3
    rw [h3, h.scalar_zero, smul_smul]
  simp only [mul_add, sum_add_distrib]
  rw [h1, h2, add_smul]

variable {e : β → A} (he : IsHermFrame τ u e)
include he

theorem two_sum_coeff (x : A) : ∑ b, (2 * τ (x * e b)) • e b = u * (x + star x) := by
  rw [← he.frame _ (by rw [star_add, star_star, add_comm])]
  refine sum_congr rfl fun b _ => ?_
  rw [add_mul, map_add, ← h.trace_star (star x * e b), star_mul, star_star, he.star_eq,
    h.trace_mul_comm (e b), two_mul]

/-- `2 ∑ f(e, e) = ∑ f(m, m + m*)`. -/
theorem two_sum_herm {M : Type*} [AddCommGroup M] [Module R M] (f : A →ₗ[R] A →ₗ[R] M) :
    (2 : R) • ∑ b, f (e b) (e b) = ∑ k, f (m k) (u * (m k + star (m k))) := by
  have h1 : ∀ b, f (e b) (e b) = ∑ k, τ (e b * star (m k)) • f (m k) (e b) := fun b => by
    have := h.sum_frame (f.flip (e b)) (e b)
    rw [he.unit_mul] at this
    exact this.symm
  simp only [h1]
  rw [sum_comm, smul_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [← star_star (m k), star_star (star (m k)), add_comm, ← h.two_sum_coeff he, map_sum, smul_sum]
  refine sum_congr rfl fun b _ => ?_
  rw [map_smul, smul_smul, h.trace_mul_comm (star (m k)), star_star]

/-- `∑ τ(x e) τ(e y) = τ(x y)` for self-adjoint `x` in the factor. -/
theorem sum_herm_mul {x : A} (hx : star x = x) (hu : u * x = x) (y : A) :
    ∑ b, τ (e b * x) * τ (e b * y) = τ (x * y) := by
  have := congrArg (τ ∘ₗ LinearMap.mulRight R y) (he.frame x hx)
  rw [map_sum, hu] at this
  refine Eq.trans (sum_congr rfl fun b _ => ?_) this
  rw [map_smul, h.trace_mul_comm (e b)]
  rfl

/-- The trace form of the adjoint action on the self-adjoint elements. -/
theorem two_sum_bracket {k k' : A} (hk : star k = -k) (hu : u * k = k)
    (hu' : u * k' = k') :
    2 * ∑ b, ∑ a, τ (⁅e a, e b⁆ * k) * τ (⁅e a, e b⁆ * k') =
      2 * (τ (h.conjSum k * k') - (Fintype.card σ * τ u + 2 * ε) * τ (k * k')) := by
  have h1 : ∀ x y z : A, τ (⁅x, y⁆ * z) = τ (x * ⁅y, z⁆) := fun x y z => by
    rw [Ring.lie_def, Ring.lie_def, sub_mul, mul_sub, map_sub, map_sub, mul_assoc, mul_assoc,
      h.trace_mul_comm y, mul_assoc]
  have h2 : ∀ b, ∑ a, τ (⁅e a, e b⁆ * k) * τ (⁅e a, e b⁆ * k') = τ (⁅e b, k⁆ * ⁅e b, k'⁆) :=
    fun b => by
      refine (sum_congr rfl fun a _ => by rw [h1, h1]).trans (h.sum_herm_mul he ?_ ?_ _)
      · rw [Ring.lie_def, star_sub, star_mul, star_mul, hk, he.star_eq]
        noncomm_ring
      · rw [Ring.lie_def, mul_sub, ← mul_assoc, ← mul_assoc, he.unit_mul, hu]
  have h3 : ∀ b, τ (⁅e b, k⁆ * ⁅e b, k'⁆) =
      2 * τ (e b * k * e b * k') - τ (e b * e b * (k * k' + k' * k)) := fun b => by
    have e1 : τ (k * e b * k' * e b) = τ (e b * k * e b * k') := by
      rw [mul_assoc k, mul_assoc k, h.trace_mul_comm, mul_assoc (e b * k'), h.trace_mul_comm]
      simp only [mul_assoc]
    have e2 : τ (e b * k * k' * e b) = τ (e b * e b * (k * k')) := by
      rw [h.trace_mul_comm]; simp only [mul_assoc]
    have e3 : τ (k * e b * e b * k') = τ (e b * e b * (k' * k)) := by
      rw [mul_assoc, mul_assoc, h.trace_mul_comm]; simp only [mul_assoc]
    rw [Ring.lie_def, Ring.lie_def, sub_mul, mul_sub, mul_sub, map_sub, map_sub, map_sub, mul_add,
      map_add]
    simp only [← mul_assoc] at e1 e2 e3 ⊢
    rw [e1, e2, e3]
    ring
  have hc : ∀ x y, u * x * y = x * (u * y) := fun x y => by rw [h.unit_comm, mul_assoc]
  have h4 : 2 * ∑ b, τ (e b * k * e b * k') = τ (h.conjSum k * k') - ε * τ (k * k') := by
    have := h.two_sum_herm he (LinearMap.mk₂ R (fun x x' => τ (x * k * x' * k'))
      (fun _ _ _ => by simp only [add_mul, map_add])
      (fun _ _ _ => by simp only [smul_mul_assoc, map_smul])
      (fun _ _ _ => by simp only [mul_add, add_mul, map_add])
      (fun _ _ _ => by simp only [mul_smul_comm, smul_mul_assoc, map_smul]))
    refine Eq.trans this ?_
    have h5 : ∀ j, τ (m j * k * (u * (m j + star (m j))) * k') =
        τ (m j * k * m j * k') + τ (m j * k * star (m j) * k') := fun j => by
      rw [mul_assoc (m j * k), hc, hu', add_mul, mul_add, map_add]
      simp only [mul_assoc]
    refine (sum_congr rfl fun j _ => h5 j).trans ?_
    rw [sum_add_distrib, ← map_sum, ← map_sum, ← sum_mul, ← sum_mul, h.sum_sq, hk, mul_neg, hu,
      smul_mul_assoc, map_smul, neg_mul, map_neg, conjSum, smul_eq_mul]
    ring
  have h6 : 2 * ∑ b, τ (e b * e b * (k * k' + k' * k)) =
      2 * (ε + Fintype.card σ * τ u) * τ (k * k') := by
    have := h.two_sum_herm he (LinearMap.mk₂ R (fun x x' => τ (x * x' * (k * k' + k' * k)))
      (fun _ _ _ => by simp only [add_mul, map_add])
      (fun _ _ _ => by simp only [smul_mul_assoc, map_smul])
      (fun _ _ _ => by simp only [mul_add, add_mul, map_add]; abel)
      (fun _ _ _ => by simp only [mul_smul_comm, smul_mul_assoc, map_smul]))
    refine Eq.trans this ?_
    have h5 : ∀ j, τ (m j * (u * (m j + star (m j))) * (k * k' + k' * k)) =
        τ (m j * (m j + star (m j)) * (k * k' + k' * k)) := fun j => by
      rw [mul_assoc (m j), hc, mul_add u, ← mul_assoc u, ← mul_assoc u, hu, hu', ← mul_assoc]
    refine (sum_congr rfl fun j _ => h5 j).trans ?_
    rw [← map_sum, ← sum_mul, h.sum_sq_add, smul_mul_assoc, map_smul, mul_add, ← mul_assoc,
      ← mul_assoc, hu, hu', map_add, h.trace_mul_comm k', smul_eq_mul]
    ring
  rw [mul_sum, sum_congr rfl fun b _ => by rw [h2, h3]]
  rw [← mul_sum, sum_sub_distrib, ← mul_sum, mul_sub, mul_left_comm, h4, h6]
  ring

/-- **The brackets of a self-dual family.** -/
theorem sum_bracket (h2 : ∀ a b : R, 2 * a = 2 * b → a = b) {y : γ → A} (hy : IsSkewFrame τ u y)
    (f : A →ₗ[R] A →ₗ[R] R)
    (hf : ∀ z, star z = -z → (∀ x, z * x = x * z) → ∀ w, f w z = 0) :
    ∑ a, ∑ b, f ⁅e a, e b⁆ ⁅e a, e b⁆ =
      (Fintype.card σ * τ u + 2 * ε) * ∑ a, f (y a) (y a) := by
  have h3 : ∀ a b, ⁅e a, e b⁆ = -∑ i, τ (⁅e a, e b⁆ * y i) • y i := fun a b => by
    rw [hy.frame, neg_neg, Ring.lie_def, mul_sub, ← mul_assoc, ← mul_assoc, he.unit_mul,
      he.unit_mul]
    rw [Ring.lie_def, star_sub, star_mul, star_mul, he.star_eq, he.star_eq, neg_sub]
  have h4 : ∀ a b, f ⁅e a, e b⁆ ⁅e a, e b⁆ =
      ∑ i, ∑ j, τ (⁅e a, e b⁆ * y i) * τ (⁅e a, e b⁆ * y j) * f (y i) (y j) := fun a b => by
    have h5 : ∀ (r : γ → R) x, f (∑ i, r i • y i) x = ∑ i, r i * f (y i) x := fun r x => by
      simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul]
    have h6 : ∀ (r : γ → R) x, f x (∑ i, r i • y i) = ∑ i, r i * f x (y i) := fun r x => by
      simp only [map_sum, map_smul, smul_eq_mul]
    conv_lhs => rw [h3 a b]
    simp only [map_neg, LinearMap.neg_apply, neg_neg]
    rw [h5]
    refine sum_congr rfl fun i _ => ?_
    rw [h6, mul_sum]
    exact sum_congr rfl fun j _ => (mul_assoc ..).symm
  have h5 : ∀ i j, ∑ b, ∑ a, τ (⁅e a, e b⁆ * y i) * τ (⁅e a, e b⁆ * y j) =
      τ (h.conjSum (y i) * y j) - (Fintype.card σ * τ u + 2 * ε) * τ (y i * y j) := fun i j =>
    h2 _ _ (h.two_sum_bracket he (hy.star_eq i) (hy.unit_mul i) (hy.unit_mul j))
  have h6 : ∑ a, ∑ b, f ⁅e a, e b⁆ ⁅e a, e b⁆ =
      ∑ i, ∑ j, (∑ b, ∑ a, τ (⁅e a, e b⁆ * y i) * τ (⁅e a, e b⁆ * y j)) * f (y i) (y j) := by
    simp only [h4]
    rw [sum_comm]
    simp only [sum_mul]
    rw [sum_congr rfl fun b _ => sum_comm, sum_comm]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_congr rfl fun b _ => sum_comm, sum_comm]
  rw [h6, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  have h7 : ∀ z, star z = -z → ∑ j, τ (z * y j) * f (y i) (y j) = -f (y i) (u * z) := fun z hz => by
    rw [← map_neg, ← hy.frame z hz, map_sum]
    exact sum_congr rfl fun j _ => by rw [map_smul, smul_eq_mul]
  have h8 := h7 _ (h.star_conjSum (hy.star_eq i))
  have h9 := h7 _ (hy.star_eq i)
  rw [hf (u * h.conjSum (y i))] at h8
  · simp only [h5, sub_mul, sum_sub_distrib, mul_assoc, ← mul_sum]
    rw [h8, h9, hy.unit_mul]
    ring
  · rw [star_mul, h.star_conjSum (hy.star_eq i), h.star_unit, neg_mul, h.unit_comm]
  · intro x
    rw [mul_assoc, h.conjSum_comm, ← mul_assoc, h.unit_comm, mul_assoc]

end IsTraceFrame

end LieCohomology
