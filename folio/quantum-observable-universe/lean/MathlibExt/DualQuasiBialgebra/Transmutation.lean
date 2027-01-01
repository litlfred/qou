import MathlibExt.DualQuasiBialgebra.Crossing

/-!
# The braided product of a Hopf algebra with a crossing

For a Hopf algebra `H` with a crossing `r` the braided product is `a ·̲ b = r(a₁, b₂) a₂ b₃ r(a₃, S b₁)`. On matrix
coefficients `Σ r(C_pj, D_km) C_ip ·̲ D_ml = Σ r(C_ip, D_km) C_pj D_ml` (`bmul_corep`). It is associative and unital
(`bmul_assoc`, `bmul_one`, `one_bmul`).

The proofs are those of `CompactQuantumMetrics.OqSU2Transmutation` for degree two, with the Hopf algebra left free.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9 [majid1995].
-/

set_option autoImplicit false

namespace HopfTransmutation

open TensorProduct DualQuasiBialgebra.CharacterBalancing

section Sums
variable {M α β γ δ' : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ']

theorem sum_perm₆ {ε ζ : Type*} [Fintype ε] [Fintype ζ] (F : α → β → γ → δ' → ε → ζ → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ∑ f, F a b c d e f = ∑ c, ∑ b, ∑ f, ∑ d, ∑ e, ∑ a, F a b c d e f := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv
    ⟨fun x => (x.2.2.1, x.2.1, x.2.2.2.2.2, x.2.2.2.1, x.2.2.2.2.1, x.1),
      fun x => (x.2.2.2.2.2, x.2.1, x.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.1),
      fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_perm₆' {ε ζ : Type*} [Fintype ε] [Fintype ζ] (F : α → β → γ → δ' → ε → ζ → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ∑ f, F a b c d e f = ∑ d, ∑ e, ∑ f, ∑ b, ∑ c, ∑ a, F a b c d e f := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv
    ⟨fun x => (x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2, x.2.1, x.2.2.1, x.1),
      fun x => (x.2.2.2.2.2, x.2.2.2.1, x.2.2.2.2.1, x.1, x.2.1, x.2.2.1),
      fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

end Sums

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] (s : Crossing R H)

local notation "r" => Crossing.r s
local notation "S" => HopfAlgebra.antipode R (A := H)

section Swap

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H} {D : κ → κ → H}

/-- The tensor product of two corepresentations, with the factors in the other order. -/
theorem isCorep_mul_swap (hC : Corep (R := R) C) (hD : Corep (R := R) D) :
    Corep (R := R) (fun x y : ι × κ => D x.2 y.2 * C x.1 y.1) where
  coprod_eq x y := by
    rw [Bialgebra.comul_mul, hC.coprod_eq, hD.coprod_eq, Finset.sum_mul_sum, Fintype.sum_prod_type,
      Finset.sum_comm]
    simp only [Algebra.TensorProduct.tmul_mul_tmul]
  counit_eq x y := by
    rw [Bialgebra.counit_mul, hC.counit_eq, hD.counit_eq]
    by_cases h1 : x.1 = y.1 <;> by_cases h2 : x.2 = y.2 <;> simp [Prod.ext_iff, h1, h2]

end Swap

/-! ### The braided product -/

/-- `a ⊗ b ↦ f(a₁, b₁) a₂ ⊗ b₂`. -/
noncomputable def legL (f : H →ₗ[R] H →ₗ[R] R) : H ⊗[R] H →ₗ[R] H ⊗[R] H :=
  (TensorProduct.lid R (H ⊗[R] H)).toLinearMap ∘ₗ TensorProduct.map (TensorProduct.lift f) .id ∘ₗ
    (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ
    TensorProduct.map (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (Coalgebra.comul : H →ₗ[R] H ⊗[R] H)

/-- `a ⊗ b ↦ a₁ ⊗ b₂ f(a₂, b₁)`. -/
noncomputable def legP (f : H →ₗ[R] H →ₗ[R] R) : H ⊗[R] H →ₗ[R] H ⊗[R] H :=
  (TensorProduct.rid R (H ⊗[R] H)).toLinearMap ∘ₗ TensorProduct.map .id (TensorProduct.lift f) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ
    TensorProduct.map (Coalgebra.comul : H →ₗ[R] H ⊗[R] H)
      ((TensorProduct.comm R H H).toLinearMap ∘ₗ (Coalgebra.comul : H →ₗ[R] H ⊗[R] H))

/-- **The braided product** `a ·̲ b = r(a₁, b₂) a₂ b₃ r(a₃, S b₁)`. -/
noncomputable def bmul : H ⊗[R] H →ₗ[R] H :=
  LinearMap.mul' R H ∘ₗ legL r ∘ₗ legP ((r).compl₂ S)

variable {s}
variable {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] [Fintype μ]
  [DecidableEq μ] {C : ι → ι → H} {D : κ → κ → H}
  {E : μ → μ → H}

theorem legL_corep (f : H →ₗ[R] H →ₗ[R] R) (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι)
    (k l : κ) : legL f (C i j ⊗ₜ D k l) = ∑ p, ∑ m, f (C i p) (D k m) • (C p j ⊗ₜ[R] D m l) := by
  simp only [legL, LinearMap.comp_apply, TensorProduct.map_tmul, hC.coprod_eq, hD.coprod_eq, TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.lift.tmul,
    LinearMap.id_apply, TensorProduct.lid_tmul]
  exact Finset.sum_comm

theorem legP_corep (f : H →ₗ[R] H →ₗ[R] R) (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι)
    (k l : κ) : legP f (C i j ⊗ₜ D k l) = ∑ p, ∑ m, f (C p j) (D k m) • (C i p ⊗ₜ[R] D m l) := by
  simp only [legP, LinearMap.comp_apply, TensorProduct.map_tmul, hC.coprod_eq, hD.coprod_eq, TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.lift.tmul,
    TensorProduct.comm_tmul, LinearMap.id_apply, TensorProduct.rid_tmul]
  exact Finset.sum_comm

/-- The spanning elements: for a family `e` in a module and a corepresentation `G` on its indices. -/
theorem tmul_eq_sum {M : Type*} [AddCommMonoid M] [Module R M] (e : ι → M) (hC : Corep (R := R) C)
    (hD : Corep (R := R) D) (j : ι) (k l : κ) :
    e j ⊗ₜ[R] D k l = ∑ i, ∑ m, r (C i j) (S (D k m)) •
      (∑ p, ∑ n, r (C p i) (D m n) • (e p ⊗ₜ[R] D n l) : M ⊗[R] H) := by
  have h : ∀ p n, ∑ i, ∑ m, r (C p i) (D m n) * r (C i j) (S (D k m)) =
      if p = j ∧ n = k then 1 else 0 := fun p n => by
    rw [r_inv₂ (s := s) hC hD p j k n]; simp [eq_comm]
  calc e j ⊗ₜ[R] D k l = ∑ p, ∑ n, (if p = j ∧ n = k then e p ⊗ₜ[R] D n l else 0) :=
        (sum_ite_and (fun p n => e p ⊗ₜ[R] D n l) j k).symm
    _ = ∑ p, ∑ n, ∑ i, ∑ m, (r (C i j) (S (D k m)) * r (C p i) (D m n)) • (e p ⊗ₜ[R] D n l) := by
        refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun n _ => ?_
        simp only [← Finset.sum_smul, mul_comm (r (C _ j) _), h]
        split_ifs <;> simp
    _ = _ := by
        rw [sum_swap₂₂]
        simp only [Finset.smul_sum, smul_smul]

/-- Two linear maps on `M ⊗ H` agree on `e_j ⊗ H` if they agree on the spanning elements. -/
theorem ext_family {M N : Type*} [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
    {f g : M ⊗[R] H →ₗ[R] N} (e : ι → M) (hC : Corep (R := R) C)
    (h : ∀ (n : ℕ) (D : Fin n → Fin n → H), Corep (R := R) D → ∀ j k l,
      f (∑ p, ∑ m, r (C p j) (D k m) • (e p ⊗ₜ[R] D m l)) =
        g (∑ p, ∑ m, r (C p j) (D k m) • (e p ⊗ₜ[R] D m l))) (j : ι) (x : H) :
    f (e j ⊗ₜ x) = g (e j ⊗ₜ x) := by
  have : f ∘ₗ TensorProduct.mk R M H (e j) = g ∘ₗ TensorProduct.mk R M H (e j) := by
    refine ext_corep s.span fun n D hD k l => ?_
    simp only [LinearMap.comp_apply, TensorProduct.mk_apply]
    rw [tmul_eq_sum e hC hD j k l]
    simp only [map_sum f, map_smul f, map_sum g, map_smul g] at h ⊢
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun m _ => by rw [h n D hD]
  exact LinearMap.congr_fun this x

/-- **The braided product on corepresentations.** -/
theorem bmul_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • bmul s (C i p ⊗ₜ D m l) =
      ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : H) := by
  have h : legP ((r).compl₂ S) (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)) =
      C i j ⊗ₜ[R] D k l := by
    simp only [map_sum, map_smul, legP_corep _ hC hD, LinearMap.compl₂_apply, Finset.smul_sum, smul_smul]
    calc _ = ∑ a, ∑ b, (∑ p, ∑ m, r (C a p) (S (D m b)) * r (C p j) (D k m)) • (C i a ⊗ₜ[R] D b l) := by
          simp only [Finset.sum_smul, ← Fintype.sum_prod_type']
          exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
            fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => by simp only [Equiv.coe_fn_mk, mul_comm]
      _ = _ := by
          simp only [r_inv₁ (s := s) hC hD, ite_smul, one_smul, zero_smul]
          simpa [eq_comm] using sum_ite_and (fun a b => C i a ⊗ₜ[R] D b l) j k
  have h2 := congrArg (LinearMap.mul' R H ∘ₗ legL r) h
  simpa only [LinearMap.comp_apply, legL_corep _ hC hD, map_sum, map_smul, LinearMap.mul'_apply, bmul] using h2

variable (s) in
/-- The matrix `Σ r(C_ip, D_km) C_pj D_ml` of braided products. -/
noncomputable def tw (C : ι → ι → H) (D : κ → κ → H) (i j : ι) (k l : κ) : H :=
  ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : H)

theorem tw_eq (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    tw s C D i j k l = ∑ p, ∑ m, r (C p j) (D m l) • (D k m * C i p : H) := r_comm (s := s) hC hD i j k l

theorem bmul_one (a : H) : bmul s (a ⊗ₜ 1) = a := by
  have : bmul s ∘ₗ (TensorProduct.mk R H H).flip 1 = .id := by
    refine ext_corep s.span fun n C hC i j => ?_
    have h1 : Corep (R := R) (fun _ _ : Unit => (1 : H)) := ⟨fun _ _ => by simp [Algebra.TensorProduct.one_def], fun _ _ => by simp⟩
    have h := bmul_corep (s := s) hC h1 i j () ()
    simpa [r_one_right hC, hC.counit_eq] using h
  exact LinearMap.congr_fun this a

theorem one_bmul (a : H) : bmul s (1 ⊗ₜ a) = a := by
  have : bmul s ∘ₗ TensorProduct.mk R H H 1 = .id := by
    refine ext_corep s.span fun n C hC i j => ?_
    have h1 : Corep (R := R) (fun _ _ : Unit => (1 : H)) := ⟨fun _ _ => by simp [Algebra.TensorProduct.one_def], fun _ _ => by simp⟩
    have h := bmul_corep (s := s) h1 hC () () i j
    simpa [r_one_left hC, hC.counit_eq] using h
  exact LinearMap.congr_fun this a

variable (s) in
/-- A spanning element of `H ⊗ H ⊗ H`. -/
noncomputable def triple (C : ι → ι → H) (D : κ → κ → H)
    (E : μ → μ → H) (i j : ι) (k l : κ) (u v : μ) : (H ⊗[R] H) ⊗[R] H :=
  ∑ x : ι × κ, ∑ w, r (C x.1 j * D x.2 l) (E u w) •
    ((∑ p, ∑ m, r (C p x.1) (D k m) • (C i p ⊗ₜ[R] D m x.2)) ⊗ₜ[R] E w v)

theorem bmul_triple_left (hC : Corep (R := R) C) (hD : Corep (R := R) D) (hE : Corep (R := R) E) (i j : ι) (k l : κ) (u v : μ) :
    bmul s (TensorProduct.map (bmul s) .id (triple s C D E i j k l u v)) =
      ∑ p, ∑ m, r (C i p) (D k m) • ∑ x : ι × κ, ∑ w,
        r (C p x.1 * D m x.2) (E u w) • (C x.1 j * D x.2 l * E w v : H) := by
  have h1 := fun p m => bmul_corep (s := s) (isCorep_mul hC hD) hE (p, m) (j, l) u v
  have h2 : ∀ x : ι × κ, bmul s (∑ p, ∑ m, r (C p x.1) (D k m) • (C i p ⊗ₜ[R] D m x.2)) =
      ∑ p, ∑ m, r (C i p) (D k m) • (C p x.1 * D m x.2 : H) := fun x => by
    rw [← bmul_corep (s := s) hC hD]; simp only [map_sum, map_smul]
  calc _ = ∑ x : ι × κ, ∑ w, r (C x.1 j * D x.2 l) (E u w) •
        bmul s ((∑ p, ∑ m, r (C i p) (D k m) • (C p x.1 * D m x.2 : H)) ⊗ₜ[R] E w v) := by
        simp only [← h2]
        rw [triple, map_sum, map_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [map_sum, map_sum]
        refine Finset.sum_congr rfl fun w _ => ?_
        rw [map_smul, map_smul, TensorProduct.map_tmul, LinearMap.id_apply]
    _ = _ := by
        simp only [← h1, map_sum, map_smul, TensorProduct.sum_tmul, ← TensorProduct.smul_tmul',
          Finset.smul_sum]
        rw [sum_swap₂₂]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
          fun _ _ => Finset.sum_congr rfl fun _ _ => smul_comm _ _ _

theorem bmul_triple_right (hC : Corep (R := R) C) (hD : Corep (R := R) D) (hE : Corep (R := R) E) (i j : ι) (k l : κ) (u v : μ) :
    bmul s (TensorProduct.map .id (bmul s) (TensorProduct.assoc R H H H (triple s C D E i j k l u v))) =
      ∑ p, ∑ y : κ × μ, r (C i p) (E u y.2 * D k y.1) • (C p j * tw s D E y.1 l y.2 v : H) := by
  have hG := isCorep_mul_swap hD hE
  have h1 := fun z => bmul_corep (s := s) hC hG i j (k, u) z
  have h2 : ∀ y : κ × μ, tw s D E y.1 l y.2 v =
      ∑ z : κ × μ, r (D z.1 l) (E z.2 v) • (E y.2 z.2 * D y.1 z.1 : H) := fun y => by
    rw [tw_eq (s := s) hD hE, Fintype.sum_prod_type]
  have h3 : ∑ p, ∑ y : κ × μ, r (C i p) (E u y.2 * D k y.1) • (C p j * tw s D E y.1 l y.2 v : H) =
      ∑ p, ∑ y : κ × μ, r (C p j) (E u y.2 * D k y.1) • bmul s (C i p ⊗ₜ tw s D E y.1 l y.2 v) := by
    simp only [h2, Finset.mul_sum, TensorProduct.tmul_sum, map_sum, mul_smul_comm,
      TensorProduct.tmul_smul, map_smul, Finset.smul_sum]
    refine (sum_rot₃ _).trans (Eq.trans (Finset.sum_congr rfl fun z _ => ?_) (sum_rot₃ _).symm)
    have h4 := congrArg (fun t : H => r (D z.1 l) (E z.2 v) • t) (h1 z)
    simp only [Finset.smul_sum] at h4
    simp only [smul_comm _ (r (D z.1 l) (E z.2 v))]
    exact h4.symm
  rw [h3]
  simp only [tw, ← bmul_corep (s := s) hD hE, triple]
  simp only [map_sum, map_smul, TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', TensorProduct.tmul_sum,
    TensorProduct.tmul_smul, TensorProduct.assoc_tmul, TensorProduct.map_tmul, LinearMap.id_apply,
    r_mul_left (s := s) hE, r_mul_right (s := s) hC, Finset.sum_smul, Finset.smul_sum, smul_smul, Fintype.sum_prod_type, Finset.sum_mul]
  rw [sum_perm₆']
  refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
  congr 1; ring

/-- **The braided product is associative.** -/
theorem bmul_assoc (a b c : H) :
    bmul s (bmul s (a ⊗ₜ b) ⊗ₜ c) = bmul s (a ⊗ₜ bmul s (b ⊗ₜ c)) := by
  set f : (H ⊗[R] H) ⊗[R] H →ₗ[R] H := bmul s ∘ₗ TensorProduct.map (bmul s) .id with hf
  set g : (H ⊗[R] H) ⊗[R] H →ₗ[R] H := bmul s ∘ₗ TensorProduct.map .id (bmul s) ∘ₗ
    (TensorProduct.assoc R H H H).toLinearMap with hg
  suffices key : f = g by simpa [hf, hg] using LinearMap.congr_fun key ((a ⊗ₜ b) ⊗ₜ c)
  suffices key : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j (b c : H),
      f ((C i j ⊗ₜ b) ⊗ₜ c) = g ((C i j ⊗ₜ b) ⊗ₜ c) by
    refine TensorProduct.ext_threefold fun a b c => ?_
    exact LinearMap.congr_fun (ext_corep s.span (f := f ∘ₗ (TensorProduct.mk R _ H).flip c ∘ₗ (TensorProduct.mk R H H).flip b)
      (g := g ∘ₗ (TensorProduct.mk R _ H).flip c ∘ₗ (TensorProduct.mk R H H).flip b)
      fun n C hC i j => key n C hC i j b c) a
  intro n C hC i j b c
  refine ext_family (s := s) (f := f ∘ₗ (TensorProduct.mk R _ H).flip c) (g := g ∘ₗ (TensorProduct.mk R _ H).flip c)
    (fun p => C i p) hC (fun n' D hD j k l => ?_) j b
  refine ext_family (s := s) (f := f) (g := g) (fun x : Fin n × Fin n' =>
    ∑ p, ∑ m, r (C p x.1) (D k m) • (C i p ⊗ₜ[R] D m x.2)) (isCorep_mul hC hD)
    (fun n'' E hE x u v => ?_) (j, l) c
  obtain ⟨j, l⟩ := x
  change f (triple s C D E i j k l u v) = g (triple s C D E i j k l u v)
  rw [hf, hg]
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe]
  rw [bmul_triple_left hC hD hE, bmul_triple_right hC hD hE]
  simp only [tw, r_mul_left (s := s) hE, r_mul_right (s := s) hC, Finset.sum_smul, Finset.smul_sum, Finset.mul_sum,
    mul_smul_comm, smul_smul, ← mul_assoc, Fintype.sum_prod_type, Finset.sum_mul]
  exact sum_perm₆ _

end HopfTransmutation
