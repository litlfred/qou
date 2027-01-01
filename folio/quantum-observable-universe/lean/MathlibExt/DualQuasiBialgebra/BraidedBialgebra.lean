import MathlibExt.DualQuasiBialgebra.Transmutation

/-!
# The braided bialgebra of a Hopf algebra with a crossing

The adjoint coaction is `ad(a) = a₂ ⊗ S(a₁) a₃`. With the braided product and the ordinary comultiplication `H` is a
bialgebra in the braided category of its comodules:

* `ad_bmul`: the braided product is a map of comodules;
* `counit_bmul`: the counit is multiplicative for it;
* `coprod_bmul`: the comultiplication is multiplicative, where the middle factors are exchanged by the braiding of the
  adjoint coactions (`adBraid`).

The proofs are those of `CompactQuantumMetrics.OqSU2BraidedBialgebra` for degree two.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9 [majid1995].
-/

set_option autoImplicit false

namespace HopfTransmutation

open TensorProduct DualQuasiBialgebra.CharacterBalancing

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

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] (s : Crossing R H)

local notation "r" => Crossing.r s
local notation "S" => HopfAlgebra.antipode R (A := H)

/-- The adjoint coaction `a ↦ a₂ ⊗ S(a₁) a₃`. -/
noncomputable def ad : H →ₗ[R] H ⊗[R] H :=
  TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ (TensorProduct.leftComm R H H H).toLinearMap ∘ₗ
    TensorProduct.map S Coalgebra.comul ∘ₗ Coalgebra.comul

/-- The coaction on `H ⊗ H`: `a ⊗ b ↦ (a₀ ⊗ b₀) ⊗ a₁ b₁`, where `ad(a) = a₀ ⊗ a₁`. -/
noncomputable def ad₂ : H ⊗[R] H →ₗ[R] (H ⊗[R] H) ⊗[R] H :=
  TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ TensorProduct.map (ad (R := R) (H := H)) (ad (R := R) (H := H))

/-- The braiding `a ⊗ b ↦ r(a₁, b₁) b₀ ⊗ a₀` of the adjoint coactions. -/
noncomputable def adBraid : H ⊗[R] H →ₗ[R] H ⊗[R] H :=
  (TensorProduct.comm R H H).toLinearMap ∘ₗ (TensorProduct.rid R (H ⊗[R] H)).toLinearMap ∘ₗ
    TensorProduct.map .id s.u.1.lin ∘ₗ
    (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ TensorProduct.map (ad (R := R) (H := H)) (ad (R := R) (H := H))

/-- `(1 ⊗ β ⊗ 1)` on `(H ⊗ H) ⊗ (H ⊗ H)`, followed by the two braided products. -/
noncomputable def bmul₂ : (H ⊗[R] H) ⊗[R] (H ⊗[R] H) →ₗ[R] H ⊗[R] H :=
  TensorProduct.map (bmul s) (bmul s) ∘ₗ (TensorProduct.assoc R H H (H ⊗[R] H)).symm.toLinearMap ∘ₗ
    TensorProduct.map .id ((TensorProduct.assoc R H H H).toLinearMap ∘ₗ TensorProduct.map (adBraid s) .id ∘ₗ
      (TensorProduct.assoc R H H H).symm.toLinearMap) ∘ₗ (TensorProduct.assoc R H H (H ⊗[R] H)).toLinearMap

variable {s}
variable {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → H} {D : κ → κ → H}

/-- Two linear maps on `H ⊗ H` agree if they agree on the spanning elements. -/
theorem ext_pair {N : Type*} [AddCommMonoid N] [Module R N] {f g : H ⊗[R] H →ₗ[R] N}
    (h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C →
      ∀ (n' : ℕ) (D : Fin n' → Fin n' → H), Corep (R := R) D → ∀ i j k l,
      f (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)) =
        g (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l))) : f = g := by
  refine TensorProduct.ext' fun a b => ?_
  exact LinearMap.congr_fun (ext_corep s.span (f := f ∘ₗ (TensorProduct.mk R H H).flip b)
    (g := g ∘ₗ (TensorProduct.mk R H H).flip b) fun n C hC i j =>
      ext_family (fun p => C i p) hC (fun n' D hD j k l => h n C hC n' D hD i j k l) j b) a

theorem ad_corep (hC : Corep (R := R) C) (i j : ι) :
    ad (R := R) (H := H) (C i j) = ∑ a, ∑ b, C a b ⊗ₜ[R] (S (C i a) * C b j) := by
  simp only [ad, LinearMap.comp_apply, hC.coprod_eq, map_sum, TensorProduct.map_tmul, TensorProduct.tmul_sum,
    LinearEquiv.coe_coe, TensorProduct.leftComm_tmul, LinearMap.id_apply, LinearMap.mul'_apply]

theorem counit_bmul (t : H ⊗[R] H) :
    (Coalgebra.counit : H →ₗ[R] R) (bmul s t) = TensorProduct.lift ((LinearMap.mul R R).compl₁₂ (Coalgebra.counit : H →ₗ[R] R)
      (Coalgebra.counit : H →ₗ[R] R)) t := by
  refine LinearMap.congr_fun (f := (Coalgebra.counit : H →ₗ[R] R) ∘ₗ bmul s) (ext_pair (s := s) ?_) t
  intro n C hC n' D hD i j k l
  rw [LinearMap.comp_apply]
  simp only [map_sum, map_smul, bmul_corep (s := s) hC hD]
  simp [hC.counit_eq, hD.counit_eq]

theorem bmul_corep' (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    bmul s (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)) = tw s C D i j k l := by
  rw [tw, ← bmul_corep (s := s) hC hD]; simp only [map_sum, map_smul]

theorem ad₂_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ad₂ (R := R) (H := H) (C i j ⊗ₜ D k l) = ∑ a, ∑ b, ∑ c, ∑ d,
      (C a b ⊗ₜ[R] D c d) ⊗ₜ[R] (S (C i a) * C b j * (S (D k c) * D d l)) := by
  simp only [ad₂, LinearMap.comp_apply, TensorProduct.map_tmul, ad_corep hC, ad_corep hD, TensorProduct.sum_tmul,
    TensorProduct.tmul_sum, map_sum, LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul,
    LinearMap.id_apply, LinearMap.mul'_apply]
  exact sum_swap₂₂ _

theorem bmul_corep_tw (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • bmul s (C i p ⊗ₜ D m l) = tw s C D i j k l := bmul_corep (s := s) hC hD i j k l

/-- **The braided product is a map of comodules** for the adjoint coaction. -/
theorem ad_bmul (t : H ⊗[R] H) : ad (R := R) (H := H) (bmul s t) = TensorProduct.map (bmul s) .id (ad₂ (R := R) (H := H) t) := by
  suffices key : ad (R := R) (H := H) ∘ₗ bmul s = TensorProduct.map (bmul s) .id ∘ₗ ad₂ (R := R) (H := H) from LinearMap.congr_fun key t
  apply ext_pair (s := s)
  intro n C hC n' D hD i j k l
  rw [LinearMap.comp_apply, LinearMap.comp_apply, bmul_corep' (s := s) hC hD]
  have hF := isCorep_mul hC hD
  have hadF : ∀ p m, ad (R := R) (H := H) (C p j * D m l) = ∑ x, ∑ y, ∑ p', ∑ d,
      (C x p' * D y d) ⊗ₜ[R] (S (C p x * D m y) * (C p' j * D d l)) := fun p m => by
    have := ad_corep hF (p, m) (j, l)
    simpa only [Fintype.sum_prod_type] using this
  symm
  calc TensorProduct.map (bmul s) .id (ad₂ (R := R) (H := H) (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)))
      = ∑ p, ∑ m, ∑ a, ∑ b, ∑ c, ∑ d, r (C p j) (D k m) •
          (bmul s (C a b ⊗ₜ[R] D c d) ⊗ₜ[R] (S (C i a) * (C b p * S (D m c)) * D d l) : H ⊗[R] H) := by
        simp only [map_sum, map_smul, ad₂_corep hC hD, TensorProduct.map_tmul, LinearMap.id_apply,
          Finset.smul_sum, mul_assoc]
    _ = ∑ a, ∑ b, ∑ c, ∑ d, bmul s (C a b ⊗ₜ[R] D c d) ⊗ₜ[R]
          (S (C i a) * (∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : H)) * D d l) := by
        rw [sum_ord₁]
        simp only [Finset.mul_sum, Finset.sum_mul, TensorProduct.tmul_sum, mul_smul_comm, smul_mul_assoc,
          TensorProduct.tmul_smul]
    _ = ∑ a, ∑ b, ∑ c, ∑ d, ∑ p, ∑ m, r (C b p) (D m c) • (bmul s (C a b ⊗ₜ[R] D c d) ⊗ₜ[R]
          (S (C i a) * (S (D k m) * C p j) * D d l) : H ⊗[R] H) := by
        simp only [exchange_antipode (s := s) hC hD, Finset.mul_sum, Finset.sum_mul, TensorProduct.tmul_sum,
          mul_smul_comm, smul_mul_assoc, TensorProduct.tmul_smul]
    _ = ∑ a, ∑ m, ∑ p, ∑ d, (∑ b, ∑ c, r (C b p) (D m c) • bmul s (C a b ⊗ₜ[R] D c d)) ⊗ₜ[R]
          (S (C i a) * (S (D k m) * C p j) * D d l) := by
        rw [sum_ord₂]
        simp only [TensorProduct.sum_tmul, TensorProduct.smul_tmul']
    _ = ∑ a, ∑ m, ∑ p, ∑ d, ∑ x, ∑ y, r (C a x) (D m y) • ((C x p * D y d) ⊗ₜ[R]
          (S (D k m * C i a) * (C p j * D d l)) : H ⊗[R] H) := by
        simp only [bmul_corep (s := s) hC hD, TensorProduct.sum_tmul, TensorProduct.smul_tmul', HopfAlgebra.antipode_mul_antidistrib, mul_assoc]
    _ = ∑ x, ∑ y, ∑ p, ∑ d, (C x p * D y d) ⊗ₜ[R]
          (S (∑ a, ∑ m, r (C a x) (D m y) • (D k m * C i a : H)) * (C p j * D d l)) := by
        rw [sum_ord₃]
        simp only [map_sum, map_smul, Finset.sum_mul, smul_mul_assoc, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
    _ = ∑ x, ∑ y, ∑ p, ∑ d, ∑ a, ∑ m, r (C i a) (D k m) • ((C x p * D y d) ⊗ₜ[R]
          (S (C a x * D m y) * (C p j * D d l)) : H ⊗[R] H) := by
        simp only [← r_comm (s := s) hC hD, map_sum, map_smul, Finset.sum_mul, smul_mul_assoc, TensorProduct.tmul_sum,
          TensorProduct.tmul_smul]
    _ = ad (R := R) (H := H) (tw s C D i j k l) := by
        rw [← sum_ord₁]
        simp only [tw, map_sum, map_smul, hadF, Finset.smul_sum]

/-- `r(x y, S(b₁) b₃ ⊗ b₂)`, on the matrix coefficients `S(D_mc) D_dl`. -/
theorem r_mul_left_ad (hD : Corep (R := R) D) (x y : H) (m c d l : κ) :
    r (x * y) (S (D m c) * D d l) = ∑ z, ∑ w, r x (S (D z c) * D d w) * r y (S (D m z) * D w l) :=
  (r_mul_left (isCorep_mul (isCorep_antipode s.isAntipode hD) hD) x y (c, d) (m, l)).trans (Fintype.sum_prod_type _)

theorem adBraid_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    adBraid s (C i j ⊗ₜ D k l) = ∑ a, ∑ b, ∑ c, ∑ d,
      r (S (C i a) * C b j) (S (D k c) * D d l) • (D c d ⊗ₜ[R] C a b) := by
  simp only [adBraid, LinearMap.comp_apply, TensorProduct.map_tmul, ad_corep hC, ad_corep hD, TensorProduct.sum_tmul,
    TensorProduct.tmul_sum, map_sum, LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul,
    LinearMap.id_apply, lin_tmul, TensorProduct.rid_tmul, map_smul, TensorProduct.comm_tmul]
  exact sum_swap₂₂ _

/-- The scalar that remains when the braiding acts on a spanning element. -/
theorem braid_scalar (hC : Corep (R := R) C) (hD : Corep (R := R) D) (a b c j : ι) (k d e f : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) * r (S (C a b) * C c p) (S (D m d) * D e f) =
      ∑ w, ∑ x, r (S (C x b)) (D e w) * r (C a x) (D k d) * r (C c j) (D w f) := by
  have h1 : ∀ z w : κ, ∑ p, ∑ m, r (C p j) (D k m) * r (C c p) (S (D m z) * D w f) =
      if k = z then r (C c j) (D w f) else 0 := fun z w => by
    calc _ = ∑ q, r (C c q) (D w f) * ∑ p, ∑ m, r (C q p) (S (D m z)) * r (C p j) (D k m) := by
          simp only [r_mul_right (s := s) hC, Finset.mul_sum]
          rw [sum_rot₃]
          exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
            fun _ _ => by ring
      _ = _ := by simp only [r_inv₁ (s := s) hC hD]; by_cases h : k = z <;> simp [h]
  calc _ = ∑ z, ∑ w, r (S (C a b)) (S (D z d) * D e w) *
        ∑ p, ∑ m, r (C p j) (D k m) * r (C c p) (S (D m z) * D w f) := by
        simp only [r_mul_left_ad (s := s) hD, Finset.mul_sum]
        rw [sum_swap₂₂]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
          fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ w, r (S (C a b)) (S (D k d) * D e w) * r (C c j) (D w f) := by
        simp only [h1]; simp
    _ = _ := by
        simp only [r_antipode_mul_right (s := s) hC, r_antipode_antipode (s := s) hC hD, Finset.sum_mul]

theorem bmul₂_tmul (a b c d : H) : bmul₂ s ((a ⊗ₜ b) ⊗ₜ (c ⊗ₜ d)) =
    TensorProduct.map (bmul s ∘ₗ TensorProduct.mk R H H a) (bmul s ∘ₗ (TensorProduct.mk R H H).flip d)
      (adBraid s (b ⊗ₜ c)) := by
  simp only [bmul₂, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul, TensorProduct.map_tmul,
    TensorProduct.assoc_symm_tmul, LinearMap.id_apply]
  generalize adBraid s (b ⊗ₜ c) = t
  induction t with
  | tmul x y => simp
  | add x y hx hy => simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, hx, hy]

/-- **The comultiplication is multiplicative** for the braided product of `H ⊗ H`. -/
theorem coprod_bmul (t : H ⊗[R] H) : (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (bmul s t) =
    bmul₂ s (TensorProduct.map (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) t) := by
  suffices key : (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) ∘ₗ bmul s = bmul₂ s ∘ₗ
    TensorProduct.map (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) from LinearMap.congr_fun key t
  apply ext_pair (s := s)
  intro n C hC n' D hD i j k l
  rw [LinearMap.comp_apply, LinearMap.comp_apply, bmul_corep' (s := s) hC hD]
  symm
  have h2 : ∀ x e, ∑ w, ∑ b, r (S (C x b)) (D e w) • tw s C D b j w l = C x j * D e l := fun x e => by
    calc _ = ∑ p, ∑ m, (∑ b, ∑ w, r (S (C x b)) (D e w) * r (C b p) (D w m)) • (C p j * D m l : H) := by
          rw [Finset.sum_comm]
          simp only [tw, Finset.smul_sum, Finset.sum_smul, smul_smul]
          exact sum_swap₂₂ _
      _ = _ := by
          simp only [r_antipode_left₁ (s := s) hC hD, ite_smul, one_smul, zero_smul, eq_comm (a := x), eq_comm (a := e)]
          exact sum_ite_and (fun p m => (C p j * D m l : H)) x e
  calc bmul₂ s (TensorProduct.map (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (Coalgebra.comul : H →ₗ[R] H ⊗[R] H)
        (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)))
      = ∑ p, ∑ m, ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e,
          (r (C p j) (D k m) * r (S (C a b) * C c p) (S (D m d) * D e f)) •
            (bmul s (C i a ⊗ₜ[R] D d e) ⊗ₜ[R] bmul s (C b c ⊗ₜ[R] D f l)) := by
        simp only [map_sum, map_smul, TensorProduct.map_tmul, hC.coprod_eq,
          hD.coprod_eq, TensorProduct.sum_tmul, TensorProduct.tmul_sum, bmul₂_tmul, adBraid_corep (s := s) hC hD,
          LinearMap.comp_apply, TensorProduct.mk_apply, LinearMap.flip_apply, Finset.smul_sum, smul_smul]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e, (∑ p, ∑ m, r (C p j) (D k m) * r (S (C a b) * C c p) (S (D m d) * D e f)) •
            (bmul s (C i a ⊗ₜ[R] D d e) ⊗ₜ[R] bmul s (C b c ⊗ₜ[R] D f l)) := by
        rw [sum_ord₇]; simp only [Finset.sum_smul]
    _ = ∑ a, ∑ f, ∑ b, ∑ c, ∑ d, ∑ e, ∑ w, ∑ x,
          (r (S (C x b)) (D e w) * r (C a x) (D k d) * r (C c j) (D w f)) •
            (bmul s (C i a ⊗ₜ[R] D d e) ⊗ₜ[R] bmul s (C b c ⊗ₜ[R] D f l)) := by
        simp only [braid_scalar (s := s) hC hD, Finset.sum_smul]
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
    _ = ∑ x, ∑ e, tw s C D i x k e ⊗ₜ[R] (∑ w, ∑ b, r (S (C x b)) (D e w) • tw s C D b j w l) := by
        simp only [bmul_corep_tw (s := s) hC hD, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
    _ = (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (tw s C D i j k l) := by
        simp only [h2]
        simp only [tw, map_sum, map_smul, Bialgebra.comul_mul, hC.coprod_eq, hD.coprod_eq, Finset.sum_mul_sum,
          Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.sum_tmul, Finset.smul_sum, TensorProduct.smul_tmul']
        exact sum_swap₂₂ _

end HopfTransmutation
