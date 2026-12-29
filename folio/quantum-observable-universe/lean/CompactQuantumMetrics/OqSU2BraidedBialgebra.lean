import CompactQuantumMetrics.OqSU2Transmutation

/-!
# `O_q(SU(2))` as a bialgebra in its own category of comodules

The adjoint coaction is `ad(a) = a₂ ⊗ S(a₁) a₃`. With the braided product `a ·̲ b` of
`CompactQuantumMetrics.OqSU2Transmutation` and the ordinary comultiplication, `O_q(SU(2))` is a bialgebra in
the braided category of its comodules:

* `ad_bmul`: the braided product is a map of comodules;
* `counit_bmul`: the counit is multiplicative for it;
* `coprod_bmul`: the comultiplication is multiplicative, where the middle factors of
  `(a₁ ⊗ a₂) ⊗ (b₁ ⊗ b₂)` are exchanged by the braiding `β(a ⊗ b) = b₀ ⊗ a₀ r(a₁, b₁)` of the adjoint
  coactions (`adBraid`).

All statements hold over every commutative ring in which `s` is a unit.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9
[majid1995].
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

open TensorProduct

/-! ### Orders of summation -/

theorem sum_ord₁ {α β γ δ₁ ε ζ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ]
    (F : α → β → γ → δ₁ → ε → ζ → M) :
    ∑ p, ∑ m, ∑ a, ∑ b, ∑ c, ∑ d, F p m a b c d =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ p, ∑ m, F p m a b c d := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2, x.1, x.2.1),
    fun x => (x.2.2.2.2.1, x.2.2.2.2.2, x.1, x.2.1, x.2.2.1, x.2.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₂ {α β γ δ₁ ε ζ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ]
    (F : α → β → γ → δ₁ → ε → ζ → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ p, ∑ m, F a b c d p m =
      ∑ a, ∑ m, ∑ p, ∑ d, ∑ b, ∑ c, F a b c d p m := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.1, x.2.2.2.2.2, x.2.2.2.2.1, x.2.2.2.1, x.2.1, x.2.2.1),
    fun x => (x.1, x.2.2.2.2.1, x.2.2.2.2.2, x.2.2.2.1, x.2.2.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₃ {α β γ δ₁ ε ζ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ]
    (F : α → β → γ → δ₁ → ε → ζ → M) :
    ∑ a, ∑ m, ∑ p, ∑ d, ∑ x, ∑ y, F a m p d x y =
      ∑ x, ∑ y, ∑ p, ∑ d, ∑ a, ∑ m, F a m p d x y := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.2.1, x.2.2.2.2.2, x.2.2.1, x.2.2.2.1, x.1, x.2.1),
    fun x => (x.2.2.2.2.1, x.2.2.2.2.2, x.2.2.1, x.2.2.2.1, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₄ {α β γ δ₁ ε ζ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ]
    (F : α → β → γ → δ₁ → ε → ζ → M) :
    ∑ p, ∑ m, ∑ x, ∑ y, ∑ a, ∑ c, F p m x y a c =
      ∑ x, ∑ y, ∑ a, ∑ c, ∑ p, ∑ m, F p m x y a c := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2, x.1, x.2.1),
    fun x => (x.2.2.2.2.1, x.2.2.2.2.2, x.1, x.2.1, x.2.2.1, x.2.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₅ {α β γ δ₁ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁]
    (F : α → β → γ → δ₁ → M) :
    ∑ k, ∑ l, ∑ p, ∑ m, F k l p m =
      ∑ p, ∑ k, ∑ m, ∑ l, F k l p m := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.1, x.2.2.2, x.2.1),
    fun x => (x.2.1, x.2.2.2, x.1, x.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₆ {α β γ δ₁ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁]
    (F : α → β → γ → δ₁ → M) :
    ∑ k, ∑ l, ∑ p, ∑ m, F k l p m =
      ∑ p, ∑ l, ∑ m, ∑ k, F k l p m := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.1, x.2.2.2, x.1),
    fun x => (x.2.2.2, x.2.1, x.1, x.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₇ {α β γ δ₁ ε ζ η θ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ] [Fintype η] [Fintype θ]
    (F : α → β → γ → δ₁ → ε → ζ → η → θ → M) :
    ∑ p, ∑ m, ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ∑ f, F p m a b c d e f =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ∑ f, ∑ p, ∑ m, F p m a b c d e f := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2.1, x.2.2.2.2.2.2.1, x.2.2.2.2.2.2.2, x.1, x.2.1),
    fun x => (x.2.2.2.2.2.2.1, x.2.2.2.2.2.2.2, x.1, x.2.1, x.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_ord₈ {α β γ δ₁ ε ζ η θ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε] [Fintype ζ] [Fintype η] [Fintype θ]
    (F : α → β → γ → δ₁ → ε → ζ → η → θ → M) :
    ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e, ∑ w, ∑ x, F a f b c d e w x =
      ∑ x, ∑ e, ∑ w, ∑ b, ∑ c, ∑ f, ∑ a, ∑ d, F a f b c d e w x := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.2.2.2.2, x.2.2.2.2.2.1, x.2.2.2.2.2.2.1, x.2.2.1, x.2.2.2.1, x.2.1, x.1, x.2.2.2.2.1),
    fun x => (x.2.2.2.2.2.2.1, x.2.2.2.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2.2.2, x.2.1, x.2.2.1, x.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

variable {R : Type*} [CommRing R] (s : Rˣ)

local notation "A" => OqSU2 R (s ^ 2 : Rˣ)
local notation "r" => rForm s
local notation "S" => antipode (s ^ 2)
local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)

/-- The adjoint coaction `a ↦ a₂ ⊗ S(a₁) a₃`. -/
noncomputable def ad : A →ₗ[R] A ⊗[R] A :=
  TensorProduct.lift ((LinearMap.mk₂ R (fun (x : A) (t : A ⊗[R] A) =>
    TensorProduct.map .id (LinearMap.mulLeft R (S x)) t)
    (fun x y t => by
      beta_reduce; rw [map_add]
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp [add_mul, TensorProduct.tmul_add]
      | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]; abel)
    (fun c x t => by
      beta_reduce; rw [map_smul]
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp
      | add a b ha hb => rw [map_add, map_add, ha, hb, smul_add])
    (fun x t u => by beta_reduce; rw [map_add]) (fun c x t => by beta_reduce; rw [map_smul]))) ∘ₗ
    TensorProduct.map .id (coprod (s ^ 2)).toLinearMap ∘ₗ (coprod (s ^ 2)).toLinearMap

/-- The coaction on `A ⊗ A`: `a ⊗ b ↦ (a₀ ⊗ b₀) ⊗ a₁ b₁`, where `ad(a) = a₀ ⊗ a₁`. -/
noncomputable def ad₂ : A ⊗[R] A →ₗ[R] (A ⊗[R] A) ⊗[R] A :=
  TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R A A A A).toLinearMap ∘ₗ TensorProduct.map (ad s) (ad s)

/-- The braiding `a ⊗ b ↦ r(a₁, b₁) b₀ ⊗ a₀` of the adjoint coactions. -/
noncomputable def adBraid : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  (TensorProduct.comm R A A).toLinearMap ∘ₗ (TensorProduct.rid R (A ⊗[R] A)).toLinearMap ∘ₗ
    TensorProduct.map .id (TensorProduct.lift r) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R A A A A).toLinearMap ∘ₗ TensorProduct.map (ad s) (ad s)

/-- `(1 ⊗ β ⊗ 1)` on `(A ⊗ A) ⊗ (A ⊗ A)`, followed by the two braided products. -/
noncomputable def bmul₂ : (A ⊗[R] A) ⊗[R] (A ⊗[R] A) →ₗ[R] A ⊗[R] A :=
  TensorProduct.map (bmul s) (bmul s) ∘ₗ (TensorProduct.assoc R A A (A ⊗[R] A)).symm.toLinearMap ∘ₗ
    TensorProduct.map .id ((TensorProduct.assoc R A A A).toLinearMap ∘ₗ TensorProduct.map (adBraid s) .id ∘ₗ
      (TensorProduct.assoc R A A A).symm.toLinearMap) ∘ₗ (TensorProduct.assoc R A A (A ⊗[R] A)).toLinearMap

variable {s}
variable {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → OqSU2 R (s ^ 2)} {D : κ → κ → OqSU2 R (s ^ 2)}

/-- Two linear maps on `A ⊗ A` agree if they agree on the spanning elements. -/
theorem ext_pair {N : Type*} [AddCommMonoid N] [Module R N] {f g : A ⊗[R] A →ₗ[R] N}
    (h : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → OqSU2 R (s ^ 2)), Corep C →
      ∀ (n' : ℕ) (D : (Fin n' → Fin 2) → (Fin n' → Fin 2) → OqSU2 R (s ^ 2)), Corep D → ∀ i j k l,
      f (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)) =
        g (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l))) : f = g := by
  refine TensorProduct.ext' fun a b => ?_
  exact LinearMap.congr_fun (ext_corep (f := f ∘ₗ (TensorProduct.mk R A A).flip b)
    (g := g ∘ₗ (TensorProduct.mk R A A).flip b) fun n C hC i j =>
      ext_family (fun p => C i p) hC (fun n' D hD j k l => h n C hC n' D hD i j k l) j b) a

theorem r_antipode_left₁ (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (S (C i p)) (D k m) * r (C p j) (D m l) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (fun x => r x (D k l)) (hC.antipode_mul i j)
  simp only [map_sum, LinearMap.sum_apply, r_mul_left hD] at h
  rw [h]
  split_ifs with h1 h2 h2 <;> simp_all [rForm_one_left, hD.counit_eq]

theorem r_antipode_left₂ (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D k m) * r (S (C p j)) (D m l) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (fun x => r x (D k l)) (hC.mul_antipode i j)
  simp only [map_sum, LinearMap.sum_apply, r_mul_left hD] at h
  rw [h]
  split_ifs with h1 h2 h2 <;> simp_all [rForm_one_left, hD.counit_eq]

/-- `r(S a, y z) = r(S a₂, z) r(S a₁, y)`, with the order of the legs reversed by `S`. -/
theorem r_antipode_mul_right (hC : Corep C) (i j : ι) (y z : A) :
    r (S (C i j)) (y * z) = ∑ p, r (S (C p j)) z * r (S (C i p)) y := by
  rw [rForm_mul_right, hC.coprod_antipode]; simp

theorem counit_antipode (hC : Corep C) (i j : ι) : counit (s ^ 2) (S (C i j)) = if i = j then 1 else 0 := by
  have h := congrArg (counit (s ^ 2)) (hC.antipode_mul i j)
  simp only [map_sum, map_mul, hC.counit_eq, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, if_true] at h
  rw [h]; split_ifs <;> simp

/-- `r(S a, S b) = r(a, b)`. -/
theorem r_antipode_antipode (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    r (S (C i j)) (S (D k l)) = r (C i j) (D k l) := by
  have h : ∀ i j k l, ∑ p, ∑ m, r (S (C i p)) (D k m) * r (S (C p j)) (S (D m l)) =
      if i = j ∧ k = l then 1 else 0 := fun i j k l => by
    have h := congrArg (r (S (C i j))) (hD.mul_antipode k l)
    simp only [map_sum, r_antipode_mul_right hC] at h
    rw [Finset.sum_comm]
    simp only [mul_comm (r (S (C i _)) _)]
    rw [h]
    split_ifs with h1 h2 h2 <;> simp_all [rForm_one_right, counit_antipode hC]
  calc r (S (C i j)) (S (D k l)) =
      ∑ p, ∑ m, (if p = i ∧ m = k then r (S (C p j)) (S (D m l)) else 0) :=
        (sum_ite_and (fun p m => r (S (C p j)) (S (D m l))) i k).symm
    _ = ∑ p, ∑ m, ∑ a, ∑ b, (r (C i a) (D k b) * r (S (C a p)) (D b m)) * r (S (C p j)) (S (D m l)) := by
        refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
        simp only [← Finset.sum_mul]
        rw [r_antipode_left₂ hC hD]
        simp only [eq_comm (a := p), eq_comm (a := m), ite_mul, one_mul, zero_mul]
    _ = ∑ a, ∑ b, r (C i a) (D k b) * ∑ p, ∑ m, r (S (C a p)) (D b m) * r (S (C p j)) (S (D m l)) := by
        rw [sum_swap₂₂]; simp only [Finset.mul_sum, mul_assoc]
    _ = _ := by
        simp only [h, mul_ite, mul_one, mul_zero]
        exact sum_ite_and (fun a b => r (C i a) (D k b)) j l

theorem ad_corep (hC : Corep C) (i j : ι) :
    ad s (C i j) = ∑ a, ∑ b, C a b ⊗ₜ[R] (S (C i a) * C b j) := by
  simp [ad, hC.coprod_eq, TensorProduct.tmul_sum]

theorem counit_bmul (t : A ⊗[R] A) :
    counit (s ^ 2) (bmul s t) = TensorProduct.lift ((LinearMap.mul R R).compl₁₂ (counit (s ^ 2)).toLinearMap
      (counit (s ^ 2)).toLinearMap) t := by
  refine LinearMap.congr_fun (f := (counit (s ^ 2)).toLinearMap ∘ₗ bmul s) (ext_pair ?_) t
  intro n C hC n' D hD i j k l
  rw [LinearMap.comp_apply]
  simp only [map_sum, map_smul, bmul_corep hC hD]
  simp [hC.counit_eq, hD.counit_eq]

theorem bmul_corep' (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    bmul s (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)) = tw C D i j k l := by
  rw [tw, ← bmul_corep hC hD]; simp only [map_sum, map_smul]

/-- Moving a coefficient of `C` past the antipode of a coefficient of `D`. -/
theorem exchange_antipode (hC : Corep C) (hD : Corep D) (b j : ι) (k c : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : A) =
      ∑ p, ∑ m, r (C b p) (D m c) • (S (D k m) * C p j : A) := by
  have h := fun k' l => r_comm hC hD b j k' l
  have h1 : ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C b p) (D k' m) • (C p j * D m l : A)) * S (D l c) =
      ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C p j) (D m l) • (D k' m * C b p : A)) * S (D l c) := by
    simp only [h]
  have hL : ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C b p) (D k' m) • (C p j * D m l : A)) * S (D l c) =
      ∑ p, ∑ m, r (C b p) (D m c) • (S (D k m) * C p j : A) := by
    calc _ = ∑ p, ∑ k', ∑ m, r (C b p) (D k' m) • (S (D k k') * C p j * ∑ l, D m l * S (D l c) : A) := by
          simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, smul_mul_assoc, ← mul_assoc]
          rw [sum_ord₅]
      _ = _ := by
          simp only [hD.mul_antipode, mul_ite, mul_one, mul_zero, smul_ite, smul_zero, Finset.sum_ite_eq',
            Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have hR : ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C p j) (D m l) • (D k' m * C b p : A)) * S (D l c) =
      ∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : A) := by
    calc _ = ∑ p, ∑ l, ∑ m, r (C p j) (D m l) • ((∑ k', S (D k k') * D k' m) * (C b p * S (D l c)) : A) := by
          simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, smul_mul_assoc, ← mul_assoc]
          rw [sum_ord₆]
      _ = _ := by
          simp only [hD.antipode_mul, ite_mul, one_mul, zero_mul, smul_ite, smul_zero, Finset.sum_ite_eq',
            Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [← hL, ← hR, h1]

theorem ad₂_corep (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ad₂ s (C i j ⊗ₜ D k l) = ∑ a, ∑ b, ∑ c, ∑ d,
      (C a b ⊗ₜ[R] D c d) ⊗ₜ[R] (S (C i a) * C b j * (S (D k c) * D d l)) := by
  simp only [ad₂, LinearMap.comp_apply, TensorProduct.map_tmul, ad_corep hC, ad_corep hD, TensorProduct.sum_tmul,
    TensorProduct.tmul_sum, map_sum, LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul,
    LinearMap.id_apply, LinearMap.mul'_apply]
  exact sum_swap₂₂ _

theorem bmul_corep_tw (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • bmul s (C i p ⊗ₜ D m l) = tw C D i j k l := bmul_corep hC hD i j k l

/-- **The braided product is a map of comodules** for the adjoint coaction. -/
theorem ad_bmul (t : A ⊗[R] A) : ad s (bmul s t) = TensorProduct.map (bmul s) .id (ad₂ s t) := by
  suffices H : ad s ∘ₗ bmul s = TensorProduct.map (bmul s) .id ∘ₗ ad₂ s from LinearMap.congr_fun H t
  apply ext_pair
  intro n C hC n' D hD i j k l
  rw [LinearMap.comp_apply, LinearMap.comp_apply, bmul_corep' hC hD]
  have hF := isCorep_mul hC hD
  have hadF : ∀ p m, ad s (C p j * D m l) = ∑ x, ∑ y, ∑ p', ∑ d,
      (C x p' * D y d) ⊗ₜ[R] (S (C p x * D m y) * (C p' j * D d l)) := fun p m => by
    have := ad_corep hF (p, m) (j, l)
    simpa only [Fintype.sum_prod_type] using this
  symm
  calc TensorProduct.map (bmul s) .id (ad₂ s (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)))
      = ∑ p, ∑ m, ∑ a, ∑ b, ∑ c, ∑ d, r (C p j) (D k m) •
          (bmul s (C a b ⊗ₜ[R] D c d) ⊗ₜ[R] (S (C i a) * (C b p * S (D m c)) * D d l) : A ⊗[R] A) := by
        simp only [map_sum, map_smul, ad₂_corep hC hD, TensorProduct.map_tmul, LinearMap.id_apply,
          Finset.smul_sum, mul_assoc]
    _ = ∑ a, ∑ b, ∑ c, ∑ d, bmul s (C a b ⊗ₜ[R] D c d) ⊗ₜ[R]
          (S (C i a) * (∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : A)) * D d l) := by
        rw [sum_ord₁]
        simp only [Finset.mul_sum, Finset.sum_mul, TensorProduct.tmul_sum, mul_smul_comm, smul_mul_assoc,
          TensorProduct.tmul_smul]
    _ = ∑ a, ∑ b, ∑ c, ∑ d, ∑ p, ∑ m, r (C b p) (D m c) • (bmul s (C a b ⊗ₜ[R] D c d) ⊗ₜ[R]
          (S (C i a) * (S (D k m) * C p j) * D d l) : A ⊗[R] A) := by
        simp only [exchange_antipode hC hD, Finset.mul_sum, Finset.sum_mul, TensorProduct.tmul_sum,
          mul_smul_comm, smul_mul_assoc, TensorProduct.tmul_smul]
    _ = ∑ a, ∑ m, ∑ p, ∑ d, (∑ b, ∑ c, r (C b p) (D m c) • bmul s (C a b ⊗ₜ[R] D c d)) ⊗ₜ[R]
          (S (C i a) * (S (D k m) * C p j) * D d l) := by
        rw [sum_ord₂]
        simp only [TensorProduct.sum_tmul, TensorProduct.smul_tmul']
    _ = ∑ a, ∑ m, ∑ p, ∑ d, ∑ x, ∑ y, r (C a x) (D m y) • ((C x p * D y d) ⊗ₜ[R]
          (S (D k m * C i a) * (C p j * D d l)) : A ⊗[R] A) := by
        simp only [bmul_corep hC hD, TensorProduct.sum_tmul, TensorProduct.smul_tmul', antipode_mul, mul_assoc]
    _ = ∑ x, ∑ y, ∑ p, ∑ d, (C x p * D y d) ⊗ₜ[R]
          (S (∑ a, ∑ m, r (C a x) (D m y) • (D k m * C i a : A)) * (C p j * D d l)) := by
        rw [sum_ord₃]
        simp only [map_sum, map_smul, Finset.sum_mul, smul_mul_assoc, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
    _ = ∑ x, ∑ y, ∑ p, ∑ d, ∑ a, ∑ m, r (C i a) (D k m) • ((C x p * D y d) ⊗ₜ[R]
          (S (C a x * D m y) * (C p j * D d l)) : A ⊗[R] A) := by
        simp only [← r_comm hC hD, map_sum, map_smul, Finset.sum_mul, smul_mul_assoc, TensorProduct.tmul_sum,
          TensorProduct.tmul_smul]
    _ = ad s (tw C D i j k l) := by
        rw [← sum_ord₁]
        simp only [tw, map_sum, map_smul, hadF, Finset.smul_sum]

/-- `r(x y, S(b₁) b₃ ⊗ b₂)`, on the matrix coefficients `S(D_mc) D_dl`. -/
theorem r_mul_left_ad (hD : Corep D) (x y : A) (m c d l : κ) :
    r (x * y) (S (D m c) * D d l) = ∑ z, ∑ w, r x (S (D z c) * D d w) * r y (S (D m z) * D w l) := by
  rw [rForm_mul_left, map_mul, hD.coprod_eq, hD.coprod_antipode, Finset.sum_mul_sum]
  simp

theorem adBraid_corep (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    adBraid s (C i j ⊗ₜ D k l) = ∑ a, ∑ b, ∑ c, ∑ d,
      r (S (C i a) * C b j) (S (D k c) * D d l) • (D c d ⊗ₜ[R] C a b) := by
  simp only [adBraid, LinearMap.comp_apply, TensorProduct.map_tmul, ad_corep hC, ad_corep hD, TensorProduct.sum_tmul,
    TensorProduct.tmul_sum, map_sum, LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul,
    LinearMap.id_apply, TensorProduct.lift.tmul, TensorProduct.rid_tmul, map_smul, TensorProduct.comm_tmul]
  exact sum_swap₂₂ _

/-- The scalar that remains when the braiding acts on a spanning element. -/
theorem braid_scalar (hC : Corep C) (hD : Corep D) (a b c j : ι) (k d e f : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) * r (S (C a b) * C c p) (S (D m d) * D e f) =
      ∑ w, ∑ x, r (S (C x b)) (D e w) * r (C a x) (D k d) * r (C c j) (D w f) := by
  have h1 : ∀ z w : κ, ∑ p, ∑ m, r (C p j) (D k m) * r (C c p) (S (D m z) * D w f) =
      if k = z then r (C c j) (D w f) else 0 := fun z w => by
    calc _ = ∑ q, r (C c q) (D w f) * ∑ p, ∑ m, r (C q p) (S (D m z)) * r (C p j) (D k m) := by
          simp only [r_mul_right hC, Finset.mul_sum]
          rw [sum_rot₃]
          exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
            fun _ _ => by ring
      _ = _ := by simp only [r_inv₁ hC hD]; by_cases h : k = z <;> simp [h]
  calc _ = ∑ z, ∑ w, r (S (C a b)) (S (D z d) * D e w) *
        ∑ p, ∑ m, r (C p j) (D k m) * r (C c p) (S (D m z) * D w f) := by
        simp only [r_mul_left_ad hD, Finset.mul_sum]
        rw [sum_swap₂₂]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
          fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ w, r (S (C a b)) (S (D k d) * D e w) * r (C c j) (D w f) := by
        simp only [h1]; simp
    _ = _ := by
        simp only [r_antipode_mul_right hC, r_antipode_antipode hC hD, Finset.sum_mul]

theorem bmul₂_tmul (a b c d : A) : bmul₂ s ((a ⊗ₜ b) ⊗ₜ (c ⊗ₜ d)) =
    TensorProduct.map (bmul s ∘ₗ TensorProduct.mk R A A a) (bmul s ∘ₗ (TensorProduct.mk R A A).flip d)
      (adBraid s (b ⊗ₜ c)) := by
  simp only [bmul₂, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul, TensorProduct.map_tmul,
    TensorProduct.assoc_symm_tmul, LinearMap.id_apply]
  generalize adBraid s (b ⊗ₜ c) = t
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp
  | add x y hx hy => simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, hx, hy]

/-- **The comultiplication is multiplicative** for the braided product of `A ⊗ A`. -/
theorem coprod_bmul (t : A ⊗[R] A) : coprod (s ^ 2) (bmul s t) =
    bmul₂ s (TensorProduct.map (coprod (s ^ 2)).toLinearMap (coprod (s ^ 2)).toLinearMap t) := by
  suffices H : (coprod (s ^ 2)).toLinearMap ∘ₗ bmul s = bmul₂ s ∘ₗ
    TensorProduct.map (coprod (s ^ 2)).toLinearMap (coprod (s ^ 2)).toLinearMap from LinearMap.congr_fun H t
  apply ext_pair
  intro n C hC n' D hD i j k l
  rw [LinearMap.comp_apply, LinearMap.comp_apply, bmul_corep' hC hD]
  symm
  have h2 : ∀ x e, ∑ w, ∑ b, r (S (C x b)) (D e w) • tw C D b j w l = C x j * D e l := fun x e => by
    calc _ = ∑ p, ∑ m, (∑ b, ∑ w, r (S (C x b)) (D e w) * r (C b p) (D w m)) • (C p j * D m l : A) := by
          rw [Finset.sum_comm]
          simp only [tw, Finset.smul_sum, Finset.sum_smul, smul_smul]
          exact sum_swap₂₂ _
      _ = _ := by
          simp only [r_antipode_left₁ hC hD, ite_smul, one_smul, zero_smul, eq_comm (a := x), eq_comm (a := e)]
          exact sum_ite_and (fun p m => (C p j * D m l : A)) x e
  calc bmul₂ s (TensorProduct.map (coprod (s ^ 2)).toLinearMap (coprod (s ^ 2)).toLinearMap
        (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)))
      = ∑ p, ∑ m, ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e,
          (r (C p j) (D k m) * r (S (C a b) * C c p) (S (D m d) * D e f)) •
            (bmul s (C i a ⊗ₜ[R] D d e) ⊗ₜ[R] bmul s (C b c ⊗ₜ[R] D f l)) := by
        simp only [map_sum, map_smul, TensorProduct.map_tmul, AlgHom.toLinearMap_apply, hC.coprod_eq,
          hD.coprod_eq, TensorProduct.sum_tmul, TensorProduct.tmul_sum, bmul₂_tmul, adBraid_corep hC hD,
          LinearMap.comp_apply, TensorProduct.mk_apply, LinearMap.flip_apply, Finset.smul_sum, smul_smul]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e, (∑ p, ∑ m, r (C p j) (D k m) * r (S (C a b) * C c p) (S (D m d) * D e f)) •
            (bmul s (C i a ⊗ₜ[R] D d e) ⊗ₜ[R] bmul s (C b c ⊗ₜ[R] D f l)) := by
        rw [sum_ord₇]; simp only [Finset.sum_smul]
    _ = ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e, ∑ w, ∑ x,
          (r (S (C x b)) (D e w) * r (C a x) (D k d) * r (C c j) (D w f)) •
            (bmul s (C i a ⊗ₜ[R] D d e) ⊗ₜ[R] bmul s (C b c ⊗ₜ[R] D f l)) := by
        simp only [braid_scalar hC hD, Finset.sum_smul]
    _ = ∑ x, ∑ e, ∑ w, ∑ b, r (S (C x b)) (D e w) •
          ((∑ a, ∑ d, r (C a x) (D k d) • bmul s (C i a ⊗ₜ[R] D d e)) ⊗ₜ[R]
            (∑ c, ∑ f, r (C c j) (D w f) • bmul s (C b c ⊗ₜ[R] D f l))) := by
        simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
          Finset.smul_sum, smul_smul]
        rw [sum_ord₈]
        refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
        congr 1; ring
    _ = ∑ x, ∑ e, tw C D i x k e ⊗ₜ[R] (∑ w, ∑ b, r (S (C x b)) (D e w) • tw C D b j w l) := by
        simp only [bmul_corep_tw hC hD, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
    _ = coprod (s ^ 2) (tw C D i j k l) := by
        simp only [h2]
        simp only [tw, map_sum, map_smul, map_mul, hC.coprod_eq, hD.coprod_eq, Finset.sum_mul_sum,
          Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.sum_tmul, Finset.smul_sum, TensorProduct.smul_tmul']
        exact sum_swap₂₂ _

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
