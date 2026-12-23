import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Finiteness.Prod

/-!
# Eliminating variables from a determinant, without a basis

Let `F` be an endomorphism of `M × N`, with `M` and `N` free of finite rank over a commutative
ring. If the block `N → N` of `F` is an automorphism `e`, then `det F = det e · det (elim F e)`,
where `elim F e = F₁₁ - F₁₂ e⁻¹ F₂₁` is the endomorphism of `M` left after the `N`-equations are
solved for the `N`-variables (`det_eq_mul_det_elim`). The proof writes `F` as a shear, a block
diagonal map and a shear; a shear has determinant `1` because, after adding one more copy of `N`,
it is a commutator (`det_shear`).

Garoufalidis–Yoon (arXiv 2411.03801, Lemma 4.6) use the case `N = R` to remove a shape parameter
`x_k` solved from an equation `exp f_k = g(x_1, …, x_{k-1}) x_k`.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open LinearMap

variable {R M N : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- The shear `(v, w) ↦ (v + f w, w)`, with inverse the shear by `-f`. -/
def shear (f : N →ₗ[R] M) : (M × N) ≃ₗ[R] (M × N) where
  toFun x := (x.1 + f x.2, x.2)
  invFun x := (x.1 - f x.2, x.2)
  map_add' x y := by ext <;> simp [add_add_add_comm]
  map_smul' c x := by ext <;> simp [smul_add]
  left_inv x := by ext <;> simp
  right_inv x := by ext <;> simp

/-- The shear `(v, w) ↦ (v, w + g v)`. -/
def lowerShear (g : M →ₗ[R] N) : (M × N) ≃ₗ[R] (M × N) where
  toFun x := (x.1, x.2 + g x.1)
  invFun x := (x.1, x.2 - g x.1)
  map_add' x y := by ext <;> simp [add_add_add_comm]
  map_smul' c x := by ext <;> simp [smul_add]
  left_inv x := by ext <;> simp
  right_inv x := by ext <;> simp

/-- On `(M × N) × N`, the shear by `f` from the first copy of `N`, extended by the identity, is
the commutator of the shear by `f` from the second copy and the sum of the two copies. -/
theorem shear_prod_eq_commutator (f : N →ₗ[R] M) :
    ∃ a b : ((M × N) × N) ≃ₗ[R] ((M × N) × N),
      (((a * b * a⁻¹ * b⁻¹ : ((M × N) × N) ≃ₗ[R] ((M × N) × N))) :
        ((M × N) × N) →ₗ[R] ((M × N) × N)) =
      (shear f : (M × N) →ₗ[R] (M × N)).prodMap LinearMap.id := by
  refine ⟨shear (LinearMap.inl R M N ∘ₗ f), lowerShear (LinearMap.snd R M N), ?_⟩
  refine LinearMap.ext fun x => ?_
  have hi : ∀ (c : ((M × N) × N) ≃ₗ[R] ((M × N) × N)) y, c⁻¹ y = c.symm y := fun _ _ => rfl
  ext
  · simp [shear, lowerShear, hi, sub_eq_add_neg]
    abel
  · simp [shear, lowerShear, hi]
  · simp [shear, lowerShear, hi]

variable [Module.Free R M] [Module.Finite R M] [Module.Free R N] [Module.Finite R N]

/-- A shear has determinant one. -/
theorem det_shear (f : N →ₗ[R] M) :
    LinearMap.det (shear f : (M × N) →ₗ[R] (M × N)) = 1 := by
  obtain ⟨a, b, h⟩ := shear_prod_eq_commutator f
  have hd := congrArg LinearMap.det h
  rw [det_prodMap, det_id, mul_one, ← LinearEquiv.coe_det] at hd
  rw [← hd, map_mul, map_mul, map_mul, map_inv, map_inv, mul_right_comm (LinearEquiv.det a),
    mul_inv_cancel, one_mul, mul_inv_cancel, Units.val_one]

theorem det_lowerShear (g : M →ₗ[R] N) :
    LinearMap.det (lowerShear g : (M × N) →ₗ[R] (M × N)) = 1 := by
  rw [← det_shear g, ← LinearMap.det_conj (shear g : (N × M) →ₗ[R] (N × M))
    (LinearEquiv.prodComm R N M)]
  rfl

omit [Module.Free R M] [Module.Finite R M] [Module.Free R N] [Module.Finite R N] in
/-- The endomorphism of `M` left after the `N`-variables are eliminated:
`F₁₁ - F₁₂ e⁻¹ F₂₁`. -/
def elim (F : (M × N) →ₗ[R] (M × N)) (e : N ≃ₗ[R] N) : M →ₗ[R] M :=
  fst R M N ∘ₗ F ∘ₗ inl R M N -
    (fst R M N ∘ₗ F ∘ₗ inr R M N) ∘ₗ (e.symm : N →ₗ[R] N) ∘ₗ snd R M N ∘ₗ F ∘ₗ inl R M N

/-- **Pivot on an invertible block.** `det F = det e · det (elim F e)` when the `N → N` block of
`F` is the automorphism `e`. -/
theorem det_eq_mul_det_elim (F : (M × N) →ₗ[R] (M × N)) (e : N ≃ₗ[R] N)
    (he : ∀ w, (F (0, w)).2 = e w) :
    LinearMap.det F = LinearMap.det (e : N →ₗ[R] N) * LinearMap.det (elim F e) := by
  have hF : F = (shear ((fst R M N ∘ₗ F ∘ₗ inr R M N) ∘ₗ (e.symm : N →ₗ[R] N)) :
      (M × N) →ₗ[R] (M × N)) ∘ₗ (elim F e).prodMap (e : N →ₗ[R] N) ∘ₗ
      (lowerShear ((e.symm : N →ₗ[R] N) ∘ₗ snd R M N ∘ₗ F ∘ₗ inl R M N) :
        (M × N) →ₗ[R] (M × N)) := by
    refine LinearMap.ext fun x => ?_
    have hx : F x = F (x.1, 0) + F (0, x.2) := by rw [← map_add]; simp
    have hs : ∀ a b, F (0, a + b) = F (0, a) + F (0, b) := fun a b => by rw [← map_add]; simp
    rw [hx]
    ext
    · simp [shear, lowerShear, elim, hs]
    · simp [shear, lowerShear, he, add_comm]
  conv_lhs => rw [hF]
  rw [det_comp, det_comp, det_shear, det_lowerShear, det_prodMap, one_mul, mul_one, mul_comm]

end OneLoopTorsion
