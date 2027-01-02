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

/-! ### Orders of summation -/

theorem sum_ord₉ {α β γ δ₁ ε ζ η θ κ₉ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ] [Fintype η] [Fintype θ] [Fintype κ₉]
    (F : α → β → γ → δ₁ → ε → ζ → η → θ → κ₉ → M) :
    ∑ k, ∑ x, ∑ y, ∑ z, ∑ w, ∑ p, ∑ m, ∑ a, ∑ b, F k x y z w p m a b =
      ∑ a, ∑ b, ∑ p, ∑ y, ∑ z, ∑ m, ∑ w, ∑ x, ∑ k, F k x y z w p m a b := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.2.2.2.2.1, x.2.2.2.2.2.2.2.2, x.2.2.2.2.2.1, x.2.2.1, x.2.2.2.1, x.2.2.2.2.2.2.1, x.2.2.2.2.1, x.2.1, x.1),
    fun x => (x.2.2.2.2.2.2.2.2, x.2.2.2.2.2.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2.2.1, x.2.2.1, x.2.2.2.2.2.1, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₁₀ {α β γ δ₁ ε ζ η θ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ] [Fintype η] [Fintype θ]
    (F : α → β → γ → δ₁ → ε → ζ → η → θ → M) :
    ∑ k, ∑ x, ∑ y, ∑ z, ∑ p, ∑ m, ∑ a, ∑ b, F k x y z p m a b =
      ∑ a, ∑ b, ∑ p, ∑ x, ∑ z, ∑ m, ∑ k, ∑ y, F k x y z p m a b := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.2.2.2.1, x.2.2.2.2.2.2.2, x.2.2.2.2.1, x.2.1, x.2.2.2.1, x.2.2.2.2.2.1, x.1, x.2.2.1),
    fun x => (x.2.2.2.2.2.2.1, x.2.2.2.1, x.2.2.2.2.2.2.2, x.2.2.2.2.1, x.2.2.1, x.2.2.2.2.2.1, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

variable {R : Type*} [CommRing R] (s : Rˣ)

local notation "A" => OqSU2 R (s ^ 2 : Rˣ)
local notation "r" => rForm s
local notation "S" => antipode (s ^ 2)
local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)

/-- `x ⊗ y ↦ r(S²(y₁) x, y₂)`, as a map `x ↦ (y ↦ …)`. -/
noncomputable def wForm : A →ₗ[R] A →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => TensorProduct.lift (r ∘ₗ LinearMap.mulRight R x ∘ₗ S ∘ₗ S) (coprod (s ^ 2) y))
    (fun x x' y => by
      beta_reduce
      generalize coprod (s ^ 2) y = t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp [mul_add]
      | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]; abel)
    (fun c x y => by
      beta_reduce
      generalize coprod (s ^ 2) y = t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp
      | add a b ha hb => rw [map_add, map_add, ha, hb, smul_add])
    (fun x y y' => by beta_reduce; rw [map_add, map_add]) (fun c x y => by beta_reduce; rw [map_smul, map_smul])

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
  exact Finset.sum_comm

/-- The contragredient `S(C)ᵀ` is a corepresentation. -/
theorem isCorep_antipode (hC : Corep C) : Corep (fun i j => S (C j i)) where
  coprod_eq i j := hC.coprod_antipode j i
  counit_eq i j := by rw [counit_antipode hC]; simp [eq_comm]

theorem isCorep_antipode₂ (hC : Corep C) : Corep (fun i j => S (S (C i j))) :=
  isCorep_antipode (isCorep_antipode hC)

/-- The braided product of two matrix coefficients. -/
theorem bmul_tmul_corep {κ : Type*} [Fintype κ] [DecidableEq κ] {D : κ → κ → OqSU2 R (s ^ 2)}
    (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    bmul s (C i j ⊗ₜ D k l) =
      ∑ p, ∑ m, ∑ a, ∑ b, (r (C p j) (S (D k m)) * r (C i a) (D m b)) • (C a p * D b l : A) := by
  simp only [bmul, LinearMap.comp_apply, legP_corep _ hC hD, legL_corep _ hC hD, map_sum, map_smul,
    LinearMap.compl₂_apply, LinearMap.mul'_apply, Finset.smul_sum, smul_smul]

/-- `Σ_y S²(C_yz) S(C_ay) = δ_az`. -/
theorem antipode₂_mul_antipode (hC : Corep C) (a z : ι) :
    ∑ y, S (S (C y z)) * S (C a y) = if a = z then 1 else 0 := by
  have h := congrArg S (hC.mul_antipode a z)
  simp only [map_sum, antipode_mul] at h
  rw [h]; split_ifs <;> simp [antipode_one]

/-- `Σ_j S²(C_jc) S(C_bj) = δ_bc`, and `Σ_y S(C_iy) S²(C_yj)` is the other order. -/
theorem antipode_mul_antipode₂ (hC : Corep C) (a z : ι) :
    ∑ y, S (C y z) * S (S (C a y)) = if a = z then 1 else 0 := by
  have h := congrArg S (hC.antipode_mul a z)
  simp only [map_sum, antipode_mul] at h
  rw [h]; split_ifs <;> simp [antipode_one]

theorem r_ite_left (hC : Corep C) (P : Prop) [Decidable P] (i j : ι) :
    r (if P then (1 : A) else 0) (C i j) = if P ∧ i = j then 1 else 0 := by
  by_cases h : P <;> simp [h, rForm_one_left, hC.counit_eq]

theorem r_ite_right (hC : Corep C) (P : Prop) [Decidable P] (i j : ι) :
    r (C i j) (if P then (1 : A) else 0) = if P ∧ i = j then 1 else 0 := by
  by_cases h : P <;> simp [h, rForm_one_right, hC.counit_eq]

/-- **Left antipode identity**: `S̲(a₁) ·̲ a₂ = ε(a)`. -/
theorem bmul_antipode_left (hC : Corep C) (i j : ι) :
    ∑ k, bmul s (bS s (C i k) ⊗ₜ C k j) = if i = j then 1 else 0 := by
  have hS := isCorep_antipode hC
  have h1 : ∀ p w m, ∑ x, ∑ k, r (S (C i x)) (C w k) * r (S (C x p)) (S (C k m)) =
      if i = p ∧ w = m then 1 else 0 := fun p w m => by
    simp only [r_antipode_antipode hC hC, r_antipode_left₁ hC hC]
  have h2 : ∀ a b, ∑ y, ∑ z, ∑ m, r (S (S (C y z))) (C z m) * r (S (C a y)) (C m b) =
      if a = b then 1 else 0 := fun a b => by
    simp only [← r_mul_left hC]
    rw [Finset.sum_comm]
    simp only [← LinearMap.sum_apply, ← map_sum, antipode₂_mul_antipode hC, r_ite_left hC]
    by_cases h : a = b <;> simp [h, ite_and]
  calc _ = ∑ a, ∑ b, ∑ p, ∑ y, ∑ z, ∑ m, ∑ w,
        ((∑ x, ∑ k, r (S (C i x)) (C w k) * r (S (C x p)) (S (C k m))) *
          (r (S (S (C y z))) (C z w) * r (S (C a y)) (C m b))) • (S (C p a) * C b j : A) := by
        simp only [bS_corep hC, TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', map_sum, map_smul,
          bmul_tmul_corep hS hC, r_mul_left hC, Finset.smul_sum, Finset.sum_smul, smul_smul, Finset.sum_mul]
        rw [sum_ord₉]
        refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
        congr 1; ring
    _ = ∑ a, ∑ b, (∑ y, ∑ z, ∑ m, r (S (S (C y z))) (C z m) * r (S (C a y)) (C m b)) •
          (S (C i a) * C b j : A) := by
        simp only [h1, Finset.sum_smul]
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        rw [Finset.sum_eq_single i (fun p _ hp => by simp [Ne.symm hp]) (by simp)]
        simp
    _ = _ := by
        simp only [h2, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ, if_true, hC.antipode_mul]

/-- Drinfeld's element `υ(a) = r(S²(a₁), a₂)` on a corepresentation. -/
noncomputable def ups (C : ι → ι → OqSU2 R (s ^ 2)) (i j : ι) : R := ∑ a, r (S (S (C i a))) (C a j)

/-- The convolution inverse `a ↦ r(a₁, S(a₂))` of `υ`. -/
noncomputable def ups' (C : ι → ι → OqSU2 R (s ^ 2)) (i j : ι) : R := ∑ a, r (C i a) (S (C a j))

/-- `a₁ υ'(a₂) = υ'(a₁) S²(a₂)`. -/
theorem ups'_comm (hC : Corep C) (i c : ι) :
    ∑ x, ups' C x c • C i x = ∑ j, ups' C i j • S (S (C j c)) := by
  have hS := isCorep_antipode hC
  have h : ∀ k, ups' C i k • (1 : A) = ∑ p, ∑ m, ups' C p m • (S (C m k) * C i p : A) := fun k => by
    calc ups' C i k • (1 : A) = ∑ p, ∑ m, r (C i p) (S (C m k)) • (∑ j, C p j * S (C j m) : A) := by
          simp [hC.mul_antipode, ups', Finset.sum_smul]
      _ = ∑ j, ∑ p, ∑ m, r (C i p) (S (C m k)) • (C p j * S (C j m) : A) := by
          simp only [Finset.smul_sum]; exact sum_rot₃ _
      _ = ∑ j, ∑ p, ∑ m, r (C p j) (S (C j m)) • (S (C m k) * C i p : A) :=
          Finset.sum_congr rfl fun j _ => r_comm hC hS i j k j
      _ = _ := by simp only [ups', Finset.sum_smul]; exact (sum_rot₃ _).symm
  calc _ = ∑ p, ∑ m, ups' C p m • ((∑ k, S (S (C k c)) * S (C m k)) * C i p : A) := by
        simp [antipode₂_mul_antipode hC, ite_mul]
    _ = ∑ k, S (S (C k c)) * ∑ p, ∑ m, ups' C p m • (S (C m k) * C i p : A) := by
        simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, mul_assoc]
        exact (sum_rot₃ _)
    _ = _ := by simp only [← h, mul_smul_comm, mul_one]

theorem ups'_mul_ups (hC : Corep C) (i j : ι) : ∑ z, ups' C i z * ups C z j = if i = j then 1 else 0 := by
  calc _ = ∑ a, r (∑ z, ups' C i z • S (S (C z a))) (C a j) := by
        simp only [ups, Finset.mul_sum, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
        exact Finset.sum_comm
    _ = ∑ y, r (C i y) (∑ a, S (C y a) * C a j) := by
        simp only [← ups'_comm hC]
        simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, ups',
          r_mul_right hC, Finset.sum_mul]
        rw [sum_rot₃]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
          fun _ _ => mul_comm _ _
    _ = _ := by
        simp only [hC.antipode_mul, r_ite_right hC]
        by_cases h : i = j <;> simp [h, ite_and]

/-- The second formula for the braided antipode. -/
noncomputable def bS' (C : ι → ι → OqSU2 R (s ^ 2)) (i j : ι) : A :=
  ∑ x, ∑ y, ∑ z, (r (S (C i x)) (S (S (C y z))) * ups C z j) • S (C x y)

theorem bmul_bS' (hC : Corep C) (i j : ι) :
    ∑ k, bmul s (C i k ⊗ₜ bS' C k j) = if i = j then 1 else 0 := by
  have hS := isCorep_antipode hC
  have hS₂ := isCorep_antipode₂ hC
  calc _ = ∑ a, ∑ b, ∑ p, ∑ x, ∑ z, ∑ m,
        ((∑ k, ∑ y, r (C p k) (S (S (C m y))) * r (S (C k x)) (S (S (C y z)))) *
          (ups C z j * r (C i a) (S (C b m)))) • (C a p * S (C x b) : A) := by
        simp only [bS', TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul,
          bmul_tmul_corep hC hS, Finset.smul_sum, Finset.sum_smul, smul_smul, Finset.sum_mul]
        rw [sum_ord₁₀]
        refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
        congr 1; ring
    _ = ∑ a, ∑ b, (∑ z, ups C z j * r (C i a) (S (C b z))) • (∑ p, C a p * S (C p b) : A) := by
        simp only [r_antipode_left₂ hC hS₂, Finset.sum_smul, Finset.smul_sum]
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [Finset.sum_eq_single p (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
        refine Finset.sum_congr rfl fun z _ => ?_
        rw [Finset.sum_eq_single z (fun x _ hx => by simp [hx]) (by simp)]
        simp
    _ = (∑ z, ups' C i z * ups C z j) • (1 : A) := by
        simp only [hC.mul_antipode, smul_ite, smul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true, ups',
          Finset.sum_mul, Finset.sum_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]
    _ = _ := by rw [ups'_mul_ups hC]; split_ifs <;> simp

theorem bS_eq (hC : Corep C) (i j : ι) : bS s (C i j) = bS' C i j := by
  have h1 : bS s (C i j) = ∑ l, bmul s ((∑ k, bmul s (bS s (C i k) ⊗ₜ C k l)) ⊗ₜ bS' C l j) := by
    simp only [TensorProduct.sum_tmul, map_sum, bmul_assoc]
    rw [Finset.sum_comm]
    simp only [← map_sum, ← TensorProduct.tmul_sum, bmul_bS' hC]
    rw [Finset.sum_eq_single j (fun k _ hk => by simp [hk]) (by simp)]
    simp [bmul_one]
  rw [h1]
  simp only [bmul_antipode_left hC]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [Ne.symm hk]) (by simp)]
  simp [one_bmul]

/-- **Right antipode identity**: `a₁ ·̲ S̲(a₂) = ε(a)`. -/
theorem bmul_antipode_right (hC : Corep C) (i j : ι) :
    ∑ k, bmul s (C i k ⊗ₜ bS s (C k j)) = if i = j then 1 else 0 := by
  simp only [bS_eq hC, bmul_bS' hC]

section Product

theorem sum_ups₁ {α β γ δ₁ ε ζ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ]
    (F : α → β → γ → δ₁ → ε → ζ → M) :
    ∑ x, ∑ y, ∑ p, ∑ q, ∑ w, ∑ z, F x y p q w z =
      ∑ x, ∑ z, ∑ w, ∑ p, ∑ q, ∑ y, F x y p q w z := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.1, x.2.2.2.2.2, x.2.2.2.2.1, x.2.2.1, x.2.2.2.1, x.2.1),
    fun x => (x.1, x.2.2.2.2.2, x.2.2.2.1, x.2.2.2.2.1, x.2.2.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ups₂ {α β γ δ₁ ε M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε]
    (F : α → β → γ → δ₁ → ε → M) :
    ∑ x, ∑ z, ∑ w, ∑ p, ∑ q, F x z w p q =
      ∑ q, ∑ x, ∑ z, ∑ w, ∑ p, F x z w p q := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.2, x.1, x.2.1, x.2.2.1, x.2.2.2.1),
    fun x => (x.2.1, x.2.2.1, x.2.2.2.1, x.2.2.2.2, x.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ups₃ {α β γ δ₁ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁]
    (F : α → β → γ → δ₁ → M) :
    ∑ q, ∑ z, ∑ w, ∑ p, F q z w p =
      ∑ p, ∑ q, ∑ w, ∑ z, F q z w p := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2, x.1, x.2.2.1, x.2.1),
    fun x => (x.2.1, x.2.2.2, x.2.2.1, x.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

variable {κ : Type*} [Fintype κ] [DecidableEq κ] {D : κ → κ → OqSU2 R (s ^ 2)}

/-- Drinfeld's functional moves past a coefficient under `r(·, S(y))`. -/
theorem ups'_move (hC : Corep C) (hD : Corep D) (i c : ι) (k l : κ) :
    ∑ x, ups' C x c * r (C i x) (S (D k l)) = ∑ x, ups' C i x * r (S (C x c)) (D k l) := by
  have h := congrArg (fun a => r a (S (D k l))) (ups'_comm hC i c)
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul] at h
  rw [h]
  exact Finset.sum_congr rfl fun x _ => congrArg _
    (r_antipode_antipode (C := fun i j => S (C j i)) (isCorep_antipode hC) hD c x k l)

/-- `r(a, S(b₁)) S(..)`: the two coefficients of `C` and `D` in the second argument change places. -/
theorem ups'_exchange (hC : Corep C) (hD : Corep D) (i j : ι) (q l : κ) :
    ∑ x, ∑ z, ∑ w, r (S (D q z)) (C x w) * r (C i x) (S (C w j * D z l)) =
      ∑ z, ∑ w, r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * ups' C p w := by
  have h : ∀ x, ∑ z, ∑ w, r (S (D q z)) (C x w) • S (C w j * D z l) =
      ∑ z, ∑ w, r (S (D z l)) (C w j) • S (D q z * C x w) := fun x => by
    simp only [antipode_mul]
    exact exchange_antipode (C := fun i j => S (D j i)) (D := C) (isCorep_antipode hD) hC l q x j
  calc _ = ∑ x, r (C i x) (∑ z, ∑ w, r (S (D q z)) (C x w) • S (C w j * D z l)) := by
        simp only [map_sum, map_smul, smul_eq_mul]
    _ = ∑ x, ∑ z, ∑ w, r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * r (C p x) (S (C x w)) :=
        Finset.sum_congr rfl fun x _ => by
          rw [h x]; simp only [map_sum, map_smul, smul_eq_mul, antipode_mul, r_mul_right hC]
    _ = ∑ z, ∑ w, ∑ x, r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * r (C p x) (S (C x w)) :=
        (sum_rot₃ fun z w x => r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * r (C p x) (S (C x w))).symm
    _ = _ := by
        refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ => ?_
        rw [← Finset.mul_sum, Finset.sum_comm]
        simp only [ups', Finset.mul_sum]

/-- `υ'(a b) = υ'(a₁) υ'(b₁) r(S(a₂), b₂) r(S(b₃), a₃)`, on matrix coefficients. -/
theorem ups'_mul (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ups' (fun x y : ι × κ => C x.1 y.1 * D x.2 y.2) (i, k) (j, l) =
      ∑ p, ∑ q, (ups' C i p * ups' D k q) * ∑ w, ∑ z, r (S (C p w)) (D q z) * r (S (D z l)) (C w j) := by
  have hE := isCorep_antipode hC
  have hF := isCorep_antipode hD
  have h1 : ∀ x y, r (C i x * D k y) (S (C x j * D y l)) =
      ∑ p, ∑ q, (∑ w, r (C i p) (S (C w j)) * r (D k q) (S (C x w))) *
        ∑ z, r (C p x) (S (D z l)) * r (D q y) (S (D y z)) := fun x y => by
    rw [antipode_mul, r_mul_right (isCorep_mul hC hD) (i, k) (x, y), Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
    rw [r_mul_left hE _ _ j x, r_mul_left hF _ _ l y]
  have h2 : ∀ x z w, ∑ p, r (C i p) (S (C w j)) * r (C p x) (S (D z l)) = r (C i x) (S (C w j * D z l)) :=
    fun x z w => by rw [antipode_mul, r_mul_right hC]
  calc _ = ∑ x, ∑ y, ∑ p, ∑ q, ∑ w, ∑ z, (r (C i p) (S (C w j)) * r (D k q) (S (C x w))) *
          (r (C p x) (S (D z l)) * r (D q y) (S (D y z))) := by
        simp only [← Finset.sum_mul_sum, ← h1]; rw [ups', Fintype.sum_prod_type]
    _ = ∑ x, ∑ z, ∑ w, ∑ p, ∑ q, ∑ y, (r (C i p) (S (C w j)) * r (D k q) (S (C x w))) *
          (r (C p x) (S (D z l)) * r (D q y) (S (D y z))) := sum_ups₁ _
    _ = ∑ x, ∑ z, ∑ w, ∑ p, (r (C i p) (S (C w j)) * r (C p x) (S (D z l))) *
          ∑ q, ups' D q z * r (D k q) (S (C x w)) := by
        refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ =>
          Finset.sum_congr rfl fun p _ => ?_
        simp only [ups', Finset.mul_sum, Finset.sum_mul]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun y _ => by ring
    _ = ∑ x, ∑ z, ∑ w, ∑ p, ∑ q, (r (C i p) (S (C w j)) * r (C p x) (S (D z l))) *
          (ups' D k q * r (S (D q z)) (C x w)) := by simp only [ups'_move hD hC, Finset.mul_sum]
    _ = ∑ q, ∑ x, ∑ z, ∑ w, ∑ p, (r (C i p) (S (C w j)) * r (C p x) (S (D z l))) *
          (ups' D k q * r (S (D q z)) (C x w)) := sum_ups₂ _
    _ = ∑ q, ups' D k q * ∑ x, ∑ z, ∑ w, r (S (D q z)) (C x w) * r (C i x) (S (C w j * D z l)) := by
        simp only [← h2, Finset.mul_sum]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun z _ =>
          Finset.sum_congr rfl fun w _ => Finset.sum_congr rfl fun p _ => by ring
    _ = ∑ q, ∑ z, ∑ w, ∑ p, (ups' C i p * ups' D k q) * (r (S (C p w)) (D q z) * r (S (D z l)) (C w j)) := by
        simp only [ups'_exchange hC hD, mul_comm (r (C i _) _) (ups' C _ _), ups'_move hC hD, Finset.mul_sum]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ =>
          Finset.sum_congr rfl fun p _ => by ring
    _ = ∑ p, ∑ q, ∑ w, ∑ z, (ups' C i p * ups' D k q) * (r (S (C p w)) (D q z) * r (S (D z l)) (C w j)) :=
        sum_ups₃ _
    _ = _ := by simp only [Finset.mul_sum]

end Product

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
