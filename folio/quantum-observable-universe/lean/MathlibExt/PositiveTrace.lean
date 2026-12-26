import Mathlib.Data.Real.Star
import MathlibExt.LieCohomology.TraceFrameVanishing
import MathlibExt.OrthonormalExpansion
import Mathlib.LinearAlgebra.Dual.Lemmas

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# The Cartan decomposition of an algebra with involution and a positive trace

Let `A` be a finite-dimensional real algebra with involution and `τ` a linear form with `τ(x y) =
τ(y x)`, `τ(x*) = τ(x)` and `τ(x x*) > 0` for `x ≠ 0`.  Then `A` is the direct sum of the
skew-adjoint elements `K` and the self-adjoint elements `P`, the form `τ(x y)` is positive definite
on `P` and negative definite on `K`, and `K` and `P` are orthogonal.  Orthonormal bases of `K` and
`P` are dual families in the sense of `LieCohomology.IsCasimirFamily`; this holds over every
commutative ring.

* `PositiveTrace.IsPositiveTrace`: the assumptions on `τ`.
* `PositiveTrace.isCasimirFamily`: the dual families.
* `PositiveTrace.bijective`: the form is nondegenerate.
-/

namespace MathlibExt.PositiveTrace

open LieCohomology

variable {A : Type*} [Ring A] [Algebra ℝ A] [StarRing A] [StarModule ℝ A]

/-- A trace that is positive for the involution. -/
structure IsPositiveTrace (τ : A →ₗ[ℝ] ℝ) : Prop where
  mul_comm : ∀ x y, τ (x * y) = τ (y * x)
  apply_star : ∀ x, τ (star x) = τ x
  pos : ∀ x, x ≠ 0 → 0 < τ (x * star x)

variable {τ : A →ₗ[ℝ] ℝ} (h : IsPositiveTrace τ) {K : LieSubalgebra ℝ A} {P : Submodule ℝ A}
  (hK : ∀ x, x ∈ K ↔ star x = -x) (hP : ∀ x, x ∈ P ↔ star x = x)

include hK hP in
theorem isCompl : IsCompl K.toSubmodule P := by
  refine ⟨Submodule.disjoint_def.2 fun x hx hx' => ?_, codisjoint_iff.2
      (eq_top_iff.2 fun x _ => ?_)⟩
  · have h₁ : x = -x := ((hP x).1 hx').symm.trans ((hK x).1 hx)
    have h₂ : (2 : ℝ) • x = 0 := by rw [two_smul]; exact eq_neg_iff_add_eq_zero.1 h₁
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h₂).resolve_left two_ne_zero
  · refine Submodule.mem_sup.2 ⟨(1 / 2 : ℝ) • (x - star x), (hK _).2 ?_, (1 / 2 : ℝ) • (x + star x),
      (hP _).2 ?_, ?_⟩
    · rw [star_smul, star_sub, star_star, star_trivial, ← smul_neg, neg_sub]
    · rw [star_smul, star_add, star_star, star_trivial, add_comm]
    · rw [← smul_add, sub_add_add_cancel, ← two_smul ℝ x, smul_smul]
      norm_num

include h hK hP in
omit [StarModule ℝ A] in
theorem traceForm_eq_zero : ∀ x ∈ K, ∀ z ∈ P, traceForm τ x z = 0 := by
  intro x hx z hz
  have h₁ : τ (x * z) = -τ (x * z) := by
    conv_lhs => rw [← h.apply_star, star_mul, (hK x).1 hx, (hP z).1 hz, mul_neg, map_neg,
        h.mul_comm]
  rw [traceForm_apply]
  linarith

include h in
omit [StarModule ℝ A] in
theorem bijective [FiniteDimensional ℝ A] :
    Function.Bijective ((LinearMap.mul ℝ A).compr₂ τ) := by
  have h₁ : Function.Injective ((LinearMap.mul ℝ A).compr₂ τ) := by
    refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    by_contra h₀
    exact (h.pos x h₀).ne' (DFunLike.congr_fun hx (star x))
  exact ⟨h₁, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    Subspace.dual_finrank_eq.symm).1 h₁⟩

/-- **The dual families** given by orthonormal bases, over a commutative ring. -/
theorem isCasimirFamily {R B α β : Type*} [CommRing R] [Ring B] [Algebra R B] [StarRing B]
    [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] {σ : B →ₗ[R] R}
    (h : ∀ x y, σ (x * y) = σ (y * x)) {K : LieSubalgebra R B} {P : Submodule R B}
    (hK : ∀ x, x ∈ K ↔ star x = -x) (hP : ∀ x, x ∈ P ↔ star x = x) {b : Module.Basis β R P}
    {y : Module.Basis α R K} (hb : ∀ i j, traceForm σ (b i) (b j) = if i = j then 1 else 0)
    (hy : ∀ i j, -traceForm σ (y i) (y j) = if i = j then 1 else 0) :
    IsCasimirFamily (traceForm σ) K P (fun j => (y j : B)) fun i => (b i : B) := by
  refine ⟨h, fun u v w => ?_, fun u hu v hv => (hP _).2 ?_,
    fun u hu v hv => (hK _).2 ?_, fun j => (y j).2, fun i => (b i).2, fun v hv => ?_,
    fun u hu => ?_⟩
  · change σ ((u * v - v * u) * w) = σ (u * (v * w - w * v))
    rw [sub_mul, mul_sub, map_sub, map_sub, mul_assoc, mul_assoc, h v (u * w), mul_assoc]
  · rw [LieRing.of_associative_ring_bracket, star_sub, star_mul, star_mul, (hK u).1 hu, (hP v).1 hv,
      mul_neg, neg_mul, sub_neg_eq_add, neg_add_eq_sub]
  · rw [LieRing.of_associative_ring_bracket, star_sub, star_mul, star_mul, (hP u).1 hu, (hP v).1 hv,
      neg_sub]
  · have h₁ := congrArg Subtype.val (OrthonormalExpansion.sum_smul_eq
      (B := (traceForm σ).compl₁₂ P.subtype P.subtype) hb ⟨v, hv⟩)
    rw [AddSubmonoidClass.coe_finset_sum] at h₁
    exact h₁
  · have h₁ := congrArg Subtype.val (OrthonormalExpansion.sum_smul_eq
      (B := -(traceForm σ).compl₁₂ K.toSubmodule.subtype K.toSubmodule.subtype) hy ⟨u, hu⟩)
    rw [AddSubmonoidClass.coe_finset_sum] at h₁
    refine Eq.trans ?_ (congrArg Neg.neg h₁)
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    change _ = -((-traceForm σ u (y j)) • (y j : B))
    rw [neg_smul, neg_neg]

end MathlibExt.PositiveTrace
