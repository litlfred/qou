import CompactQuantumMetrics.OqSU2BraidedBialgebra

/-!
# The antipode of the braided product on `O_q(SU(2))`

The braided antipode is `S̲(a) = S(a₂) r(S²(a₃) S(a₁), a₄)`. It satisfies
`S̲(a₁) ·̲ a₂ = ε(a) = a₁ ·̲ S̲(a₂)` (`bmul_antipode_left`, `bmul_antipode_right`).

The left identity is one application of `r(x, y S(z))`. For the right identity a second formula is used,
`S'(a) = S(a₂) r(S(a₁), S²(a₃)) υ(a₄)` with `υ(a) = r(S²(a₁), a₂)`: it satisfies `a₁ ·̲ S'(a₂) = ε(a)` because
`υ` has the convolution inverse `a ↦ r(a₁, S(a₂))` (Drinfeld's element and its inverse). As the braided
product is associative and the comultiplication is coassociative, `S̲ = S'`.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9
[majid1995].
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

open TensorProduct

variable {R : Type*} [CommRing R] (s : Rˣ)

local notation "A" => OqSU2 R (s ^ 2 : Rˣ)
local notation "r" => rForm s
local notation "S" => antipode (s ^ 2)
local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)

/-- `a ↦ f(a₁) a₂`. -/
noncomputable def actl (f : A →ₗ[R] R) : A →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ TensorProduct.map f .id ∘ₗ (coprod (s ^ 2)).toLinearMap

/-- `a ↦ a₁ f(a₂)`. -/
noncomputable def actr (f : A →ₗ[R] R) : A →ₗ[R] A :=
  (TensorProduct.rid R A).toLinearMap ∘ₗ TensorProduct.map .id f ∘ₗ (coprod (s ^ 2)).toLinearMap

/-- `x ⊗ y ↦ r(S²(y₁) x, y₂)`, as a map `x ↦ (y ↦ …)`. -/
noncomputable def wForm : A →ₗ[R] A →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => TensorProduct.lift (r ∘ₗ LinearMap.mulRight R x ∘ₗ S ∘ₗ S) (coprod (s ^ 2) y))
    (fun x x' y => by
      generalize coprod (s ^ 2) y = t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp [mul_add]
      | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]; abel)
    (fun c x y => by
      generalize coprod (s ^ 2) y = t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp
      | add a b ha hb => rw [map_add, map_add, ha, hb, smul_add])
    (fun x y y' => by rw [map_add, map_add]) (fun c x y => by rw [map_smul, map_smul])

/-- **The braided antipode** `a ↦ S(a₂) r(S²(a₃) S(a₁), a₄)`. -/
noncomputable def bS : A →ₗ[R] A :=
  (TensorProduct.rid R A).toLinearMap ∘ₗ TensorProduct.map S (TensorProduct.lift (wForm s ∘ₗ S)) ∘ₗ
    (TensorProduct.assoc R A A A).toLinearMap ∘ₗ
    TensorProduct.map ((TensorProduct.comm R A A).toLinearMap ∘ₗ (coprod (s ^ 2)).toLinearMap) .id ∘ₗ
    (coprod (s ^ 2)).toLinearMap

variable {s}
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → OqSU2 R (s ^ 2)}

theorem wForm_corep (hC : Corep C) (x : A) (i j : ι) :
    wForm s x (C i j) = ∑ z, r (S (S (C i z)) * x) (C z j) := by
  simp [wForm, hC.coprod_eq]

theorem bS_corep (hC : Corep C) (i j : ι) :
    bS s (C i j) = ∑ x, ∑ y, ∑ z, r (S (S (C y z)) * S (C i x)) (C z j) • S (C x y) := by
  simp only [bS, LinearMap.comp_apply, AlgHom.toLinearMap_apply, hC.coprod_eq, map_sum,
    TensorProduct.map_tmul, TensorProduct.sum_tmul, LinearEquiv.coe_coe, TensorProduct.comm_tmul,
    TensorProduct.assoc_tmul, LinearMap.id_apply, TensorProduct.lift.tmul, wForm_corep hC,
    TensorProduct.rid_tmul, Finset.sum_smul]
  trace_state
  sorry

/-- The braided product, `a ·̲ b = a₂ b₂ r(S(a₁) a₃, S(b₁))`, with `b = S(D_kl)`. -/
theorem bmul_antipode_corep {κ : Type*} [Fintype κ] [DecidableEq κ] {D : κ → κ → OqSU2 R (s ^ 2)}
    (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    bmul s (C i j ⊗ₜ S (D k l)) =
      ∑ a, ∑ b, ∑ m, r (S (C i a) * C b j) (S (S (D m l))) • (C a b * S (D k m) : A) := by
  sorry

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
