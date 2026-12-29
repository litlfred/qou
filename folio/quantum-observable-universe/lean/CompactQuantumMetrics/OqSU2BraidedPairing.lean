import CompactQuantumMetrics.OqSU2FrameCoaction
import CompactQuantumMetrics.OqSU2PeterWeylPerfect

set_option backward.isDefEq.respectTransparency false

/-!
# The Haar pairing of the braided product is nondegenerate

For a normalised bi-invariant functional `h` one has `h(a ·̲ b) = h(W(a) b)` with `W(a) = υ'(a₂) r(a₄, a₁) a₃`
and `υ'(a) = r(a₁, S(a₂))` (`haar_bmul`). `W` is injective, so `a ↦ h(a ·̲ −)` is injective as soon as
`a ↦ h(a −)` is, which holds when every `qⁿ − 1` is a unit (`haar_bmul_nondegenerate`).
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

theorem sum_pair₁ {α β γ δ₁ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁]
    (F : α → β → γ → δ₁ → M) :
    ∑ p, ∑ m, ∑ a, ∑ b, F p m a b =
      ∑ b, ∑ p, ∑ a, ∑ m, F p m a b := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2, x.1, x.2.2.1, x.2.1),
    fun x => (x.2.1, x.2.2.2, x.2.2.1, x.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

theorem sum_pair₂ {α β γ δ₁ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁]
    (F : α → β → γ → δ₁ → M) :
    ∑ x, ∑ l, ∑ y, ∑ m, F x l y m =
      ∑ y, ∑ m, ∑ x, ∑ l, F x l y m := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
    fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s
local notation "r" => rF s
local notation "S" => aS s

/-- `a ↦ f(a₃, a₁) a₂`. -/
noncomputable def mid (f : A →ₗ[R] A →ₗ[R] R) : A →ₗ[R] A :=
  (TensorProduct.rid R A).toLinearMap ∘ₗ TensorProduct.map .id (TensorProduct.lift f.flip) ∘ₗ
    (TensorProduct.leftComm R A A A).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul ∘ₗ Coalgebra.comul

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem mid_corep (hC : Corep C) (f : A →ₗ[R] A →ₗ[R] R) (i j : ι) :
    mid s f (C i j) = ∑ x, ∑ l, f (C l j) (C i x) • C x l := by
  rw [mid, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, comul_corep hC]
  simp only [map_sum, TensorProduct.map_tmul, comul_corep hC, TensorProduct.tmul_sum]
  rfl

theorem mid_mid (hC : Corep C) (i j : ι) : mid s ((rF s).compl₂ (aS s)) (mid s (rF s) (C i j)) = C i j := by
  have h : ∀ y m, ∑ x, ∑ l, r (C l j) (C i x) * r (C m l) (S (C x y)) = if i = y ∧ m = j then 1 else 0 := fun y m => by
    have h1 : ∀ x, ∑ l, r (C l j) (C i x) * r (C m l) (S (C x y)) = r (C m j) (C i x * S (C x y)) := fun x => by
      simp only [mul_comm (r (C _ j) _)]
      exact (r_mul_right hC m j (C i x) (S (C x y))).symm
    simp only [h1, ← map_sum, mul_antipode_corep hC]
    have h2 : r (C m j) 1 = if m = j then 1 else 0 := (rForm_one_right s _).trans (hC.counit_eq m j)
    by_cases h3 : i = y <;> simp [h3, h2]
  simp only [mid_corep hC, map_sum, map_smul, Finset.smul_sum, smul_smul, LinearMap.compl₂_apply]
  refine (sum_pair₂ fun x l y m => (r (C l j) (C i x) * r (C m l) (S (C x y))) • C y m).trans ?_
  simp only [← Finset.sum_smul, h]
  simp [ite_and]

end Coefficients

theorem mid_mid_apply (a : SU2 s) : mid s ((rF s).compl₂ (aS s)) (mid s (rF s) a) = a :=
  LinearMap.congr_fun (f := mid s ((rF s).compl₂ (aS s)) ∘ₗ mid s (rF s)) (g := .id)
    (ext_corep' fun _ _ hC i j => mid_mid hC i j) a

/-- The linear map `W` with `h(a ·̲ b) = h(W(a) b)`. -/
noncomputable def untw : A →ₗ[R] A := actL (upsF' s) ∘ₗ mid s (rF s)

theorem untw_injective : Function.Injective (untw s) := by
  have h1 : ∀ a, actL (upsUnit s)⁻¹.1 (actL (upsF' s) a) = a := fun a => by
    rw [← upsUnit_val, ← actL_mul, ← Units.val_mul, mul_inv_cancel]; exact LinearMap.congr_fun actL_one a
  refine Function.LeftInverse.injective (g := mid s ((rF s).compl₂ (aS s)) ∘ actL (upsUnit s)⁻¹.1) fun a => ?_
  change mid s _ (actL (upsUnit s)⁻¹.1 (actL (upsF' s) (mid s (rF s) a))) = a
  rw [h1, mid_mid_apply]

section Haar

variable {s} {h : SU2 s →ₗ[R] R} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

/-- Left invariance for every corepresentation. -/
theorem haar_left_corep (hh : IsHaar s h) (hC : Corep C) (i j : ι) : ∑ k, h (C k j) • C i k = h (C i j) • (1 : SU2 s) := by
  refine Eq.trans ?_ (haar_left_law hh (C i j))
  change _ = (TensorProduct.rid R A).toLinearMap (TensorProduct.map .id h (Coalgebra.comul (R := R) (C i j)))
  rw [comul_corep hC, map_sum, map_sum]; rfl

/-- `h(a b₂) b₁ = S(a₁) h(a₂ b)`. -/
theorem haar_shift (hh : IsHaar s h) (hC : Corep C) (hD : Corep D) (c p : ι) (m l : κ) :
    ∑ b, h (C c p * D b l) • D m b = ∑ a, h (C a p * D m l) • S (C c a) := by
  have h1 : ∀ a, ∑ a', ∑ b, h (C a' p * D b l) • (C a a' * D m b : SU2 s) = h (C a p * D m l) • (1 : SU2 s) := fun a =>
    (Fintype.sum_prod_type _).symm.trans (haar_left_corep hh (isCorep_mul hC hD) (a, m) (p, l))
  calc _ = ∑ a', ∑ b, h (C a' p * D b l) • ((∑ a, S (C c a) * C a a') * D m b : SU2 s) := by
        simp [antipode_mul_corep hC, ite_mul]
    _ = ∑ a, S (C c a) * ∑ a', ∑ b, h (C a' p * D b l) • (C a a' * D m b : SU2 s) := by
        simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, mul_assoc]
        exact sum_rot₃ _
    _ = _ := by simp only [h1, mul_smul_comm, _root_.mul_one]

theorem haar_bmul_corep (hh : IsHaar s h) (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    h (mulL s (C i j ⊗ₜ D k l)) = h (untw s (C i j) * D k l) := by
  have h1 : ∀ p m, ∑ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) = ∑ a', ups' (s := s) C i a' * h (C a' p * D m l) :=
    fun p m => by
      have h2 : ∀ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) = ∑ a', h (C a' p * D m l) * r (C i a) (S (C a a')) :=
        fun a => by
          have h3 := congrArg (r (C i a)) (haar_shift hh hC hD a p m l)
          simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h3
      simp only [h2]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun a' _ => ?_
      rw [← Finset.mul_sum, mul_comm]; rfl
  have h4 : ∀ p a', ∑ m, r (C p j) (S (D k m)) * h (C a' p * D m l) =
      ∑ c, h (C c p * D k l) * r (C p j) (S (S (C a' c))) := fun p a' => by
    have h3 := congrArg (fun x => r (C p j) (S x)) (haar_shift hh hC hD a' p k l)
    simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h3
  have h5 : ∀ p c, ∑ a', ups' (s := s) C i a' * r (C p j) (S (S (C a' c))) = ∑ x, ups' (s := s) C x c * r (C p j) (C i x) :=
    fun p c => by
      have h3 := congrArg (r (C p j)) (ups'_comm hC i c)
      simp only [map_sum, map_smul, smul_eq_mul] at h3
      exact h3.symm
  have hL : h (mulL s (C i j ⊗ₜ D k l)) = ∑ p, ∑ m, r (C p j) (S (D k m)) * ∑ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) := by
    refine (congrArg h (bmul_tmul_corep hC hD i j k l)).trans ?_
    simp only [map_sum, map_smul, smul_eq_mul, Finset.mul_sum, mul_assoc]; rfl
  have hR : h (untw s (C i j) * D k l) = ∑ x, ∑ p, r (C p j) (C i x) * ∑ c, ups' (s := s) C x c * h (C c p * D k l) := by
    rw [untw, LinearMap.comp_apply, mid_corep hC]
    simp only [map_sum, map_smul, actL_corep hC, upsF'_corep hC, Finset.sum_mul, smul_mul_assoc, smul_eq_mul]
  rw [hL, hR]
  simp only [h1]
  calc _ = ∑ p, ∑ a', ups' (s := s) C i a' * ∑ m, r (C p j) (S (D k m)) * h (C a' p * D m l) := by
        refine Finset.sum_congr rfl fun p _ => ?_
        simp only [Finset.mul_sum]; rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ p, ∑ c, h (C c p * D k l) * ∑ a', ups' (s := s) C i a' * r (C p j) (S (S (C a' c))) := by
        refine Finset.sum_congr rfl fun p _ => ?_
        simp only [h4, Finset.mul_sum]; rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = _ := by
        simp only [h5, Finset.mul_sum]
        refine (sum_rot₃ _).trans (Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun p _ =>
          Finset.sum_congr rfl fun c _ => by ring)

/-- **The Haar functional of a braided product.** -/
theorem haar_bmul (hh : IsHaar s h) (a b : SU2 s) : h (mulL s (a ⊗ₜ b)) = h (untw s a * b) :=
  LinearMap.congr_fun (f := h ∘ₗ mulL s) (g := h ∘ₗ LinearMap.mul' R A ∘ₗ TensorProduct.map (untw s) .id)
    (linear_ext₂ fun _ _ hC _ _ hD i j k l => haar_bmul_corep hh hC hD i j k l) (a ⊗ₜ b)

end Haar

end QOU.AlgebraicSubstrate.OqSU2.Transmutation

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

variable {R : Type*} [CommRing R] (q : Rˣ) (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1))

include hq in
/-- Every element lies in a Peter–Weyl piece. -/
theorem exists_mem_spinTrunc (a : OqSU2 R q) : ∃ N, a ∈ spinTrunc (K := R) q N := by
  refine ⟨((spinBasis q hq).repr a).support.sup (fun x => x.1) + 1, ?_⟩
  have key := (spinBasis q hq).linearCombination_repr a
  rw [Finsupp.linearCombination_apply] at key
  refine (congrArg (· ∈ spinTrunc (K := R) q _) key).mp (Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ ?_)
  rw [spinBasis_apply]
  exact spinCoeff_mem_spinTrunc q (Nat.lt_succ_of_le (Finset.le_sup (f := fun x : SpinIdx => x.1) hx))
    (Nat.lt_succ_iff.1 x.2.1.2) (Nat.lt_succ_iff.1 x.2.2.2)

include hq in
/-- The Haar pairing of `O_q(SU(2))` is nondegenerate. -/
theorem haarState_nondegenerate {a : OqSU2 R q} (ha : ∀ b, haarState q (a * b) = 0) : a = 0 := by
  obtain ⟨N, hN⟩ := exists_mem_spinTrunc q hq a
  have h := (truncPairing_bijective q hq N).1 (a₁ := ⟨a, hN⟩) (a₂ := 0) (by
    rw [map_zero]; exact LinearMap.ext fun b => ha b)
  exact congrArg Subtype.val h

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

variable {R : Type*} [CommRing R] (s : Rˣ)

/-- **The Haar pairing of the braided product is nondegenerate.** -/
theorem haar_bmul_nondegenerate (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) {a : SU2 s}
    (ha : ∀ b : SU2 s, haarState (s ^ 2) (mulL s (a ⊗ₜ b)) = 0) : a = 0 := by
  refine untw_injective s (Eq.trans ?_ (map_zero _).symm)
  refine SpinCorep.haarState_nondegenerate (s ^ 2) hq fun b => ?_
  exact (haar_bmul (isHaar_haarState hq) a b).symm.trans (ha b)

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
