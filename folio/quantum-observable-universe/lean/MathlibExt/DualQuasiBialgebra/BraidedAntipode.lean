import MathlibExt.DualQuasiBialgebra.BraidedBialgebra

/-!
# The antipode of the braided product

The braided antipode of a Hopf algebra with a crossing is `S̲(a) = S(a₂) r(S²(a₃) S(a₁), a₄)`. It satisfies
`S̲(a₁) ·̲ a₂ = ε(a) = a₁ ·̲ S̲(a₂)` (`bmul_antipode_left`, `bmul_antipode_right`) and is a map of comodules (`ad_bS`).

The right identity uses a second formula, `S'(a) = S(a₂) r(S(a₁), S²(a₃)) υ(a₄)` with Drinfeld's functional
`υ(a) = r(S²(a₁), a₂)`. The proofs are those of `CompactQuantumMetrics.OqSU2BraidedAntipode` and
`CompactQuantumMetrics.OqSU2BraidedHaar` for degree two.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9 [majid1995].
-/

set_option autoImplicit false

namespace HopfTransmutation

open TensorProduct DualQuasiBialgebra.CharacterBalancing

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

theorem sum_ord₁₁ {α β γ δ₁ ε M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε]
    (F : α → β → γ → δ₁ → ε → M) :
    ∑ k, ∑ c, ∑ d, ∑ a, ∑ b, F k c d a b =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ k, F k c d a b := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.1, x.2.2.2.2, x.2.1, x.2.2.1, x.1),
    fun x => (x.2.2.2.2, x.2.2.1, x.2.2.2.1, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] (s : Crossing R H)

local notation "r" => Crossing.r s
local notation "S" => HopfAlgebra.antipode R (A := H)

/-- `x ⊗ y ↦ r(S²(y₁) x, y₂)`, as a map `x ↦ (y ↦ …)`. -/
noncomputable def wForm : H →ₗ[R] H →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => TensorProduct.lift (r ∘ₗ LinearMap.mulRight R x ∘ₗ S ∘ₗ S) ((Coalgebra.comul : H →ₗ[R] H ⊗[R] H) y))
    (fun x x' y => by
      generalize (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) y = t
      induction t with
      | tmul a b => simp [mul_add]
      | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]; abel)
    (fun c x y => by
      generalize (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) y = t
      induction t with
      | tmul a b => simp
      | add a b ha hb => rw [map_add, map_add, ha, hb, smul_add])
    (fun x y y' => by rw [map_add, map_add]) (fun c x y => by rw [map_smul, map_smul])

/-- **The braided antipode** `a ↦ S(a₂) r(S²(a₃) S(a₁), a₄)`. -/
noncomputable def bS : H →ₗ[R] H :=
  (TensorProduct.rid R H).toLinearMap ∘ₗ TensorProduct.map S (TensorProduct.lift (wForm s ∘ₗ S)) ∘ₗ
    (TensorProduct.assoc R H H H).toLinearMap ∘ₗ
    TensorProduct.map ((TensorProduct.comm R H H).toLinearMap ∘ₗ (Coalgebra.comul : H →ₗ[R] H ⊗[R] H)) .id ∘ₗ
    (Coalgebra.comul : H →ₗ[R] H ⊗[R] H)

variable {s}
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H}

theorem wForm_corep (hC : Corep (R := R) C) (x : H) (i j : ι) :
    wForm s x (C i j) = ∑ z, r (S (S (C i z)) * x) (C z j) := by
  simp [wForm, hC.coprod_eq]

theorem bS_corep (hC : Corep (R := R) C) (i j : ι) :
    bS s (C i j) = ∑ x, ∑ y, ∑ z, r (S (S (C y z)) * S (C i x)) (C z j) • S (C x y) := by
  simp only [bS, LinearMap.comp_apply, hC.coprod_eq, map_sum,
    TensorProduct.map_tmul, TensorProduct.sum_tmul, LinearEquiv.coe_coe, TensorProduct.comm_tmul,
    TensorProduct.assoc_tmul, LinearMap.id_apply, TensorProduct.lift.tmul, wForm_corep (s := s) hC,
    TensorProduct.rid_tmul, Finset.sum_smul]
  exact Finset.sum_comm

/-- The braided product of two matrix coefficients. -/
theorem bmul_tmul_corep {κ : Type*} [Fintype κ] [DecidableEq κ] {D : κ → κ → H}
    (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    bmul s (C i j ⊗ₜ D k l) =
      ∑ p, ∑ m, ∑ a, ∑ b, (r (C p j) (S (D k m)) * r (C i a) (D m b)) • (C a p * D b l : H) := by
  simp only [bmul, LinearMap.comp_apply, legP_corep _ hC hD, legL_corep _ hC hD, map_sum, map_smul,
    LinearMap.compl₂_apply, LinearMap.mul'_apply, Finset.smul_sum, smul_smul]

/-- `Σ_j S²(C_jc) S(C_bj) = δ_bc`, and `Σ_y S(C_iy) S²(C_yj)` is the other order. -/
theorem antipode_mul_antipode₂ (hC : Corep (R := R) C) (a z : ι) :
    ∑ y, S (C y z) * S (S (C a y)) = if a = z then 1 else 0 := by
  have h := congrArg S (hC.antipode_mul a z)
  simp only [map_sum, HopfAlgebra.antipode_mul_antidistrib] at h
  rw [h]; split_ifs <;> simp [HopfAlgebra.antipode_one]

/-- **Left antipode identity**: `S̲(a₁) ·̲ a₂ = ε(a)`. -/
theorem bmul_antipode_left (hC : Corep (R := R) C) (i j : ι) :
    ∑ k, bmul s (bS s (C i k) ⊗ₜ C k j) = if i = j then 1 else 0 := by
  have hS := isCorep_antipode s.isAntipode hC
  have h1 : ∀ p w m, ∑ x, ∑ k, r (S (C i x)) (C w k) * r (S (C x p)) (S (C k m)) =
      if i = p ∧ w = m then 1 else 0 := fun p w m => by
    simp only [r_antipode_antipode (s := s) hC hC, r_antipode_left₁ (s := s) hC hC]
  have h2 : ∀ a b, ∑ y, ∑ z, ∑ m, r (S (S (C y z))) (C z m) * r (S (C a y)) (C m b) =
      if a = b then 1 else 0 := fun a b => by
    simp only [← r_mul_left (s := s) hC]
    rw [Finset.sum_comm]
    simp only [← LinearMap.sum_apply, ← map_sum, antipode₂_mul_antipode hC, r_ite_left (s := s) hC]
    by_cases h : a = b <;> simp [h, ite_and]
  calc _ = ∑ a, ∑ b, ∑ p, ∑ y, ∑ z, ∑ m, ∑ w,
        ((∑ x, ∑ k, r (S (C i x)) (C w k) * r (S (C x p)) (S (C k m))) *
          (r (S (S (C y z))) (C z w) * r (S (C a y)) (C m b))) • (S (C p a) * C b j : H) := by
        simp only [bS_corep (s := s) hC, TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', map_sum, map_smul,
          bmul_tmul_corep (s := s) hS hC, r_mul_left (s := s) hC, Finset.smul_sum, Finset.sum_smul, smul_smul, Finset.sum_mul]
        rw [sum_ord₉]
        refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
        congr 1; ring
    _ = ∑ a, ∑ b, (∑ y, ∑ z, ∑ m, r (S (S (C y z))) (C z m) * r (S (C a y)) (C m b)) •
          (S (C i a) * C b j : H) := by
        simp only [h1, Finset.sum_smul]
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        rw [Finset.sum_eq_single i (fun p _ hp => by simp [Ne.symm hp]) (by simp)]
        simp
    _ = _ := by
        simp only [h2, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ, ite_true, hC.antipode_mul]

variable (s) in
/-- The second formula for the braided antipode. -/
noncomputable def bS' (C : ι → ι → H) (i j : ι) : H :=
  ∑ x, ∑ y, ∑ z, (r (S (C i x)) (S (S (C y z))) * ups s.u C z j) • S (C x y)

theorem bmul_bS' (hC : Corep (R := R) C) (i j : ι) :
    ∑ k, bmul s (C i k ⊗ₜ bS' s C k j) = if i = j then 1 else 0 := by
  have hS := isCorep_antipode s.isAntipode hC
  have hS₂ := isCorep_antipode₂ s.isAntipode hC
  calc _ = ∑ a, ∑ b, ∑ p, ∑ x, ∑ z, ∑ m,
        ((∑ k, ∑ y, r (C p k) (S (S (C m y))) * r (S (C k x)) (S (S (C y z)))) *
          (ups s.u C z j * r (C i a) (S (C b m)))) • (C a p * S (C x b) : H) := by
        simp only [bS', TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul,
          bmul_tmul_corep (s := s) hC hS, Finset.smul_sum, Finset.sum_smul, smul_smul, Finset.sum_mul]
        rw [sum_ord₁₀]
        refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
        congr 1; ring
    _ = ∑ a, ∑ b, (∑ z, ups s.u C z j * r (C i a) (S (C b z))) • (∑ p, C a p * S (C p b) : H) := by
        simp only [r_antipode_left₂ (s := s) hC hS₂, Finset.sum_smul, Finset.smul_sum]
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [Finset.sum_eq_single p (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
        refine Finset.sum_congr rfl fun z _ => ?_
        rw [Finset.sum_eq_single z (fun x _ hx => by simp [hx]) (by simp)]
        simp
    _ = (∑ z, ups' s.u C i z * ups s.u C z j) • (1 : H) := by
        simp only [hC.mul_antipode, smul_ite, smul_zero, Finset.sum_ite_eq, Finset.mem_univ, ite_true, ups',
          Finset.sum_mul, Finset.sum_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]; rfl
    _ = _ := by rw [ups'_mul_ups (s := s) hC]; split_ifs <;> simp

theorem bS_eq (hC : Corep (R := R) C) (i j : ι) : bS s (C i j) = bS' s C i j := by
  have h1 : bS s (C i j) = ∑ l, bmul s ((∑ k, bmul s (bS s (C i k) ⊗ₜ C k l)) ⊗ₜ bS' s C l j) := by
    simp only [TensorProduct.sum_tmul, map_sum, bmul_assoc]
    rw [Finset.sum_comm]
    simp only [← map_sum, ← TensorProduct.tmul_sum, bmul_bS' (s := s) hC]
    rw [Finset.sum_eq_single j (fun k _ hk => by simp [hk]) (by simp)]
    simp [bmul_one]
  rw [h1]
  simp only [bmul_antipode_left (s := s) hC]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [Ne.symm hk]) (by simp)]
  simp [one_bmul]

/-- **Right antipode identity**: `a₁ ·̲ S̲(a₂) = ε(a)`. -/
theorem bmul_antipode_right (hC : Corep (R := R) C) (i j : ι) :
    ∑ k, bmul s (C i k ⊗ₜ bS s (C k j)) = if i = j then 1 else 0 := by
  simp only [bS_eq (s := s) hC, bmul_bS' (s := s) hC]

variable (s) in
/-- The product `(a ⊗ u)(b ⊗ v) = a ·̲ b ⊗ u v` on `H ⊗ H`. -/
noncomputable def bmulR : (H ⊗[R] H) ⊗[R] (H ⊗[R] H) →ₗ[R] H ⊗[R] H :=
  TensorProduct.map (bmul s) (LinearMap.mul' R H) ∘ₗ (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap

theorem bmulR_tmul (a b u v : H) : bmulR s ((a ⊗ₜ u) ⊗ₜ (b ⊗ₜ v)) = bmul s (a ⊗ₜ b) ⊗ₜ (u * v) := rfl

theorem bmulR_assoc (x y z : H ⊗[R] H) :
    bmulR s (bmulR s (x ⊗ₜ y) ⊗ₜ z) = bmulR s (x ⊗ₜ bmulR s (y ⊗ₜ z)) := by
  induction x with
  | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb]
  | tmul a u =>
    induction y with
    | add a b ha hb => simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, ha, hb]
    | tmul b v =>
      induction z with
      | add a b ha hb => simp only [TensorProduct.tmul_add, map_add, ha, hb]
      | tmul c w => simp only [bmulR_tmul, bmul_assoc, mul_assoc]

theorem bmulR_one (x : H ⊗[R] H) : bmulR s (x ⊗ₜ (1 ⊗ₜ 1)) = x := by
  induction x with
  | add a b ha hb => rw [TensorProduct.add_tmul, map_add, ha, hb]
  | tmul a u => rw [bmulR_tmul, bmul_one, mul_one]

theorem one_bmulR (x : H ⊗[R] H) : bmulR s ((1 ⊗ₜ 1) ⊗ₜ x) = x := by
  induction x with
  | add a b ha hb => rw [TensorProduct.tmul_add, map_add, ha, hb]
  | tmul a u => rw [bmulR_tmul, one_bmul, one_mul]

/-- The adjoint coaction is multiplicative for `bmulR`. -/
theorem ad_bmul_tmul (a b : H) : ad (R := R) (H := H) (bmul s (a ⊗ₜ b)) = bmulR s (ad (R := R) (H := H) a ⊗ₜ ad (R := R) (H := H) b) := by
  rw [ad_bmul]
  have : TensorProduct.map (bmul s) .id ∘ₗ ad₂ (R := R) (H := H) = bmulR s ∘ₗ TensorProduct.map (ad (R := R) (H := H)) (ad (R := R) (H := H)) := by
    rw [ad₂, bmulR, ← LinearMap.comp_assoc, ← TensorProduct.map_comp, LinearMap.comp_assoc]
    rfl
  exact LinearMap.congr_fun this (a ⊗ₜ b)

theorem ad_one : ad (R := R) (H := H) 1 = 1 ⊗ₜ 1 := by
  simp [ad, Algebra.TensorProduct.one_def, HopfAlgebra.antipode_one]

/-- `(S̲ ⊗ id) ad(C_ik)` is a left inverse of `ad(C_kj)`. -/
theorem bS_ad_inv (hC : Corep (R := R) C) (i j : ι) :
    ∑ k, bmulR s (TensorProduct.map (bS s) .id (ad (R := R) (H := H) (C i k)) ⊗ₜ ad (R := R) (H := H) (C k j)) =
      if i = j then 1 ⊗ₜ 1 else 0 := by
  calc _ = ∑ a, ∑ b, ∑ c, ∑ d, bmul s (bS s (C a b) ⊗ₜ C c d) ⊗ₜ[R]
        (S (C i a) * (∑ k, C b k * S (C k c)) * C d j) := by
        simp only [ad_corep hC, map_sum, TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.sum_tmul,
          TensorProduct.tmul_sum, bmulR_tmul, Finset.mul_sum, Finset.sum_mul, mul_assoc]
        exact sum_ord₁₁ _
    _ = ∑ a, ∑ d, (∑ b, bmul s (bS s (C a b) ⊗ₜ C b d)) ⊗ₜ[R] (S (C i a) * C d j) := by
        simp only [hC.mul_antipode, mul_ite, mul_one, mul_zero, ite_mul, zero_mul, TensorProduct.sum_tmul]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.sum_comm (s := Finset.univ (α := ι)) (t := Finset.univ (α := ι))
          (f := fun d b => bmul s (bS s (C a b) ⊗ₜ C b d) ⊗ₜ[R] (S (C i a) * C d j))]
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [Finset.sum_eq_single b (fun c _ hc => by simp [Ne.symm hc]) (by simp)]
        simp
    _ = _ := by
        simp only [bmul_antipode_left (s := s) hC]
        have : ∀ a d, (if a = d then (1 : H) else 0) ⊗ₜ[R] (S (C i a) * C d j) =
            if a = d then (1 : H) ⊗ₜ[R] (S (C i a) * C d j) else 0 := fun a d => by split_ifs <;> simp
        simp only [this, Finset.sum_ite_eq, Finset.mem_univ, ite_true, ← TensorProduct.tmul_sum, hC.antipode_mul]
        split_ifs <;> simp

/-- **The braided antipode is a map of comodules.** -/
theorem ad_bS (a : H) : ad (R := R) (H := H) (bS s a) = TensorProduct.map (bS s) .id (ad (R := R) (H := H) a) := by
  refine LinearMap.congr_fun (f := ad (R := R) (H := H) ∘ₗ bS s) (g := TensorProduct.map (bS s) .id ∘ₗ ad (R := R) (H := H))
    (ext_corep s.span fun n C hC i j => ?_) a
  have h2 : ∀ k j, ∑ l, bmulR s (ad (R := R) (H := H) (C k l) ⊗ₜ ad (R := R) (H := H) (bS s (C l j))) = if k = j then 1 ⊗ₜ 1 else 0 := fun k j => by
    simp only [← ad_bmul_tmul, ← map_sum, bmul_antipode_right (s := s) hC]
    split_ifs <;> simp [ad_one]
  symm
  calc TensorProduct.map (bS s) .id (ad (R := R) (H := H) (C i j))
      = ∑ k, bmulR s (TensorProduct.map (bS s) .id (ad (R := R) (H := H) (C i k)) ⊗ₜ
          ∑ l, bmulR s (ad (R := R) (H := H) (C k l) ⊗ₜ ad (R := R) (H := H) (bS s (C l j)))) := by
        simp only [h2]
        rw [Finset.sum_eq_single j (fun k _ hk => by simp [hk]) (by simp)]
        simp [bmulR_one]
    _ = ∑ l, bmulR s ((∑ k, bmulR s (TensorProduct.map (bS s) .id (ad (R := R) (H := H) (C i k)) ⊗ₜ ad (R := R) (H := H) (C k l))) ⊗ₜ
          ad (R := R) (H := H) (bS s (C l j))) := by
        simp only [TensorProduct.tmul_sum, TensorProduct.sum_tmul, map_sum, bmulR_assoc]
        exact Finset.sum_comm
    _ = _ := by
        simp only [bS_ad_inv (s := s) hC]
        rw [Finset.sum_eq_single i (fun k _ hk => by simp [Ne.symm hk]) (by simp)]
        simp [one_bmulR]

end HopfTransmutation
