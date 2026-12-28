import CompactQuantumMetrics.OqSU2RForm
import CompactQuantumMetrics.OqSU2HaarBiinvariant

/-!
# The braided product on `O_q(SU(2))`

Let `q = s²` with `s` a unit of a commutative ring, and let `r` be the universal form of `O_q(SU(2))`.
The braided (transmuted) product of Majid is
`a ·̲ b = r(a₁, b₂) a₂ b₃ r(a₃, S b₁)`, with the ordinary product on the right. It is the product for which
the adjoint coaction `a ↦ a₂ ⊗ S(a₁) a₃` is a coaction by algebra maps in the braided sense.

For matrices of coefficients `C`, `D` of two corepresentations it satisfies
`Σ r(C_pj, D_km) C_ip ·̲ D_ml = Σ r(C_ip, D_km) C_pj D_ml` (`bmul_corep`), and the elements on the left span
`A ⊗ A` (`tmul_eq_sum`). So identities for the braided product are checked on such sums, where they become
the hexagon and Yang–Baxter identities for `r`.

* `bmul_assoc`: the braided product is associative, with unit `1`.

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

/-! ### Sums over tuples -/

section Sums
variable {M α β γ δ' : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ']

theorem sum_ite_and [DecidableEq α] [DecidableEq β] (f : α → β → M) (a : α) (b : β) :
    ∑ x, ∑ y, (if x = a ∧ y = b then f x y else 0) = f a b := by
  rw [Finset.sum_eq_single a (fun x _ hx => by simp [hx]) (by simp),
    Finset.sum_eq_single b (fun y _ hy => by simp [hy]) (by simp)]
  simp

theorem sum_swap₂₂ (F : α → β → γ → δ' → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, F a b c d = ∑ c, ∑ d, ∑ a, ∑ b, F a b c d := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
    fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_rot₃ (F : α → β → γ → M) : ∑ a, ∑ b, ∑ c, F a b c = ∑ c, ∑ a, ∑ b, F a b c := by
  rw [Finset.sum_comm]
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2, x.2.1, x.1), fun x => (x.2.2, x.2.1, x.1),
    fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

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

/-! ### The universal form on corepresentations -/

section Forms

variable {s}
variable {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] [Fintype μ]
  [DecidableEq μ] {C : ι → ι → OqSU2 R (s ^ 2)} {D : κ → κ → OqSU2 R (s ^ 2)}
  {E : μ → μ → OqSU2 R (s ^ 2)}

theorem r_mul_left (hD : Corep D) (x y : A) (k l : κ) :
    r (x * y) (D k l) = ∑ m, r x (D k m) * r y (D m l) := by
  rw [rForm_mul_left, hD.coprod_eq]; simp

theorem r_mul_right (hC : Corep C) (i j : ι) (y z : A) :
    r (C i j) (y * z) = ∑ p, r (C i p) z * r (C p j) y := by
  rw [rForm_mul_right, hC.coprod_eq]; simp

theorem r_comm (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : A) =
      ∑ p, ∑ m, r (C p j) (D m l) • (D k m * C i p : A) := by
  have h := rForm_braiding s (C i j) (D k l)
  rw [hC.coprod_eq, hD.coprod_eq] at h
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.map_tmul, TensorProduct.lid_tmul,
    TensorProduct.rid_tmul, TensorProduct.lift.tmul, LinearMap.comp_apply, LinearEquiv.coe_coe,
    TensorProduct.comm_tmul, LinearMap.mul'_apply] at h
  rw [Finset.sum_comm] at h
  exact Finset.sum_comm.trans h.symm

/-- The tensor product of two corepresentations. -/
theorem isCorep_mul (hC : Corep C) (hD : Corep D) :
    Corep (fun x y : ι × κ => C x.1 y.1 * D x.2 y.2) where
  coprod_eq x y := by
    rw [map_mul, hC.coprod_eq, hD.coprod_eq, Finset.sum_mul_sum, Fintype.sum_prod_type]
    simp only [Algebra.TensorProduct.tmul_mul_tmul]
  counit_eq x y := by
    rw [map_mul, hC.counit_eq, hD.counit_eq]
    by_cases h1 : x.1 = y.1 <;> by_cases h2 : x.2 = y.2 <;> simp [Prod.ext_iff, h1, h2]

/-- The tensor product of two corepresentations, with the factors in the other order. -/
theorem isCorep_mul_swap (hC : Corep C) (hD : Corep D) :
    Corep (fun x y : ι × κ => D x.2 y.2 * C x.1 y.1) where
  coprod_eq x y := by
    rw [map_mul, hC.coprod_eq, hD.coprod_eq, Finset.sum_mul_sum, Fintype.sum_prod_type,
      Finset.sum_comm]
    simp only [Algebra.TensorProduct.tmul_mul_tmul]
  counit_eq x y := by
    rw [map_mul, hC.counit_eq, hD.counit_eq]
    by_cases h1 : x.1 = y.1 <;> by_cases h2 : x.2 = y.2 <;> simp [Prod.ext_iff, h1, h2]

theorem r_inv₁ (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (S (D m l)) * r (C p j) (D k m) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (r (C i j)) (hD.mul_antipode k l)
  rw [map_sum] at h
  simp only [r_mul_right hC] at h
  rw [Finset.sum_comm, h]
  split_ifs with h1 h2 h2 <;> simp_all [rForm_one_right, hC.counit_eq]

theorem r_inv₂ (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D m l) * r (C p j) (S (D k m)) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (r (C i j)) (hD.antipode_mul k l)
  rw [map_sum] at h
  simp only [r_mul_right hC] at h
  rw [Finset.sum_comm, h]
  split_ifs with h1 h2 h2 <;> simp_all [rForm_one_right, hC.counit_eq]

end Forms

/-! ### The braided product -/

/-- `a ⊗ b ↦ f(a₁, b₁) a₂ ⊗ b₂`. -/
noncomputable def legL (f : A →ₗ[R] A →ₗ[R] R) : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  (TensorProduct.lid R (A ⊗[R] A)).toLinearMap ∘ₗ TensorProduct.map (TensorProduct.lift f) .id ∘ₗ
    (TensorProduct.tensorTensorTensorComm R A A A A).toLinearMap ∘ₗ
    TensorProduct.map (coprod (s ^ 2)).toLinearMap (coprod (s ^ 2)).toLinearMap

/-- `a ⊗ b ↦ a₁ ⊗ b₂ f(a₂, b₁)`. -/
noncomputable def legP (f : A →ₗ[R] A →ₗ[R] R) : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  (TensorProduct.rid R (A ⊗[R] A)).toLinearMap ∘ₗ TensorProduct.map .id (TensorProduct.lift f) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R A A A A).toLinearMap ∘ₗ
    TensorProduct.map (coprod (s ^ 2)).toLinearMap
      ((TensorProduct.comm R A A).toLinearMap ∘ₗ (coprod (s ^ 2)).toLinearMap)

/-- **The braided product** `a ·̲ b = r(a₁, b₂) a₂ b₃ r(a₃, S b₁)`. -/
noncomputable def bmul : A ⊗[R] A →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ legL s r ∘ₗ legP s ((r).compl₂ S)

variable {s}
variable {ι κ μ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] [Fintype μ]
  [DecidableEq μ] {C : ι → ι → OqSU2 R (s ^ 2)} {D : κ → κ → OqSU2 R (s ^ 2)}
  {E : μ → μ → OqSU2 R (s ^ 2)}

theorem legL_corep (f : A →ₗ[R] A →ₗ[R] R) (hC : Corep C) (hD : Corep D) (i j : ι)
    (k l : κ) : legL s f (C i j ⊗ₜ D k l) = ∑ p, ∑ m, f (C i p) (D k m) • (C p j ⊗ₜ[R] D m l) := by
  simp only [legL, LinearMap.comp_apply, TensorProduct.map_tmul, AlgHom.toLinearMap_apply,
    hC.coprod_eq, hD.coprod_eq, TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.lift.tmul,
    LinearMap.id_apply, TensorProduct.lid_tmul]
  exact Finset.sum_comm

theorem legP_corep (f : A →ₗ[R] A →ₗ[R] R) (hC : Corep C) (hD : Corep D) (i j : ι)
    (k l : κ) : legP s f (C i j ⊗ₜ D k l) = ∑ p, ∑ m, f (C p j) (D k m) • (C i p ⊗ₜ[R] D m l) := by
  simp only [legP, LinearMap.comp_apply, TensorProduct.map_tmul, AlgHom.toLinearMap_apply,
    hC.coprod_eq, hD.coprod_eq, TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    LinearEquiv.coe_coe, TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.lift.tmul,
    TensorProduct.comm_tmul, LinearMap.id_apply, TensorProduct.rid_tmul]
  exact Finset.sum_comm

/-- The spanning elements: for a family `e` in a module and a corepresentation `G` on its indices. -/
theorem tmul_eq_sum {M : Type*} [AddCommMonoid M] [Module R M] (e : ι → M) (hC : Corep C)
    (hD : Corep D) (j : ι) (k l : κ) :
    e j ⊗ₜ[R] D k l = ∑ i, ∑ m, r (C i j) (S (D k m)) •
      (∑ p, ∑ n, r (C p i) (D m n) • (e p ⊗ₜ[R] D n l) : M ⊗[R] A) := by
  have h : ∀ p n, ∑ i, ∑ m, r (C p i) (D m n) * r (C i j) (S (D k m)) =
      if p = j ∧ n = k then 1 else 0 := fun p n => by
    rw [r_inv₂ hC hD p j k n]; simp [eq_comm]
  calc e j ⊗ₜ[R] D k l = ∑ p, ∑ n, (if p = j ∧ n = k then e p ⊗ₜ[R] D n l else 0) :=
        (sum_ite_and (fun p n => e p ⊗ₜ[R] D n l) j k).symm
    _ = ∑ p, ∑ n, ∑ i, ∑ m, (r (C i j) (S (D k m)) * r (C p i) (D m n)) • (e p ⊗ₜ[R] D n l) := by
        refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun n _ => ?_
        simp only [← Finset.sum_smul, mul_comm (r (C _ j) _), h]
        split_ifs <;> simp
    _ = _ := by
        rw [sum_swap₂₂]
        simp only [Finset.smul_sum, smul_smul]

/-- A linear map on `O_q(SU(2))` is determined by its values on the entries of corepresentations. -/
theorem ext_corep {N : Type*} [AddCommMonoid N] [Module R N] {f g : A →ₗ[R] N}
    (h : ∀ (n : ℕ) (D : (Fin n → Fin 2) → (Fin n → Fin 2) → A), Corep D → ∀ k l, f (D k l) = g (D k l)) :
    f = g := by
  ext x
  refine Submodule.span_induction (p := fun x _ => f x = g x) ?_ (by simp) (fun a b _ _ ha hb => by
    beta_reduce at ha hb ⊢
    rw [map_add, map_add, ha, hb]) (fun c a _ ha => by beta_reduce at ha ⊢; rw [map_smul, map_smul, ha])
    (mem_span_words (p := s ^ 2) x)
  rintro _ ⟨t, rfl⟩
  exact h _ _ (isCorep_tpow t.1) _ _

/-- Two linear maps on `M ⊗ A` agree on `e_j ⊗ A` if they agree on the spanning elements. -/
theorem ext_family {M N : Type*} [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
    {f g : M ⊗[R] A →ₗ[R] N} (e : ι → M) (hC : Corep C)
    (h : ∀ (n : ℕ) (D : (Fin n → Fin 2) → (Fin n → Fin 2) → A), Corep D → ∀ j k l,
      f (∑ p, ∑ m, r (C p j) (D k m) • (e p ⊗ₜ[R] D m l)) =
        g (∑ p, ∑ m, r (C p j) (D k m) • (e p ⊗ₜ[R] D m l))) (j : ι) (x : A) :
    f (e j ⊗ₜ x) = g (e j ⊗ₜ x) := by
  have : f ∘ₗ TensorProduct.mk R M A (e j) = g ∘ₗ TensorProduct.mk R M A (e j) := by
    refine ext_corep fun n D hD k l => ?_
    simp only [LinearMap.comp_apply, TensorProduct.mk_apply]
    rw [tmul_eq_sum e hC hD j k l]
    simp only [map_sum f, map_smul f, map_sum g, map_smul g] at h ⊢
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun m _ => by rw [h n D hD]
  exact LinearMap.congr_fun this x

/-- **The braided product on corepresentations.** -/
theorem bmul_corep (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • bmul s (C i p ⊗ₜ D m l) =
      ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : A) := by
  have h : legP s ((r).compl₂ S) (∑ p, ∑ m, r (C p j) (D k m) • (C i p ⊗ₜ[R] D m l)) =
      C i j ⊗ₜ[R] D k l := by
    simp only [map_sum, map_smul, legP_corep _ hC hD, LinearMap.compl₂_apply, Finset.smul_sum, smul_smul]
    calc _ = ∑ a, ∑ b, (∑ p, ∑ m, r (C a p) (S (D m b)) * r (C p j) (D k m)) • (C i a ⊗ₜ[R] D b l) := by
          simp only [Finset.sum_smul, ← Fintype.sum_prod_type']
          exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
            fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => by simp only [Equiv.coe_fn_mk, mul_comm]
      _ = _ := by
          simp only [r_inv₁ hC hD, ite_smul, one_smul, zero_smul]
          simpa [eq_comm] using sum_ite_and (fun a b => C i a ⊗ₜ[R] D b l) j k
  have h2 := congrArg (LinearMap.mul' R A ∘ₗ legL s r) h
  simpa only [LinearMap.comp_apply, legL_corep _ hC hD, map_sum, map_smul, LinearMap.mul'_apply, bmul] using h2

/-- The matrix `Σ r(C_ip, D_km) C_pj D_ml` of braided products. -/
noncomputable def tw (C : ι → ι → A) (D : κ → κ → A) (i j : ι) (k l : κ) : A :=
  ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : A)

theorem tw_eq (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    tw C D i j k l = ∑ p, ∑ m, r (C p j) (D m l) • (D k m * C i p : A) := r_comm hC hD i j k l

theorem bmul_one (a : A) : bmul s (a ⊗ₜ 1) = a := by
  have : bmul s ∘ₗ (TensorProduct.mk R A A).flip 1 = .id := by
    refine ext_corep fun n C hC i j => ?_
    have h1 : Corep (fun _ _ : Unit => (1 : A)) := ⟨fun _ _ => by simp [Algebra.TensorProduct.one_def], fun _ _ => by simp⟩
    have h := bmul_corep hC h1 i j () ()
    simpa [rForm_one_right, hC.counit_eq] using h
  exact LinearMap.congr_fun this a

theorem one_bmul (a : A) : bmul s (1 ⊗ₜ a) = a := by
  have : bmul s ∘ₗ TensorProduct.mk R A A 1 = .id := by
    refine ext_corep fun n C hC i j => ?_
    have h1 : Corep (fun _ _ : Unit => (1 : A)) := ⟨fun _ _ => by simp [Algebra.TensorProduct.one_def], fun _ _ => by simp⟩
    have h := bmul_corep h1 hC () () i j
    simpa [rForm_one_left, hC.counit_eq] using h
  exact LinearMap.congr_fun this a

/-- A spanning element of `A ⊗ A ⊗ A`. -/
noncomputable def triple (C : ι → ι → OqSU2 R (s ^ 2)) (D : κ → κ → OqSU2 R (s ^ 2))
    (E : μ → μ → OqSU2 R (s ^ 2)) (i j : ι) (k l : κ) (u v : μ) : (A ⊗[R] A) ⊗[R] A :=
  ∑ x : ι × κ, ∑ w, r (C x.1 j * D x.2 l) (E u w) •
    ((∑ p, ∑ m, r (C p x.1) (D k m) • (C i p ⊗ₜ[R] D m x.2)) ⊗ₜ[R] E w v)

theorem bmul_triple_left (hC : Corep C) (hD : Corep D) (hE : Corep E) (i j : ι) (k l : κ) (u v : μ) :
    bmul s (TensorProduct.map (bmul s) .id (triple C D E i j k l u v)) =
      ∑ p, ∑ m, r (C i p) (D k m) • ∑ x : ι × κ, ∑ w,
        r (C p x.1 * D m x.2) (E u w) • (C x.1 j * D x.2 l * E w v : A) := by
  have h1 := fun p m => bmul_corep (isCorep_mul hC hD) hE (p, m) (j, l) u v
  have h2 : ∀ x : ι × κ, bmul s (∑ p, ∑ m, r (C p x.1) (D k m) • (C i p ⊗ₜ[R] D m x.2)) =
      ∑ p, ∑ m, r (C i p) (D k m) • (C p x.1 * D m x.2 : A) := fun x => by
    rw [← bmul_corep hC hD]; simp only [map_sum, map_smul]
  calc _ = ∑ x : ι × κ, ∑ w, r (C x.1 j * D x.2 l) (E u w) •
        bmul s ((∑ p, ∑ m, r (C i p) (D k m) • (C p x.1 * D m x.2 : A)) ⊗ₜ[R] E w v) := by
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

theorem bmul_triple_right (hC : Corep C) (hD : Corep D) (hE : Corep E) (i j : ι) (k l : κ) (u v : μ) :
    bmul s (TensorProduct.map .id (bmul s) (TensorProduct.assoc R A A A (triple C D E i j k l u v))) =
      ∑ p, ∑ y : κ × μ, r (C i p) (E u y.2 * D k y.1) • (C p j * tw D E y.1 l y.2 v : A) := by
  have hG := isCorep_mul_swap hD hE
  have h1 := fun z => bmul_corep hC hG i j (k, u) z
  have h2 : ∀ y : κ × μ, tw D E y.1 l y.2 v =
      ∑ z : κ × μ, r (D z.1 l) (E z.2 v) • (E y.2 z.2 * D y.1 z.1 : A) := fun y => by
    rw [tw_eq hD hE, Fintype.sum_prod_type]
  have h3 : ∑ p, ∑ y : κ × μ, r (C i p) (E u y.2 * D k y.1) • (C p j * tw D E y.1 l y.2 v : A) =
      ∑ p, ∑ y : κ × μ, r (C p j) (E u y.2 * D k y.1) • bmul s (C i p ⊗ₜ tw D E y.1 l y.2 v) := by
    simp only [h2, Finset.mul_sum, TensorProduct.tmul_sum, map_sum, mul_smul_comm,
      TensorProduct.tmul_smul, map_smul, Finset.smul_sum]
    refine (sum_rot₃ _).trans (Eq.trans (Finset.sum_congr rfl fun z _ => ?_) (sum_rot₃ _).symm)
    have h4 := congrArg (fun t : A => r (D z.1 l) (E z.2 v) • t) (h1 z)
    simp only [Finset.smul_sum] at h4
    simp only [smul_comm _ (r (D z.1 l) (E z.2 v))]
    exact h4.symm
  rw [h3]
  simp only [tw, ← bmul_corep hD hE, triple]
  simp only [map_sum, map_smul, TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', TensorProduct.tmul_sum,
    TensorProduct.tmul_smul, TensorProduct.assoc_tmul, TensorProduct.map_tmul, LinearMap.id_apply,
    r_mul_left hE, r_mul_right hC, Finset.sum_smul, Finset.smul_sum, smul_smul, Fintype.sum_prod_type, Finset.sum_mul]
  rw [sum_perm₆']
  refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
  congr 1; ring

/-- **The braided product is associative.** -/
theorem bmul_assoc (a b c : A) :
    bmul s (bmul s (a ⊗ₜ b) ⊗ₜ c) = bmul s (a ⊗ₜ bmul s (b ⊗ₜ c)) := by
  set f : (A ⊗[R] A) ⊗[R] A →ₗ[R] A := bmul s ∘ₗ TensorProduct.map (bmul s) .id with hf
  set g : (A ⊗[R] A) ⊗[R] A →ₗ[R] A := bmul s ∘ₗ TensorProduct.map .id (bmul s) ∘ₗ
    (TensorProduct.assoc R A A A).toLinearMap with hg
  suffices H : f = g by simpa [hf, hg] using LinearMap.congr_fun H ((a ⊗ₜ b) ⊗ₜ c)
  suffices H : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → OqSU2 R (s ^ 2)), Corep C → ∀ i j (b c : A),
      f ((C i j ⊗ₜ b) ⊗ₜ c) = g ((C i j ⊗ₜ b) ⊗ₜ c) by
    refine TensorProduct.ext_threefold fun a b c => ?_
    exact LinearMap.congr_fun (ext_corep (f := f ∘ₗ (TensorProduct.mk R _ A).flip c ∘ₗ (TensorProduct.mk R A A).flip b)
      (g := g ∘ₗ (TensorProduct.mk R _ A).flip c ∘ₗ (TensorProduct.mk R A A).flip b)
      fun n C hC i j => H n C hC i j b c) a
  intro n C hC i j b c
  refine ext_family (f := f ∘ₗ (TensorProduct.mk R _ A).flip c) (g := g ∘ₗ (TensorProduct.mk R _ A).flip c)
    (fun p => C i p) hC (fun n' D hD j k l => ?_) j b
  refine ext_family (f := f) (g := g) (fun x : (Fin n → Fin 2) × (Fin n' → Fin 2) =>
    ∑ p, ∑ m, r (C p x.1) (D k m) • (C i p ⊗ₜ[R] D m x.2)) (isCorep_mul hC hD)
    (fun n'' E hE x u v => ?_) (j, l) c
  obtain ⟨j, l⟩ := x
  change f (triple C D E i j k l u v) = g (triple C D E i j k l u v)
  rw [hf, hg]
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe]
  rw [bmul_triple_left hC hD hE, bmul_triple_right hC hD hE]
  simp only [tw, r_mul_left hE, r_mul_right hC, Finset.sum_smul, Finset.smul_sum, Finset.mul_sum,
    mul_smul_comm, smul_smul, ← mul_assoc, Fintype.sum_prod_type, Finset.sum_mul]
  exact sum_perm₆ _

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
