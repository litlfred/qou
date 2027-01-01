import MathlibExt.DualQuasiBialgebra.Balanced
import MathlibExt.DualQuasiBialgebra.DualComodule
import Mathlib.RingTheory.HopfAlgebra.Convolution

/-!
# A balancing from a character

`H` is a Hopf algebra over a commutative ring, spanned by matrix coefficients, with a dual quasitriangular form `r`.
If a character `χ` gives the square of the antipode, `S²(a₁) χ(a₂) = χ(a₁) a₂`, then the braided category of comodules
of `H` is balanced (`balancing`), and the twist is the functional `θ(a) = χ(S(a₁)) r(S²(a₂), a₃)` (`balancing_θ`).

Drinfeld's functional is `υ(a) = r(S²(a₁), a₂)`, with the inverse `υ'(a) = r(a₁, S(a₂))`. `υ'` moves past a
coefficient up to `S²` (`ups'_comm`), so `υ' * χ` is central (`central`). On a product `υ'` contains the inverse of the
double braiding (`ups'_mul`). The argument is the one of `CompactQuantumMetrics.OqSU2BraidedAntipode` and
`CompactQuantumMetrics.OqSU2Comodules` for degree two, with the Hopf algebra and the character left free.

To check the hypotheses it is enough to look at one corepresentation that generates the algebra
(`coefficientsSpan_of_adjoin`, `givesAntipodeSq_of_adjoin`).
-/

set_option autoImplicit false

open TensorProduct

namespace DualQuasiBialgebra.CharacterBalancing

/-! ### Orders of summation -/

section Sums

variable {M α β γ : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ]

theorem sum_rot₃ (F : α → β → γ → M) : ∑ a, ∑ b, ∑ c, F a b c = ∑ c, ∑ a, ∑ b, F a b c := by
  rw [Finset.sum_comm]
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2, x.2.1, x.1), fun x => (x.2.2, x.2.1, x.1),
    fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

variable {δ' : Type*} [Fintype δ']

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

end Sums

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H]

local notation "S" => HopfAlgebra.antipode R (A := H)

/-- A matrix of elements with the coproduct and the counit of matrix coefficients. -/
structure Corep {ι : Type*} [Fintype ι] [DecidableEq ι] (C : ι → ι → H) : Prop where
  coprod_eq : ∀ i j, Coalgebra.comul (R := R) (C i j) = ∑ k, C i k ⊗ₜ[R] C k j
  counit_eq : ∀ i j, Coalgebra.counit (R := R) (C i j) = if i = j then 1 else 0

section Coreps

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H} {D : κ → κ → H}

theorem Corep.antipode_mul (hC : Corep (R := R) C) (i j : ι) : ∑ k, S (C i k) * C k j = if i = j then 1 else 0 := by
  have h := HopfAlgebra.mul_antipode_rTensor_comul_apply (R := R) (C i j)
  rw [hC.coprod_eq, hC.counit_eq] at h
  simp only [map_sum, LinearMap.rTensor_tmul, LinearMap.mul'_apply] at h
  rw [h]; split_ifs <;> simp

theorem Corep.mul_antipode (hC : Corep (R := R) C) (i j : ι) : ∑ k, C i k * S (C k j) = if i = j then 1 else 0 := by
  have h := HopfAlgebra.mul_antipode_lTensor_comul_apply (R := R) (C i j)
  rw [hC.coprod_eq, hC.counit_eq] at h
  simp only [map_sum, LinearMap.lTensor_tmul, LinearMap.mul'_apply] at h
  rw [h]; split_ifs <;> simp

theorem isCorep_one : Corep (R := R) (fun _ _ : Unit => (1 : H)) :=
  ⟨fun _ _ => by simp [Algebra.TensorProduct.one_def], fun _ _ => by simp⟩

theorem isCorep_mul (hC : Corep (R := R) C) (hD : Corep (R := R) D) :
    Corep (R := R) (fun x y : ι × κ => C x.1 y.1 * D x.2 y.2) where
  coprod_eq x y := by
    rw [Bialgebra.comul_mul, hC.coprod_eq, hD.coprod_eq, Finset.sum_mul_sum, Fintype.sum_prod_type]
    simp only [Algebra.TensorProduct.tmul_mul_tmul]
  counit_eq x y := by
    rw [Bialgebra.counit_mul, hC.counit_eq, hD.counit_eq]
    by_cases h1 : x.1 = y.1 <;> by_cases h2 : x.2 = y.2 <;> simp [Prod.ext_iff, h1, h2]

theorem isCorep_reindex (hC : Corep (R := R) C) (e : κ ≃ ι) : Corep (R := R) fun i j => C (e i) (e j) where
  coprod_eq i j := (hC.coprod_eq _ _).trans (e.sum_comp fun k => C (e i) k ⊗ₜ[R] C k (e j)).symm
  counit_eq i j := by rw [hC.counit_eq]; simp

theorem isCorep_antipode (hS : DualComodule.IsAntipode R S) (hC : Corep (R := R) C) :
    Corep (R := R) (fun i j => S (C j i)) where
  coprod_eq i j := by
    rw [hS.comul_S, hC.coprod_eq]; simp only [map_sum, TensorProduct.map_tmul, TensorProduct.comm_tmul]
  counit_eq i j := by rw [hS.counit_S, hC.counit_eq]; simp [eq_comm]

theorem isCorep_antipode₂ (hS : DualComodule.IsAntipode R S) (hC : Corep (R := R) C) :
    Corep (R := R) (fun i j => S (S (C i j))) := isCorep_antipode hS (isCorep_antipode hS hC)

theorem comul_corep₂ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    Coalgebra.comul (R := R) (C i j ⊗ₜ[R] D k l) =
      ∑ p, ∑ m, (C i p ⊗ₜ[R] D k m) ⊗ₜ[R] (C p j ⊗ₜ[R] D m l) := by
  rw [TensorProduct.comul_tmul, hC.coprod_eq, hD.coprod_eq, TensorProduct.sum_tmul]
  simp only [TensorProduct.tmul_sum, map_sum]
  rfl

/-- The convolution of two functionals on `H ⊗ H`, on matrix coefficients. -/
theorem conv_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (u v : Functional R (H ⊗[R] H)) (i j : ι) (k l : κ) :
    (u * v) (C i j ⊗ₜ D k l) = ∑ p, ∑ m, u (C i p ⊗ₜ D k m) * v (C p j ⊗ₜ D m l) := by
  rw [functional_mul_apply, comul_corep₂ hC hD]
  simp only [map_sum]
  rfl

/-- The convolution of two functionals on `H`, on matrix coefficients. -/
theorem conv_corep₁ (hC : Corep (R := R) C) (u v : Functional R H) (i j : ι) :
    (u * v) (C i j) = ∑ p, u (C i p) * v (C p j) := by
  rw [functional_mul_apply, hC.coprod_eq]
  simp only [map_sum]
  rfl

theorem one_corep₁ (hC : Corep (R := R) C) (i j : ι) : (1 : Functional R H) (C i j) = if i = j then 1 else 0 :=
  hC.counit_eq i j

theorem one_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    (1 : Functional R (H ⊗[R] H)) (C i j ⊗ₜ D k l) = if i = j ∧ k = l then 1 else 0 := by
  change Coalgebra.counit (R := R) (C i j ⊗ₜ[R] D k l) = _
  rw [TensorProduct.counit_tmul, hC.counit_eq, hD.counit_eq]
  by_cases h1 : i = j <;> by_cases h2 : k = l <;> simp [h1, h2]

theorem actL_corep (hC : Corep (R := R) C) (u : Functional R H) (i j : ι) : actL u (C i j) = ∑ x, u (C i x) • C x j := by
  rw [actL_apply, hC.coprod_eq, map_sum, map_sum]; rfl

theorem actR_corep (hC : Corep (R := R) C) (u : Functional R H) (i j : ι) : actR u (C i j) = ∑ x, u (C x j) • C i x := by
  rw [actR_apply, hC.coprod_eq, map_sum, map_sum]; rfl

theorem drop_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (u v : Functional R H) (i j : ι) (k l : κ) :
    (pull (dropR R H H) u * pull (dropL R H H) v) (C i j ⊗ₜ D k l) = u (C i j) * v (D k l) := by
  rw [conv_corep hC hD]
  simp only [dropR_apply_tmul, dropL_apply_tmul, one_corep₁ hC, one_corep₁ hD, mul_ite, ite_mul, _root_.mul_one, _root_.one_mul,
    mul_zero, zero_mul]
  rw [Finset.sum_eq_single j (fun x _ h => by simp [h]) (by simp)]
  simp

end Coreps

variable (R H) in
/-- The matrix coefficients span. Over a field this holds for every Hopf algebra. -/
def CoefficientsSpan : Prop := ∀ x : H, x ∈ Submodule.span R
  {y | ∃ (m : ℕ) (C : Fin m → Fin m → H), Corep (R := R) C ∧ ∃ i j, y = C i j}

/-- The matrix coefficients span, if the coefficients of one corepresentation generate the algebra. -/
theorem coefficientsSpan_of_adjoin {n : ℕ} {C : Fin n → Fin n → H} (hC : Corep (R := R) C)
    (h : Algebra.adjoin R (Set.range fun p : Fin n × Fin n => C p.1 p.2) = ⊤) : CoefficientsSpan R H := by
  intro x
  have hx : x ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => C p.1 p.2) := h ▸ Algebra.mem_top
  have h1 : (1 : H) ∈ Submodule.span R
      {y | ∃ (m : ℕ) (C : Fin m → Fin m → H), Corep (R := R) C ∧ ∃ i j, y = C i j} :=
    Submodule.subset_span ⟨1, fun _ _ => 1, isCorep_reindex isCorep_one (Equiv.ofUnique (Fin 1) Unit), 0, 0, rfl⟩
  induction hx using Algebra.adjoin_induction with
  | mem x hx => obtain ⟨p, rfl⟩ := hx; exact Submodule.subset_span ⟨n, C, hC, p.1, p.2, rfl⟩
  | algebraMap c => rw [Algebra.algebraMap_eq_smul_one]; exact Submodule.smul_mem _ c h1
  | add a b _ _ ha hb => exact Submodule.add_mem _ ha hb
  | mul a b _ _ ha hb =>
    refine Submodule.span_induction₂ (p := fun a b _ _ => a * b ∈ Submodule.span R
      {y | ∃ (m : ℕ) (C : Fin m → Fin m → H), Corep (R := R) C ∧ ∃ i j, y = C i j}) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ha hb
    · rintro _ _ ⟨m, D, hD, i, j, rfl⟩ ⟨m', E, hE, k, l, rfl⟩
      exact Submodule.subset_span ⟨m * m', _, isCorep_reindex (isCorep_mul hD hE) finProdFinEquiv.symm,
        finProdFinEquiv (i, k), finProdFinEquiv (j, l), by simp⟩
    · intro b _; rw [zero_mul]; exact Submodule.zero_mem _
    · intro a _; rw [mul_zero]; exact Submodule.zero_mem _
    · intro a b c _ _ _ h h'; rw [add_mul]; exact Submodule.add_mem _ h h'
    · intro a b c _ _ _ h h'; rw [mul_add]; exact Submodule.add_mem _ h h'
    · intro c a b _ _ h; rw [smul_mul_assoc]; exact Submodule.smul_mem _ c h
    · intro c a b _ _ h; rw [mul_smul_comm]; exact Submodule.smul_mem _ c h

section Ext

variable (hH : CoefficientsSpan R H)
include hH

theorem ext_corep {N : Type*} [AddCommMonoid N] [Module R N] {f g : H →ₗ[R] N}
    (h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ k l, f (C k l) = g (C k l)) : f = g := by
  ext x
  induction hH x using Submodule.span_induction with
  | mem x hx => obtain ⟨m, C, hC, i, j, rfl⟩ := hx; exact h m C hC i j
  | zero => simp
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb]
  | smul c a _ ha => rw [map_smul, map_smul, ha]

theorem functional_ext {u v : Functional R H}
    (h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j, u (C i j) = v (C i j)) : u = v :=
  Convolution.ext (LinearMap.congr_fun (ext_corep hH (f := u.lin) (g := v.lin) h))

theorem functional_ext₂ {u v : Functional R (H ⊗[R] H)}
    (h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ (n' : ℕ) (D : Fin n' → Fin n' → H),
      Corep (R := R) D → ∀ i j k l, u (C i j ⊗ₜ D k l) = v (C i j ⊗ₜ D k l)) : u = v := by
  refine Convolution.ext (LinearMap.congr_fun (f := u.lin) (g := v.lin) (TensorProduct.ext' fun a b => ?_))
  exact LinearMap.congr_fun (ext_corep hH (f := u.lin ∘ₗ (TensorProduct.mk R H H).flip b)
    (g := v.lin ∘ₗ (TensorProduct.mk R H H).flip b) fun n C hC i j =>
      LinearMap.congr_fun (ext_corep hH (f := u.lin ∘ₗ TensorProduct.mk R H H (C i j))
        (g := v.lin ∘ₗ TensorProduct.mk R H H (C i j)) fun n' D hD k l => h n C hC n' D hD i j k l) b) a

end Ext

/-! ### The crossing form on matrix coefficients -/

section Form

variable (u : (Functional R (H ⊗[R] H))ˣ)

/-- The form as a bilinear map. -/
noncomputable def form : H →ₗ[R] H →ₗ[R] R := TensorProduct.curry u.1.lin

local notation "r" => form u

variable
  (h_left : ∀ a b c, u.1 ((a * b) ⊗ₜ c) = TensorProduct.lid R R (TensorProduct.map (u.1.lin ∘ₗ TensorProduct.mk R H H a)
    (u.1.lin ∘ₗ TensorProduct.mk R H H b) (Coalgebra.comul (R := R) c)))
  (h_right : ∀ a b c, u.1 (a ⊗ₜ (b * c)) = TensorProduct.lid R R (TensorProduct.map
    (u.1.lin ∘ₗ (TensorProduct.mk R H H).flip c) (u.1.lin ∘ₗ (TensorProduct.mk R H H).flip b) (Coalgebra.comul (R := R) a)))
  (h_comm : ∀ t, mulHom R H (swap R H H (actR u.1 t)) = mulHom R H (actL u.1 t))
  (hS : DualComodule.IsAntipode R (HopfAlgebra.antipode R (A := H)))

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H} {D : κ → κ → H}

include h_left in
theorem r_mul_left (hD : Corep (R := R) D) (x y : H) (k l : κ) :
    r (x * y) (D k l) = ∑ m, r x (D k m) * r y (D m l) := by
  refine (h_left x y (D k l)).trans ?_
  rw [hD.coprod_eq, map_sum, map_sum]; rfl

include h_right in
theorem r_mul_right (hC : Corep (R := R) C) (i j : ι) (y z : H) :
    r (C i j) (y * z) = ∑ p, r (C i p) z * r (C p j) y := by
  refine (h_right (C i j) y z).trans ?_
  rw [hC.coprod_eq, map_sum, map_sum]; rfl

include h_comm in
theorem r_comm (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : H) = ∑ p, ∑ m, r (C p j) (D m l) • (D k m * C i p : H) := by
  have h := h_comm (C i j ⊗ₜ D k l)
  rw [actR_apply, actL_apply, comul_corep₂ hC hD] at h
  simp only [map_sum] at h
  refine Eq.trans ?_ (h.symm.trans ?_)
  · exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ =>
      (map_smul (mulHom R H).toLinearMap (r (C i p) (D k m)) (C p j ⊗ₜ[R] D m l)).symm
  · exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ =>
      map_smul ((mulHom R H).toLinearMap ∘ₗ (swap R H H).toLinearMap) (r (C p j) (D m l)) (C i p ⊗ₜ[R] D k m)

/-- An idempotent array with a right inverse is the identity. -/
theorem array_eq_one {E E' : ι → ι → R} (h : ∀ i j, ∑ k, E i k * E k j = E i j)
    (h' : ∀ i j, ∑ k, E i k * E' k j = if i = j then 1 else 0) (i j : ι) : E i j = if i = j then 1 else 0 := by
  calc E i j = ∑ k, E i k * ∑ m, E k m * E' m j := by simp [h']
    _ = ∑ m, (∑ k, E i k * E k m) * E' m j := by
      simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
    _ = _ := by simp only [h, h']

include h_left in
theorem r_one_left (hD : Corep (R := R) D) (k l : κ) : r 1 (D k l) = if k = l then 1 else 0 :=
  array_eq_one (E := fun k l => r 1 (D k l)) (E' := fun k l => (u⁻¹).1 (1 ⊗ₜ D k l))
    (fun k l => by rw [← r_mul_left u h_left hD, _root_.one_mul])
    (fun k l => by
      have h := congrArg (fun f => f ((1 : H) ⊗ₜ[R] D k l)) u.mul_inv
      have h2 := (conv_corep isCorep_one hD u.1 (u⁻¹).1 () () k l).symm.trans (h.trans (one_corep isCorep_one hD () () k l))
      rw [Fintype.sum_unique] at h2
      refine h2.trans ?_
      simp) k l

include h_right in
theorem r_one_right (hC : Corep (R := R) C) (i j : ι) : r (C i j) 1 = if i = j then 1 else 0 :=
  array_eq_one (E := fun i j => r (C i j) 1) (E' := fun i j => (u⁻¹).1 (C i j ⊗ₜ 1))
    (fun i j => by rw [← r_mul_right u h_right hC, _root_.one_mul])
    (fun i j => by
      have h := congrArg (fun f => f (C i j ⊗ₜ[R] (1 : H))) u.mul_inv
      have h2 := (conv_corep hC isCorep_one u.1 (u⁻¹).1 i j () ()).symm.trans (h.trans (one_corep hC isCorep_one i j () ()))
      simp only [Fintype.sum_unique] at h2
      refine h2.trans ?_
      simp) i j

include h_left in
theorem r_antipode_left₁ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (S (C i p)) (D k m) * r (C p j) (D m l) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (fun x => r x (D k l)) (hC.antipode_mul i j)
  simp only [map_sum, LinearMap.sum_apply, r_mul_left u h_left hD] at h
  rw [h]
  split_ifs with h1 h2 h2 <;> simp_all [r_one_left u h_left hD]

include h_left in
theorem r_antipode_left₂ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D k m) * r (S (C p j)) (D m l) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (fun x => r x (D k l)) (hC.mul_antipode i j)
  simp only [map_sum, LinearMap.sum_apply, r_mul_left u h_left hD] at h
  rw [h]
  split_ifs with h1 h2 h2 <;> simp_all [r_one_left u h_left hD]

include h_left h_right hS in
/-- `r(S a, S b) = r(a, b)`. -/
theorem r_antipode_antipode (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    r (S (C i j)) (S (D k l)) = r (C i j) (D k l) := by
  have h : ∀ i j k l, ∑ p, ∑ m, r (S (C i p)) (D k m) * r (S (C p j)) (S (D m l)) =
      if i = j ∧ k = l then 1 else 0 := fun i j k l => by
    have h := congrArg (r (S (C i j))) (hD.mul_antipode k l)
    simp only [map_sum, r_mul_right u h_right (isCorep_antipode hS hC)] at h
    rw [Finset.sum_comm]
    simp only [mul_comm (r (S (C i _)) _)]
    rw [h]
    split_ifs with h1 h2 h2 <;> simp_all [r_one_right u h_right (isCorep_antipode hS hC), eq_comm]
  calc r (S (C i j)) (S (D k l)) =
      ∑ p, ∑ m, (if p = i ∧ m = k then r (S (C p j)) (S (D m l)) else 0) :=
        (sum_ite_and (fun p m => r (S (C p j)) (S (D m l))) i k).symm
    _ = ∑ p, ∑ m, ∑ a, ∑ b, (r (C i a) (D k b) * r (S (C a p)) (D b m)) * r (S (C p j)) (S (D m l)) := by
        refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
        simp only [← Finset.sum_mul]
        rw [r_antipode_left₂ u h_left hC hD]
        simp only [eq_comm (a := p), eq_comm (a := m), ite_mul, _root_.one_mul, zero_mul]
    _ = ∑ a, ∑ b, r (C i a) (D k b) * ∑ p, ∑ m, r (S (C a p)) (D b m) * r (S (C p j)) (S (D m l)) := by
        rw [sum_swap₂₂]; simp only [Finset.mul_sum, mul_assoc]
    _ = _ := by
        simp only [h, mul_ite, _root_.mul_one, mul_zero]
        exact sum_ite_and (fun a b => r (C i a) (D k b)) j l

include h_comm in
/-- Moving a coefficient of `C` past the antipode of a coefficient of `D`. -/
theorem exchange_antipode (hC : Corep (R := R) C) (hD : Corep (R := R) D) (b j : ι) (k c : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : H) =
      ∑ p, ∑ m, r (C b p) (D m c) • (S (D k m) * C p j : H) := by
  have h := fun k' l => r_comm u h_comm hC hD b j k' l
  have h1 : ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C b p) (D k' m) • (C p j * D m l : H)) * S (D l c) =
      ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C p j) (D m l) • (D k' m * C b p : H)) * S (D l c) := by
    simp only [h]
  have hL : ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C b p) (D k' m) • (C p j * D m l : H)) * S (D l c) =
      ∑ p, ∑ m, r (C b p) (D m c) • (S (D k m) * C p j : H) := by
    calc _ = ∑ p, ∑ k', ∑ m, r (C b p) (D k' m) • (S (D k k') * C p j * ∑ l, D m l * S (D l c) : H) := by
          simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, smul_mul_assoc, ← mul_assoc]
          rw [sum_ord₅]
      _ = _ := by
          simp only [hD.mul_antipode, mul_ite, _root_.mul_one, mul_zero, smul_ite, smul_zero, Finset.sum_ite_eq',
            Finset.mem_univ, ite_true]
  have hR : ∑ k', ∑ l, S (D k k') * (∑ p, ∑ m, r (C p j) (D m l) • (D k' m * C b p : H)) * S (D l c) =
      ∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : H) := by
    calc _ = ∑ p, ∑ l, ∑ m, r (C p j) (D m l) • ((∑ k', S (D k k') * D k' m) * (C b p * S (D l c)) : H) := by
          simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, smul_mul_assoc, ← mul_assoc]
          rw [sum_ord₆]
      _ = _ := by
          simp only [hD.antipode_mul, ite_mul, _root_.one_mul, zero_mul, smul_ite, smul_zero,
            Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  rw [← hL, ← hR, h1]

/-- `Σ_y S²(C_yz) S(C_ay) = δ_az`. -/
theorem antipode₂_mul_antipode (hC : Corep (R := R) C) (a z : ι) :
    ∑ y, S (S (C y z)) * S (C a y) = if a = z then 1 else 0 := by
  have h := congrArg S (hC.mul_antipode a z)
  simp only [map_sum, HopfAlgebra.antipode_mul_antidistrib] at h
  rw [h]; split_ifs <;> simp [HopfAlgebra.antipode_one]

include h_right in
theorem r_ite_right (hC : Corep (R := R) C) (P : Prop) [Decidable P] (i j : ι) :
    r (C i j) (if P then (1 : H) else 0) = if P ∧ i = j then 1 else 0 := by
  by_cases h : P <;> simp [h, r_one_right u h_right hC]

/-- Drinfeld's element `υ(a) = r(S²(a₁), a₂)` on a corepresentation. -/
noncomputable def ups (C : ι → ι → H) (i j : ι) : R := ∑ a, r (S (S (C i a))) (C a j)

/-- The convolution inverse `a ↦ r(a₁, S(a₂))` of `υ`. -/
noncomputable def ups' (C : ι → ι → H) (i j : ι) : R := ∑ a, r (C i a) (S (C a j))

include h_comm hS in
/-- `a₁ υ'(a₂) = υ'(a₁) S²(a₂)`. -/
theorem ups'_comm (hC : Corep (R := R) C) (i c : ι) :
    ∑ x, ups' u C x c • C i x = ∑ j, ups' u C i j • S (S (C j c)) := by
  have hS := isCorep_antipode hS hC
  have h : ∀ k, ups' u C i k • (1 : H) = ∑ p, ∑ m, ups' u C p m • (S (C m k) * C i p : H) := fun k => by
    calc ups' u C i k • (1 : H) = ∑ p, ∑ m, r (C i p) (S (C m k)) • (∑ j, C p j * S (C j m) : H) := by
          simp [hC.mul_antipode, ups', Finset.sum_smul]
      _ = ∑ j, ∑ p, ∑ m, r (C i p) (S (C m k)) • (C p j * S (C j m) : H) := by
          simp only [Finset.smul_sum]; exact sum_rot₃ _
      _ = ∑ j, ∑ p, ∑ m, r (C p j) (S (C j m)) • (S (C m k) * C i p : H) :=
          Finset.sum_congr rfl fun j _ => r_comm u h_comm hC hS i j k j
      _ = _ := by simp only [ups', Finset.sum_smul]; exact (sum_rot₃ _).symm
  calc _ = ∑ p, ∑ m, ups' u C p m • ((∑ k, S (S (C k c)) * S (C m k)) * C i p : H) := by
        simp [antipode₂_mul_antipode hC, ite_mul]
    _ = ∑ k, S (S (C k c)) * ∑ p, ∑ m, ups' u C p m • (S (C m k) * C i p : H) := by
        simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, mul_assoc]
        exact (sum_rot₃ _)
    _ = _ := by simp only [← h, mul_smul_comm, _root_.mul_one]

include h_right h_comm hS in
theorem ups'_mul_ups (hC : Corep (R := R) C) (i j : ι) : ∑ z, ups' u C i z * ups u C z j = (if i = j then 1 else 0 : R) := by
  calc _ = ∑ a, r (∑ z, ups' u C i z • S (S (C z a))) (C a j) := by
        simp only [ups, Finset.mul_sum, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
        exact Finset.sum_comm
    _ = ∑ y, r (C i y) (∑ a, S (C y a) * C a j) := by
        simp only [← ups'_comm u h_comm hS hC]
        simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, ups',
          r_mul_right u h_right hC, Finset.sum_mul]
        rw [sum_rot₃]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl
          fun _ _ => mul_comm _ _
    _ = _ := by
        simp only [hC.antipode_mul, r_ite_right u h_right hC]
        by_cases h : i = j <;> simp [h, ite_and]

include h_left h_right h_comm hS in
/-- Drinfeld's functional moves past a coefficient under `r(·, S(y))`. -/
theorem ups'_move (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i c : ι) (k l : κ) :
    ∑ x, ups' u C x c * r (C i x) (S (D k l)) = ∑ x, ups' u C i x * r (S (C x c)) (D k l) := by
  have h := congrArg (fun a => r a (S (D k l))) (ups'_comm u h_comm hS hC i c)
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul] at h
  rw [h]
  exact Finset.sum_congr rfl fun x _ => congrArg _
    (r_antipode_antipode u h_left h_right hS (C := fun i j => S (C j i)) (isCorep_antipode hS hC) hD c x k l)

include h_right h_comm hS in
/-- `r(a, S(b₁)) S(..)`: the two coefficients of `C` and `D` in the second argument change places. -/
theorem ups'_exchange (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (q l : κ) :
    ∑ x, ∑ z, ∑ w, r (S (D q z)) (C x w) * r (C i x) (S (C w j * D z l)) =
      ∑ z, ∑ w, r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * ups' u C p w := by
  have h : ∀ x, ∑ z, ∑ w, r (S (D q z)) (C x w) • S (C w j * D z l) =
      ∑ z, ∑ w, r (S (D z l)) (C w j) • S (D q z * C x w) := fun x => by
    simp only [HopfAlgebra.antipode_mul_antidistrib]
    exact exchange_antipode u h_comm (C := fun i j => S (D j i)) (D := C) (isCorep_antipode hS hD) hC l q x j
  calc _ = ∑ x, r (C i x) (∑ z, ∑ w, r (S (D q z)) (C x w) • S (C w j * D z l)) := by
        simp only [map_sum, map_smul, smul_eq_mul]
    _ = ∑ x, ∑ z, ∑ w, r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * r (C p x) (S (C x w)) :=
        Finset.sum_congr rfl fun x _ => by
          rw [h x]; simp only [map_sum, map_smul, smul_eq_mul, HopfAlgebra.antipode_mul_antidistrib, r_mul_right u h_right hC]
    _ = ∑ z, ∑ w, ∑ x, r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * r (C p x) (S (C x w)) :=
        (sum_rot₃ fun z w x => r (S (D z l)) (C w j) * ∑ p, r (C i p) (S (D q z)) * r (C p x) (S (C x w))).symm
    _ = _ := by
        refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ => ?_
        rw [← Finset.mul_sum, Finset.sum_comm]
        simp only [ups', Finset.mul_sum]

include h_left h_right h_comm hS in
/-- `υ'(a b) = υ'(a₁) υ'(b₁) r(S(a₂), b₂) r(S(b₃), a₃)`, on matrix coefficients. -/
theorem ups'_mul (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ups' u (fun x y : ι × κ => C x.1 y.1 * D x.2 y.2) (i, k) (j, l) =
      ∑ p, ∑ q, (ups' u C i p * ups' u D k q) * ∑ w, ∑ z, r (S (C p w)) (D q z) * r (S (D z l)) (C w j) := by
  have hE := isCorep_antipode hS hC
  have hF := isCorep_antipode hS hD
  have h1 : ∀ x y, r (C i x * D k y) (S (C x j * D y l)) =
      ∑ p, ∑ q, (∑ w, r (C i p) (S (C w j)) * r (D k q) (S (C x w))) *
        ∑ z, r (C p x) (S (D z l)) * r (D q y) (S (D y z)) := fun x y => by
    rw [HopfAlgebra.antipode_mul_antidistrib, r_mul_right u h_right (isCorep_mul hC hD) (i, k) (x, y), Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
    rw [r_mul_left u h_left hE _ _ j x, r_mul_left u h_left hF _ _ l y]
  have h2 : ∀ x z w, ∑ p, r (C i p) (S (C w j)) * r (C p x) (S (D z l)) = r (C i x) (S (C w j * D z l)) :=
    fun x z w => by rw [HopfAlgebra.antipode_mul_antidistrib, r_mul_right u h_right hC]
  calc _ = ∑ x, ∑ y, ∑ p, ∑ q, ∑ w, ∑ z, (r (C i p) (S (C w j)) * r (D k q) (S (C x w))) *
          (r (C p x) (S (D z l)) * r (D q y) (S (D y z))) := by
        simp only [← Finset.sum_mul_sum, ← h1]; rw [ups', Fintype.sum_prod_type]
    _ = ∑ x, ∑ z, ∑ w, ∑ p, ∑ q, ∑ y, (r (C i p) (S (C w j)) * r (D k q) (S (C x w))) *
          (r (C p x) (S (D z l)) * r (D q y) (S (D y z))) := sum_ups₁ _
    _ = ∑ x, ∑ z, ∑ w, ∑ p, (r (C i p) (S (C w j)) * r (C p x) (S (D z l))) *
          ∑ q, ups' u D q z * r (D k q) (S (C x w)) := by
        refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ =>
          Finset.sum_congr rfl fun p _ => ?_
        simp only [ups', Finset.mul_sum, Finset.sum_mul]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun y _ => by ring
    _ = ∑ x, ∑ z, ∑ w, ∑ p, ∑ q, (r (C i p) (S (C w j)) * r (C p x) (S (D z l))) *
          (ups' u D k q * r (S (D q z)) (C x w)) := by simp only [ups'_move u h_left h_right h_comm hS hD hC, Finset.mul_sum]
    _ = ∑ q, ∑ x, ∑ z, ∑ w, ∑ p, (r (C i p) (S (C w j)) * r (C p x) (S (D z l))) *
          (ups' u D k q * r (S (D q z)) (C x w)) := sum_ups₂ _
    _ = ∑ q, ups' u D k q * ∑ x, ∑ z, ∑ w, r (S (D q z)) (C x w) * r (C i x) (S (C w j * D z l)) := by
        simp only [← h2, Finset.mul_sum]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun z _ =>
          Finset.sum_congr rfl fun w _ => Finset.sum_congr rfl fun p _ => by ring
    _ = ∑ q, ∑ z, ∑ w, ∑ p, (ups' u C i p * ups' u D k q) * (r (S (C p w)) (D q z) * r (S (D z l)) (C w j)) := by
        simp only [ups'_exchange u h_right h_comm hS hC hD, mul_comm (r (C i _) _) (ups' u C _ _), ups'_move u h_left h_right h_comm hS hC hD, Finset.mul_sum]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ =>
          Finset.sum_congr rfl fun p _ => by ring
    _ = ∑ p, ∑ q, ∑ w, ∑ z, (ups' u C i p * ups' u D k q) * (r (S (C p w)) (D q z) * r (S (D z l)) (C w j)) :=
        sum_ups₃ _
    _ = _ := by simp only [Finset.mul_sum]

/-! ### The functionals -/

/-- `υ'(a) = r(a₁, S(a₂))`. -/
noncomputable def upsF' : Functional R H :=
  Convolution.of (u.1.lin ∘ₗ TensorProduct.map .id S ∘ₗ Coalgebra.comul)

/-- `υ(a) = r(S²(a₁), a₂)`. -/
noncomputable def upsF : Functional R H :=
  Convolution.of (u.1.lin ∘ₗ TensorProduct.map (S ∘ₗ S) .id ∘ₗ Coalgebra.comul)

/-- The functional of a character. -/
def charF (χ : H →ₐ[R] R) : Functional R H := Convolution.of χ.toLinearMap

theorem upsF'_corep (hC : Corep (R := R) C) (i j : ι) : upsF' u (C i j) = ups' u C i j := by
  change u.1.lin (TensorProduct.map .id S (Coalgebra.comul (R := R) (C i j))) = _
  rw [hC.coprod_eq, map_sum, map_sum]; rfl

theorem upsF_corep (hC : Corep (R := R) C) (i j : ι) : upsF u (C i j) = ups u C i j := by
  change u.1.lin (TensorProduct.map (S ∘ₗ S) .id (Coalgebra.comul (R := R) (C i j))) = _
  rw [hC.coprod_eq, map_sum, map_sum]; rfl

/-- The character `χ` gives the square of the antipode: `S²(a₁) χ(a₂) = χ(a₁) a₂`. -/
def GivesAntipodeSq (χ : H →ₐ[R] R) : Prop := ∀ a, S (S (actR (charF χ) a)) = actL (charF χ) a

/-- A character acts from the left by an algebra map. -/
theorem actL_char_mul (χ : H →ₐ[R] R) (a b : H) :
    actL (charF χ) (a * b) = actL (charF χ) a * actL (charF χ) b :=
  map_mul (((Algebra.TensorProduct.lid R H).toAlgHom.comp (Algebra.TensorProduct.map χ (AlgHom.id R H))).comp
    (Bialgebra.comulAlgHom R H)) a b

/-- A character acts from the right by an algebra map. -/
theorem actR_char_mul (χ : H →ₐ[R] R) (a b : H) :
    actR (charF χ) (a * b) = actR (charF χ) a * actR (charF χ) b :=
  map_mul (((Algebra.TensorProduct.rid R R H).toAlgHom.comp (Algebra.TensorProduct.map (AlgHom.id R H) χ)).comp
    (Bialgebra.comulAlgHom R H)) a b

theorem actL_char_one (χ : H →ₐ[R] R) : actL (charF χ) (1 : H) = 1 :=
  map_one (((Algebra.TensorProduct.lid R H).toAlgHom.comp (Algebra.TensorProduct.map χ (AlgHom.id R H))).comp
    (Bialgebra.comulAlgHom R H))

theorem actR_char_one (χ : H →ₐ[R] R) : actR (charF χ) (1 : H) = 1 :=
  map_one (((Algebra.TensorProduct.rid R R H).toAlgHom.comp (Algebra.TensorProduct.map (AlgHom.id R H) χ)).comp
    (Bialgebra.comulAlgHom R H))

/-- It is enough to check the rule on the coefficients of one corepresentation that generates the algebra. -/
theorem givesAntipodeSq_of_adjoin (χ : H →ₐ[R] R) {n : ℕ} {C : Fin n → Fin n → H} (hC : Corep (R := R) C)
    (hs : Algebra.adjoin R (Set.range fun p : Fin n × Fin n => C p.1 p.2) = ⊤)
    (h : ∀ i j, ∑ x, χ (C x j) • S (S (C i x)) = ∑ x, χ (C i x) • C x j) : GivesAntipodeSq χ := by
  intro a
  have ha : a ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => C p.1 p.2) := hs ▸ Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨⟨i, j⟩, rfl⟩ := hx
    rw [actL_corep hC, actR_corep hC]
    simp only [map_sum, map_smul]
    exact h i j
  | algebraMap c =>
    rw [Algebra.algebraMap_eq_smul_one]
    simp only [map_smul, actR_char_one, actL_char_one, HopfAlgebra.antipode_one]
  | add a b _ _ ha hb => simp only [map_add, ha, hb]
  | mul a b _ _ ha hb =>
    simp only [actR_char_mul, actL_char_mul, HopfAlgebra.antipode_mul_antidistrib, ha, hb]

variable (hH : CoefficientsSpan R H) (χ : H →ₐ[R] R)
  (hχ : GivesAntipodeSq χ)

include hχ in
theorem chi_corep (hC : Corep (R := R) C) (i j : ι) : ∑ x, χ (C x j) • S (S (C i x)) = ∑ x, χ (C i x) • C x j := by
  have h := hχ (C i j)
  rw [actL_corep hC, actR_corep hC] at h
  simp only [map_sum, map_smul] at h
  exact h

include h_comm hS hH hχ in
/-- `υ' * χ` is central. -/
theorem central (a : H) : actL (upsF' u * charF χ) a = actR (upsF' u * charF χ) a := by
  refine LinearMap.congr_fun (f := actL _) (g := actR _) (ext_corep hH fun n C hC i j => ?_) a
  refine (actL_corep hC _ i j).trans (Eq.trans ?_ (actR_corep hC _ i j).symm)
  simp only [conv_corep₁ hC, upsF'_corep u hC]
  change ∑ x, (∑ p, ups' u C i p * χ (C p x)) • C x j = ∑ x, (∑ p, ups' u C x p * χ (C p j)) • C i x
  calc _ = ∑ p, ups' u C i p • ∑ x, χ (C p x) • C x j := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]; exact Finset.sum_comm
    _ = ∑ p, ups' u C i p • ∑ x, χ (C x j) • S (S (C p x)) := by simp only [chi_corep χ hχ hC]
    _ = ∑ x, χ (C x j) • ∑ p, ups' u C i p • S (S (C p x)) := by
        simp only [Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]; simp only [mul_comm]
    _ = ∑ x, χ (C x j) • ∑ p, ups' u C p x • C i p :=
        Finset.sum_congr rfl fun x _ => congrArg _ (ups'_comm u h_comm hS hC i x).symm
    _ = _ := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]; simp only [mul_comm]

/-- A character, as a unit: its inverse is the character `χ ∘ S`. -/
noncomputable def chiUnit : (Functional R H)ˣ where
  val := charF χ
  inv := Convolution.of (χ.toLinearMap ∘ₗ S)
  val_inv := functional_ext hH fun n C hC i j => by
    rw [conv_corep₁ hC, one_corep₁ hC]
    change ∑ p, χ (C i p) * χ (S (C p j)) = _
    simp only [← map_mul]
    rw [← map_sum, hC.mul_antipode]; split_ifs <;> simp
  inv_val := functional_ext hH fun n C hC i j => by
    rw [conv_corep₁ hC, one_corep₁ hC]
    change ∑ p, χ (S (C i p)) * χ (C p j) = _
    simp only [← map_mul]
    rw [← map_sum, hC.antipode_mul]; split_ifs <;> simp

include h_right h_comm hS hH in
theorem upsF'_mul_upsF : upsF' u * upsF u = 1 := functional_ext hH fun n C hC i j => by
  rw [conv_corep₁ hC, one_corep₁ hC]
  simp only [upsF'_corep u hC, upsF_corep u hC]
  exact ups'_mul_ups u h_right h_comm hS hC i j

include h_right h_comm hS in
theorem tUnit_aux : upsF' u * charF χ * ((chiUnit hH χ).inv * upsF u) = 1 := by
  have h : charF χ * (chiUnit hH χ).inv = 1 := (chiUnit hH χ).val_inv
  calc _ = upsF' u * (charF χ * (chiUnit hH χ).inv) * upsF u := by simp only [mul_assoc]
    _ = 1 := by rw [h, _root_.mul_one, upsF'_mul_upsF u h_right h_comm hS hH]

/-- `υ' * χ`, as a unit. -/
noncomputable def tUnit : (Functional R H)ˣ where
  val := upsF' u * charF χ
  inv := (chiUnit hH χ).inv * upsF u
  val_inv := tUnit_aux u h_right h_comm hS hH χ
  inv_val := by
    have h : ∀ v : Functional R H, v * (upsF' u * charF χ) = (upsF' u * charF χ) * v :=
      fun v => Convolution.ext fun x => by
        rw [mul_eq_actR, ← central u h_comm hS hH χ hχ, ← mul_eq_actL]
    exact (h _).trans (tUnit_aux u h_right h_comm hS hH χ)

/-- `υ'`, as a unit. -/
noncomputable def upsUnit : (Functional R H)ˣ := tUnit u h_right h_comm hS hH χ hχ * (chiUnit hH χ)⁻¹

theorem upsUnit_val : (upsUnit u h_right h_comm hS hH χ hχ).1 = upsF' u := by
  have h : charF χ * (chiUnit hH χ).inv = 1 := (chiUnit hH χ).val_inv
  change upsF' u * charF χ * (chiUnit hH χ).inv = _
  rw [mul_assoc, h, _root_.mul_one]

include h_left hH in
/-- The inverse of the form is `r(S x, y)`. -/
theorem inv_apply (x y : H) : (u⁻¹).1 (x ⊗ₜ y) = r (S x) y := by
  have h : u.1 * Convolution.of (u.1.lin ∘ₗ TensorProduct.map S LinearMap.id) = 1 :=
    functional_ext₂ hH fun n C hC n' D hD i j k l => by
      rw [conv_corep hC hD, one_corep hC hD]; exact r_antipode_left₂ u h_left hC hD i j k l
  rw [Units.inv_eq_of_mul_eq_one_right h]; rfl

include h_left h_right h_comm hS hH in
theorem pull_mul_ups : pull (mulHom R H) (upsF' u) = pull (dropR R H H) (upsF' u) * pull (dropL R H H) (upsF' u) *
    ((u⁻¹).1 * pull (swap R H H) (u⁻¹).1) := functional_ext₂ hH fun n C hC n' D hD i j k l => by
  rw [conv_corep hC hD]
  simp only [drop_corep hC hD, conv_corep hC hD, upsF'_corep u hC, upsF'_corep u hD]
  refine (upsF'_corep u (isCorep_mul hC hD) (i, k) (j, l)).trans
    ((ups'_mul u h_left h_right h_comm hS hC hD i j k l).trans ?_)
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => congrArg _ ?_
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  exact congrArg₂ (· * ·) (inv_apply u h_left hH _ _).symm (inv_apply u h_left hH _ _).symm

include hH in
theorem pull_mul_chi : pull (mulHom R H) (charF χ) = pull (dropR R H H) (charF χ) * pull (dropL R H H) (charF χ) :=
  functional_ext₂ hH fun n C hC n' D hD i j k l => by
    rw [drop_corep hC hD]; exact map_mul χ _ _

include h_comm hH in
theorem r_chi : u.1 * pull (mulHom R H) (charF χ) = pull (mulHom R H) (charF χ) * u.1 :=
  functional_ext₂ hH fun n C hC n' D hD i j k l => by
    have h := congrArg χ (r_comm u h_comm hC hD i j k l)
    rw [conv_corep hC hD, conv_corep hC hD]
    simp only [map_sum, map_smul, smul_eq_mul] at h
    refine h.trans (Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_)
    refine (mul_comm _ _).trans (congrArg (· * r (C p j) (D m l)) ?_)
    exact (map_mul χ (D k m) (C i p)).trans ((mul_comm _ _).trans (map_mul χ (C i p) (D k m)).symm)

theorem swap_chi : pull (swap R H H) (pull (mulHom R H) (charF χ)) = pull (mulHom R H) (charF χ) :=
  Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' fun a b =>
    (map_mul χ b a).trans ((mul_comm _ _).trans (map_mul χ a b).symm)))

include h_left in
theorem pullUnits_mul_tUnit : pullUnits (mulHom R H) (tUnit u h_right h_comm hS hH χ hχ) =
    pullUnits (dropR R H H) (tUnit u h_right h_comm hS hH χ hχ) *
      pullUnits (dropL R H H) (tUnit u h_right h_comm hS hH χ hχ) * (pullUnits (swap R H H) u * u)⁻¹ := by
  have ht : tUnit u h_right h_comm hS hH χ hχ = upsUnit u h_right h_comm hS hH χ hχ * chiUnit hH χ :=
    (inv_mul_cancel_right _ _).symm
  have h1 : pullUnits (mulHom R H) (upsUnit u h_right h_comm hS hH χ hχ) =
      pullUnits (dropR R H H) (upsUnit u h_right h_comm hS hH χ hχ) *
      pullUnits (dropL R H H) (upsUnit u h_right h_comm hS hH χ hχ) * (u⁻¹ * (pullUnits (swap R H H) u)⁻¹) := Units.ext <| by
    have h := pull_mul_ups u h_left h_right h_comm hS hH
    rw [← upsUnit_val u h_right h_comm hS hH χ hχ] at h
    exact h
  have h2 : pullUnits (mulHom R H) (chiUnit hH χ) = pullUnits (dropR R H H) (chiUnit hH χ) *
      pullUnits (dropL R H H) (chiUnit hH χ) := Units.ext (pull_mul_chi hH χ)
  have h3 : u * pullUnits (mulHom R H) (chiUnit hH χ) = pullUnits (mulHom R H) (chiUnit hH χ) * u :=
    Units.ext (r_chi u h_comm hH χ)
  have h4 : pullUnits (swap R H H) (pullUnits (mulHom R H) (chiUnit hH χ)) = pullUnits (mulHom R H) (chiUnit hH χ) :=
    Units.ext (swap_chi χ)
  have h5 := congrArg (pullUnits (swap R H H)) h3
  rw [map_mul, map_mul, h4] at h5
  have h6 := pullUnits_drop_commute (chiUnit hH χ) (upsUnit u h_right h_comm hS hH χ hχ)
  rw [ht, map_mul, map_mul, map_mul, h1]
  generalize pullUnits (mulHom R H) (chiUnit hH χ) = X at *
  generalize pullUnits (swap R H H) u = r' at *
  generalize pullUnits (dropR R H H) (upsUnit u h_right h_comm hS hH χ hχ) = a at *
  generalize pullUnits (dropL R H H) (upsUnit u h_right h_comm hS hH χ hχ) = b at *
  subst h2
  generalize pullUnits (dropR R H H) (chiUnit hH χ) = c at *
  generalize pullUnits (dropL R H H) (chiUnit hH χ) = d at *
  have h7 : u⁻¹ * r'⁻¹ * (c * d) = c * d * (u⁻¹ * r'⁻¹) := by
    rw [mul_assoc, (Commute.inv_left h5 : r'⁻¹ * (c * d) = _), ← mul_assoc,
      (Commute.inv_left h3 : u⁻¹ * (c * d) = _), mul_assoc]
  calc _ = a * b * (u⁻¹ * r'⁻¹ * (c * d)) := by rw [mul_assoc]
    _ = a * (b * c) * d * (u⁻¹ * r'⁻¹) := by rw [h7]; simp only [mul_assoc]
    _ = _ := by rw [← h6, mul_inv_rev]; simp only [mul_assoc]

/-- **A character that gives the square of the antipode makes the comodules balanced.** -/
noncomputable def balancing : Balancing (Quasitriangular.ofBialgebra u h_left h_right h_comm) :=
  Balancing.ofInv _ (tUnit u h_right h_comm hS hH χ hχ) (central u h_comm hS hH χ hχ) (by
    refine (conv_corep₁ isCorep_one (upsF' u) (charF χ) () ()).trans ?_
    refine (Fintype.sum_unique _).trans ((congrArg (· * χ 1) (upsF'_corep u isCorep_one () ())).trans ?_)
    change (∑ _a : Unit, r 1 (S 1)) * χ 1 = 1
    rw [HopfAlgebra.antipode_one, map_one χ, _root_.mul_one, Fintype.sum_unique]
    exact (r_one_left u h_left isCorep_one () ()).trans (ite_eq_left rfl))
    (pullUnits_mul_tUnit u h_left h_right h_comm hS hH χ hχ)

/-- The functional of the twist is `θ(a) = χ(S(a₁)) r(S²(a₂), a₃)`. -/
theorem balancing_θ : (balancing u h_left h_right h_comm hS hH χ hχ).θ.1 = (chiUnit hH χ).inv * upsF u := rfl

theorem balancing_θ_corep (hC : Corep (R := R) C) (i j : ι) :
    (balancing u h_left h_right h_comm hS hH χ hχ).θ.1 (C i j) = ∑ p, χ (S (C i p)) * ups u C p j := by
  rw [balancing_θ, conv_corep₁ hC]
  exact Finset.sum_congr rfl fun p _ => congrArg _ (upsF_corep u hC p j)

end Form

end DualQuasiBialgebra.CharacterBalancing
