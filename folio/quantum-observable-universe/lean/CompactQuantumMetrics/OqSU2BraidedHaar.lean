import CompactQuantumMetrics.OqSU2BraidedAntipode

/-!
# The braided antipode is a map of comodules, and the Haar functional

* `ad_bS`: the braided antipode commutes with the adjoint coaction. The coaction is multiplicative from
  the braided product to `(a ⊗ u)(b ⊗ v) = a ·̲ b ⊗ u v` (`ad_bmul`), and both `ad ∘ S̲` and
  `(S̲ ⊗ id) ∘ ad` invert it there.
* `haar_ad`: a bi-invariant functional is invariant for the adjoint coaction.
* `haar_antipode`, `haar_bS`: a normalised bi-invariant functional satisfies `h ∘ S = h` and `h ∘ S̲ = h`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

open TensorProduct

theorem sum_ord₁₁ {α β γ δ₁ ε M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε]
    (F : α → β → γ → δ₁ → ε → M) :
    ∑ k, ∑ c, ∑ d, ∑ a, ∑ b, F k c d a b =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ k, F k c d a b := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.1, x.2.2.2.2, x.2.1, x.2.2.1, x.1),
    fun x => (x.2.2.2.2, x.2.2.1, x.2.2.2.1, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

variable {R : Type*} [CommRing R] (s : Rˣ)

local notation "A" => OqSU2 R (s ^ 2 : Rˣ)
local notation "r" => rForm s
local notation "S" => antipode (s ^ 2)
local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)

/-- The product `(a ⊗ u)(b ⊗ v) = a ·̲ b ⊗ u v` on `A ⊗ A`. -/
noncomputable def bmulR : (A ⊗[R] A) ⊗[R] (A ⊗[R] A) →ₗ[R] A ⊗[R] A :=
  TensorProduct.map (bmul s) (LinearMap.mul' R A) ∘ₗ (TensorProduct.tensorTensorTensorComm R A A A A).toLinearMap

variable {s}

theorem bmulR_tmul (a b u v : A) : bmulR s ((a ⊗ₜ u) ⊗ₜ (b ⊗ₜ v)) = bmul s (a ⊗ₜ b) ⊗ₜ (u * v) := rfl

theorem bmulR_assoc (x y z : A ⊗[R] A) :
    bmulR s (bmulR s (x ⊗ₜ y) ⊗ₜ z) = bmulR s (x ⊗ₜ bmulR s (y ⊗ₜ z)) := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb]
  | tmul a u =>
    induction y using TensorProduct.induction_on with
    | zero => simp
    | add a b ha hb => simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, ha, hb]
    | tmul b v =>
      induction z using TensorProduct.induction_on with
      | zero => simp
      | add a b ha hb => simp only [TensorProduct.tmul_add, map_add, ha, hb]
      | tmul c w => simp only [bmulR_tmul, bmul_assoc, mul_assoc]

theorem bmulR_one (x : A ⊗[R] A) : bmulR s (x ⊗ₜ (1 ⊗ₜ 1)) = x := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => rw [TensorProduct.add_tmul, map_add, ha, hb]
  | tmul a u => rw [bmulR_tmul, bmul_one, mul_one]

theorem one_bmulR (x : A ⊗[R] A) : bmulR s ((1 ⊗ₜ 1) ⊗ₜ x) = x := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => rw [TensorProduct.tmul_add, map_add, ha, hb]
  | tmul a u => rw [bmulR_tmul, one_bmul, one_mul]

/-- The adjoint coaction is multiplicative for `bmulR`. -/
theorem ad_bmul_tmul (a b : A) : ad s (bmul s (a ⊗ₜ b)) = bmulR s (ad s a ⊗ₜ ad s b) := by
  rw [ad_bmul]
  have : TensorProduct.map (bmul s) .id ∘ₗ ad₂ s = bmulR s ∘ₗ TensorProduct.map (ad s) (ad s) := by
    rw [ad₂, bmulR, ← LinearMap.comp_assoc, ← TensorProduct.map_comp, LinearMap.comp_assoc]
    rfl
  exact LinearMap.congr_fun this (a ⊗ₜ b)

theorem ad_one : ad s 1 = 1 ⊗ₜ 1 := by
  simp [ad, Algebra.TensorProduct.one_def, antipode_one]

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → OqSU2 R (s ^ 2)}

/-- `(S̲ ⊗ id) ad(C_ik)` is a left inverse of `ad(C_kj)`. -/
theorem bS_ad_inv (hC : Corep C) (i j : ι) :
    ∑ k, bmulR s (TensorProduct.map (bS s) .id (ad s (C i k)) ⊗ₜ ad s (C k j)) =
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
        simp only [bmul_antipode_left hC]
        have : ∀ a d, (if a = d then (1 : A) else 0) ⊗ₜ[R] (S (C i a) * C d j) =
            if a = d then (1 : A) ⊗ₜ[R] (S (C i a) * C d j) else 0 := fun a d => by split_ifs <;> simp
        simp only [this, Finset.sum_ite_eq, Finset.mem_univ, if_true, ← TensorProduct.tmul_sum, hC.antipode_mul]
        split_ifs <;> simp

/-- **The braided antipode is a map of comodules.** -/
theorem ad_bS (a : A) : ad s (bS s a) = TensorProduct.map (bS s) .id (ad s a) := by
  refine LinearMap.congr_fun (f := ad s ∘ₗ bS s) (g := TensorProduct.map (bS s) .id ∘ₗ ad s)
    (ext_corep fun n C hC i j => ?_) a
  have h2 : ∀ k j, ∑ l, bmulR s (ad s (C k l) ⊗ₜ ad s (bS s (C l j))) = if k = j then 1 ⊗ₜ 1 else 0 := fun k j => by
    simp only [← ad_bmul_tmul, ← map_sum, bmul_antipode_right hC]
    split_ifs <;> simp [ad_one]
  symm
  calc TensorProduct.map (bS s) .id (ad s (C i j))
      = ∑ k, bmulR s (TensorProduct.map (bS s) .id (ad s (C i k)) ⊗ₜ
          ∑ l, bmulR s (ad s (C k l) ⊗ₜ ad s (bS s (C l j)))) := by
        simp only [h2]
        rw [Finset.sum_eq_single j (fun k _ hk => by simp [hk]) (by simp)]
        simp [bmulR_one]
    _ = ∑ l, bmulR s ((∑ k, bmulR s (TensorProduct.map (bS s) .id (ad s (C i k)) ⊗ₜ ad s (C k l))) ⊗ₜ
          ad s (bS s (C l j))) := by
        simp only [TensorProduct.tmul_sum, TensorProduct.sum_tmul, map_sum, bmulR_assoc]
        exact Finset.sum_comm
    _ = _ := by
        simp only [bS_ad_inv hC]
        rw [Finset.sum_eq_single i (fun k _ hk => by simp [Ne.symm hk]) (by simp)]
        simp [one_bmulR]

/-! ### Invariant functionals -/

variable (s) in
/-- A normalised bi-invariant functional, on matrix coefficients. -/
structure IsHaar (h : A →ₗ[R] R) : Prop where
  one : h 1 = 1
  left : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → OqSU2 R (s ^ 2)), Corep C → ∀ i j,
    ∑ k, h (C k j) • C i k = h (C i j) • (1 : A)
  right : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → OqSU2 R (s ^ 2)), Corep C → ∀ i j,
    ∑ k, h (C i k) • C k j = h (C i j) • (1 : A)

/-- The Haar functional for generic `q`. -/
theorem isHaar_haarState (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) :
    IsHaar s (haarState (s ^ 2)) where
  one := haarState_one _
  left n C hC i j := by
    rw [← (haarState_biinvariant hq).2.1]; simp [leftInvOp, hC.coprod_eq]
  right n C hC i j := by
    rw [← (haarState_biinvariant hq).2.2]; simp [leftConv, hC.coprod_eq]

variable {h : OqSU2 R (s ^ 2) →ₗ[R] R} {n : ℕ} {G : (Fin n → Fin 2) → (Fin n → Fin 2) → OqSU2 R (s ^ 2)}

/-- An invariant functional is a map of comodules. -/
theorem haar_ad (hh : IsHaar s h) (a : A) : TensorProduct.lid R A (TensorProduct.map h .id (ad s a)) = h a • 1 := by
  refine LinearMap.congr_fun (f := (TensorProduct.lid R A).toLinearMap ∘ₗ TensorProduct.map h .id ∘ₗ ad s)
    (g := LinearMap.toSpanSingleton R A 1 ∘ₗ h) (ext_corep fun n C hC i j => ?_) a
  have h1 := congrArg S (hh.left n C hC i j)
  simp only [map_sum, map_smul, antipode_one] at h1
  simp only [LinearMap.comp_apply, ad_corep hC, map_sum, TensorProduct.map_tmul, LinearMap.id_apply,
    LinearEquiv.coe_coe, TensorProduct.lid_tmul, LinearMap.toSpanSingleton_apply, ← mul_smul_comm, ← Finset.mul_sum,
    hh.right n C hC, h1]
  simpa using h1

theorem haar_antipode (hh : IsHaar s h) (hG : Corep G) (i j) : h (S (G i j)) = h (G i j) := by
  have h1 : ∑ k, h (S (G i k)) • G k j = h (S (G i j)) • (1 : A) := by
    have h2 := fun l => hh.left n _ (isCorep_antipode hG) l i
    calc _ = ∑ k, (∑ l, h (S (G i l)) • S (G l k)) * G k j := by
          simp only [h2, smul_mul_assoc, one_mul]
      _ = ∑ l, h (S (G i l)) • (∑ k, S (G l k) * G k j : A) := by
          simp only [Finset.sum_mul, Finset.smul_sum, smul_mul_assoc]
          exact Finset.sum_comm
      _ = _ := by simp [hG.antipode_mul]
  have h3 := congrArg h h1
  have h4 := congrArg (h ∘ₗ S) (hh.left n G hG i j)
  simp only [map_sum, map_smul, LinearMap.comp_apply, antipode_one, hh.one, smul_eq_mul, mul_one] at h3 h4
  rw [← h3, ← h4]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- **The Haar functional is invariant under the braided antipode.** -/
theorem haar_bS (hh : IsHaar s h) (a : A) : h (bS s a) = h a := by
  refine LinearMap.congr_fun (f := h ∘ₗ bS s) (ext_corep fun n C hC i j => ?_) a
  have hr : ∀ x z, ∑ y, h (C x y) • S (S (C y z)) = h (C x z) • (1 : A) := fun x z => by
    simpa only [map_sum, map_smul, antipode_one] using congrArg (fun t => S (S t)) (hh.right n C hC x z)
  have hl : ∀ z, ∑ x, h (C x z) • S (C i x) = h (C i z) • (1 : A) := fun z => by
    simpa only [map_sum, map_smul, antipode_one] using congrArg S (hh.left n C hC i z)
  calc h (bS s (C i j)) = ∑ x, ∑ z, r ((∑ y, h (C x y) • S (S (C y z))) * S (C i x)) (C z j) := by
        simp only [bS_corep hC, map_sum, map_smul, haar_antipode hh hC, Finset.sum_mul, smul_mul_assoc,
          LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
        refine Finset.sum_congr rfl fun _ _ => ?_
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _
    _ = ∑ z, r (∑ x, h (C x z) • S (C i x)) (C z j) := by
        simp only [hr, smul_mul_assoc, one_mul, map_sum, LinearMap.sum_apply]
        exact Finset.sum_comm
    _ = h (C i j) := by
        simp [hl, rForm_one_left, hC.counit_eq]

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
