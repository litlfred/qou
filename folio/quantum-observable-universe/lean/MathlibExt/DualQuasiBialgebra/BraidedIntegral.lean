import MathlibExt.DualQuasiBialgebra.BraidedHopfObject

/-!
# The integral of a Hopf algebra, on the braided Hopf algebra

Let `H` be a Hopf algebra with a crossing, and `h` a linear functional that is invariant on both sides
(`Integral h`). Nothing is asked of `h(1)`.

* `integralC`: `h` is a map of comodules from `A`, which is `H` with the adjoint coaction, to the unit object;
  `integralC_left`, `integralC_right`: it is an invariant integral of the Hopf object `A`.
* `integral_bmul`: for the braided product, `h(a · b) = h(W(a) b)` with an injective linear map `W` (`untw`).
* `detects_bmul`: so if `h(a b) = 0` for every `b` only for `a = 0`, the same holds for the braided product.

The proofs are those of `CompactQuantumMetrics.OqSU2BraidedHaar` and `CompactQuantumMetrics.OqSU2BraidedPairing` for
degree two.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct DualQuasiBialgebra DualQuasiBialgebra.CharacterBalancing CategoryTheory MonoidalCategory

namespace HopfTransmutation

universe u
variable {R H : Type u} [CommRing R] [Ring H] [HopfAlgebra R H]

/-- A linear functional that is invariant on both sides: `a₁ h(a₂) = h(a) 1 = h(a₁) a₂`. -/
structure Integral (h : H →ₗ[R] R) : Prop where
  left : ∀ a, TensorProduct.rid R H (TensorProduct.map .id h (Coalgebra.comul (R := R) a)) = h a • (1 : H)
  right : ∀ a, TensorProduct.lid R H (TensorProduct.map h .id (Coalgebra.comul (R := R) a)) = h a • (1 : H)

/-- `h` detects every element: if `h(a b) = 0` for every `b`, then `a = 0`. -/
def Detects (h : H →ₗ[R] R) : Prop := ∀ a, (∀ b, h (a * b) = 0) → a = 0

theorem rid_corep {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H} (hC : Corep (R := R) C) (f : H →ₗ[R] R)
    (i j : ι) : TensorProduct.rid R H (TensorProduct.map .id f (Coalgebra.comul (R := R) (C i j))) =
      ∑ k, f (C k j) • C i k := by
  change (TensorProduct.rid R H).toLinearMap _ = _
  rw [hC.coprod_eq, map_sum, map_sum]; rfl

theorem lid_corep {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H} (hC : Corep (R := R) C) (f : H →ₗ[R] R)
    (i j : ι) : TensorProduct.lid R H (TensorProduct.map f .id (Coalgebra.comul (R := R) (C i j))) =
      ∑ k, f (C i k) • C k j := by
  change (TensorProduct.lid R H).toLinearMap _ = _
  rw [hC.coprod_eq, map_sum, map_sum]; rfl

theorem Integral.left_corep {h : H →ₗ[R] R} (hh : Integral h) {ι : Type*} [Fintype ι] [DecidableEq ι]
    {C : ι → ι → H} (hC : Corep (R := R) C) (i j : ι) : ∑ k, h (C k j) • C i k = h (C i j) • (1 : H) :=
  (rid_corep hC h i j).symm.trans (hh.left _)

theorem Integral.right_corep {h : H →ₗ[R] R} (hh : Integral h) {ι : Type*} [Fintype ι] [DecidableEq ι]
    {C : ι → ι → H} (hC : Corep (R := R) C) (i j : ι) : ∑ k, h (C i k) • C k j = h (C i j) • (1 : H) :=
  (lid_corep hC h i j).symm.trans (hh.right _)

local notation "S" => HopfAlgebra.antipode R (A := H)
local notation "adH" => ad (R := R) (H := H)

section Integral

variable (s : Crossing R H) {h : H →ₗ[R] R} (hh : Integral h)

include s hh in
theorem integral_ad (a : H) : TensorProduct.lid R H (TensorProduct.map h .id (adH a)) = h a • (1 : H) := by
  refine LinearMap.congr_fun (f := (TensorProduct.lid R H).toLinearMap ∘ₗ TensorProduct.map h .id ∘ₗ adH)
    (g := LinearMap.toSpanSingleton R H 1 ∘ₗ h) (ext_corep s.span fun n C hC i j => ?_) a
  have h1 := congrArg S (hh.left_corep hC i j)
  simp only [map_sum, map_smul, HopfAlgebra.antipode_one] at h1
  simp only [LinearMap.comp_apply, ad_corep hC, map_sum, TensorProduct.map_tmul, LinearMap.id_apply,
    LinearEquiv.coe_coe, TensorProduct.lid_tmul, LinearMap.toSpanSingleton_apply, ← mul_smul_comm, ← Finset.mul_sum,
    hh.right_corep hC]
  simpa using h1

include s hh in
theorem integral_colinear (a : H) : h a ⊗ₜ[R] (1 : H) = TensorProduct.map h .id (adH a) := by
  have h1 := integral_ad s hh a
  rw [← LinearEquiv.eq_symm_apply, TensorProduct.lid_symm_apply] at h1
  rw [h1, TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]

/-- The integral, as a map of comodules from the aether to the unit object. -/
noncomputable def integralC : aObj s ⟶ 𝟙_ (Comod (ofBialgebra R H)) :=
  Comod.homMk h (LinearMap.ext fun a => integral_colinear s hh a)

/-- It is invariant on the left. -/
theorem integralC_left : ComonObj.comul (X := aObj s) ≫ aObj s ◁ integralC s hh ≫ (ρ_ (aObj s)).hom =
    integralC s hh ≫ MonObj.one (X := aObj s) := Comod.Hom.ext (LinearMap.ext fun a => hh.left a)

/-- It is invariant on the right. -/
theorem integralC_right : ComonObj.comul (X := aObj s) ≫ integralC s hh ▷ aObj s ≫ (λ_ (aObj s)).hom =
    integralC s hh ≫ MonObj.one (X := aObj s) := Comod.Hom.ext (LinearMap.ext fun a => hh.right a)

end Integral

/-! ### The braided product -/

theorem sum_pair₁ {α β γ δ₁ M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁]
    (F : α → β → γ → δ₁ → M) : ∑ x, ∑ l, ∑ y, ∑ m, F x l y m = ∑ y, ∑ m, ∑ x, ∑ l, F x l y m := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
    fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

/-- `a ↦ f(a₃, a₁) a₂`. -/
noncomputable def mid (f : H →ₗ[R] H →ₗ[R] R) : H →ₗ[R] H :=
  (TensorProduct.rid R H).toLinearMap ∘ₗ TensorProduct.map .id (TensorProduct.lift f.flip) ∘ₗ
    (TensorProduct.leftComm R H H H).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul ∘ₗ Coalgebra.comul

variable {s : Crossing R H} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → H} {D : κ → κ → H}

local notation "r" => Crossing.r s

theorem mid_corep (hC : Corep (R := R) C) (f : H →ₗ[R] H →ₗ[R] R) (i j : ι) :
    mid f (C i j) = ∑ x, ∑ l, f (C l j) (C i x) • C x l := by
  rw [mid, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, hC.coprod_eq]
  simp only [map_sum, TensorProduct.map_tmul, hC.coprod_eq, TensorProduct.tmul_sum]
  rfl

theorem mid_mid (hC : Corep (R := R) C) (i j : ι) : mid ((r).compl₂ S) (mid r (C i j)) = C i j := by
  have h : ∀ y m, ∑ x, ∑ l, r (C l j) (C i x) * r (C m l) (S (C x y)) = if i = y ∧ m = j then 1 else 0 := fun y m => by
    have h1 : ∀ x, ∑ l, r (C l j) (C i x) * r (C m l) (S (C x y)) = r (C m j) (C i x * S (C x y)) := fun x => by
      simp only [mul_comm (r (C _ j) _)]
      exact (r_mul_right hC m j (C i x) (S (C x y))).symm
    simp only [h1, ← map_sum, hC.mul_antipode]
    exact r_ite_right hC (i = y) m j
  simp only [mid_corep hC, map_sum, map_smul, Finset.smul_sum, smul_smul, LinearMap.compl₂_apply]
  refine (sum_pair₁ fun x l y m => (r (C l j) (C i x) * r (C m l) (S (C x y))) • C y m).trans ?_
  simp only [← Finset.sum_smul, h]
  simp [ite_and]

variable (s) in
/-- The linear map `W` with `h(a · b) = h(W(a) b)` for the braided product. -/
noncomputable def untw : H →ₗ[R] H := actL (upsF' s.u) ∘ₗ mid r

theorem actL_corep' (hC : Corep (R := R) C) (f : Functional R H) (i j : ι) : actL f (C i j) = ∑ k, f (C i k) • C k j :=
  lid_corep hC f.lin i j

theorem untw_injective : Function.Injective (untw s) := by
  have h1 : ∀ a, actL (upsF s.u) (actL (upsF' s.u) a) = a := LinearMap.congr_fun
    (f := actL (upsF s.u) ∘ₗ actL (upsF' s.u)) (g := .id) (ext_corep s.span fun n C hC i j => by
      change actL (upsF s.u) (actL (upsF' s.u) (C i j)) = C i j
      simp only [actL_corep' hC, map_sum, map_smul, Finset.smul_sum, smul_smul, upsF'_corep s.u hC, upsF_corep s.u hC]
      rw [Finset.sum_comm]
      simp only [← Finset.sum_smul, ups'_mul_ups hC, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ,
        ite_true])
  have h2 : ∀ a, mid ((r).compl₂ S) (mid r a) = a := LinearMap.congr_fun
    (f := mid ((r).compl₂ S) ∘ₗ mid r) (g := .id) (ext_corep s.span fun _ _ hC i j => mid_mid hC i j)
  refine Function.LeftInverse.injective (g := mid ((r).compl₂ S) ∘ actL (upsF s.u)) fun a => ?_
  change mid _ (actL (upsF s.u) (actL (upsF' s.u) (mid r a))) = a
  rw [h1, h2]

variable {h : H →ₗ[R] R}

/-- `h(a b₂) b₁ = S(a₁) h(a₂ b)`. -/
theorem integral_shift (hh : Integral h) (hC : Corep (R := R) C) (hD : Corep (R := R) D) (c p : ι) (m l : κ) :
    ∑ b, h (C c p * D b l) • D m b = ∑ a, h (C a p * D m l) • S (C c a) := by
  have h1 : ∀ a, ∑ a', ∑ b, h (C a' p * D b l) • (C a a' * D m b : H) = h (C a p * D m l) • (1 : H) := fun a =>
    (Fintype.sum_prod_type _).symm.trans (hh.left_corep (isCorep_mul hC hD) (a, m) (p, l))
  calc _ = ∑ a', ∑ b, h (C a' p * D b l) • ((∑ a, S (C c a) * C a a') * D m b : H) := by
        simp [hC.antipode_mul, ite_mul]
    _ = ∑ a, S (C c a) * ∑ a', ∑ b, h (C a' p * D b l) • (C a a' * D m b : H) := by
        simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, mul_assoc]
        exact sum_rot₃ _
    _ = _ := by simp only [h1, mul_smul_comm, _root_.mul_one]

theorem integral_bmul_corep (hh : Integral h) (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    h (bmul s (C i j ⊗ₜ D k l)) = h (untw s (C i j) * D k l) := by
  have h1 : ∀ p m, ∑ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) = ∑ a', ups' s.u C i a' * h (C a' p * D m l) :=
    fun p m => by
      have h2 : ∀ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) = ∑ a', h (C a' p * D m l) * r (C i a) (S (C a a')) :=
        fun a => by
          have h3 := congrArg (r (C i a)) (integral_shift hh hC hD a p m l)
          simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h3
      simp only [h2]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun a' _ => ?_
      rw [← Finset.mul_sum, mul_comm]; rfl
  have h4 : ∀ p a', ∑ m, r (C p j) (S (D k m)) * h (C a' p * D m l) =
      ∑ c, h (C c p * D k l) * r (C p j) (S (S (C a' c))) := fun p a' => by
    have h3 := congrArg (fun x => r (C p j) (S x)) (integral_shift hh hC hD a' p k l)
    simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h3
  have h5 : ∀ p c, ∑ a', ups' s.u C i a' * r (C p j) (S (S (C a' c))) = ∑ x, ups' s.u C x c * r (C p j) (C i x) :=
    fun p c => by
      have h3 := congrArg (r (C p j)) (ups'_comm (s := s) hC i c)
      simp only [map_sum, map_smul, smul_eq_mul] at h3
      exact h3.symm
  have hL : h (bmul s (C i j ⊗ₜ D k l)) = ∑ p, ∑ m, r (C p j) (S (D k m)) * ∑ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) := by
    refine (congrArg h (bmul_tmul_corep hC hD i j k l)).trans ?_
    simp only [map_sum, map_smul, smul_eq_mul, Finset.mul_sum, mul_assoc]
  have hR : h (untw s (C i j) * D k l) = ∑ x, ∑ p, r (C p j) (C i x) * ∑ c, ups' s.u C x c * h (C c p * D k l) := by
    rw [untw, LinearMap.comp_apply, mid_corep hC]
    simp only [map_sum, map_smul, actL_corep' hC, upsF'_corep s.u hC, Finset.sum_mul, smul_mul_assoc, smul_eq_mul]
  rw [hL, hR]
  simp only [h1]
  calc _ = ∑ p, ∑ a', ups' s.u C i a' * ∑ m, r (C p j) (S (D k m)) * h (C a' p * D m l) := by
        refine Finset.sum_congr rfl fun p _ => ?_
        simp only [Finset.mul_sum]; rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ p, ∑ c, h (C c p * D k l) * ∑ a', ups' s.u C i a' * r (C p j) (S (S (C a' c))) := by
        refine Finset.sum_congr rfl fun p _ => ?_
        simp only [h4, Finset.mul_sum]; rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = _ := by
        simp only [h5, Finset.mul_sum]
        refine (sum_rot₃ _).trans (Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun p _ =>
          Finset.sum_congr rfl fun c _ => by ring)

variable (s) in
/-- **The integral of a braided product.** -/
theorem integral_bmul (hh : Integral h) (a b : H) : h (bmul s (a ⊗ₜ b)) = h (untw s a * b) :=
  LinearMap.congr_fun (ext_corep s.span
    (f := h ∘ₗ bmul s ∘ₗ (TensorProduct.mk R H H).flip b)
    (g := h ∘ₗ (LinearMap.mul R H).flip b ∘ₗ untw s) fun _ C hC i j =>
      LinearMap.congr_fun (ext_corep s.span (f := h ∘ₗ bmul s ∘ₗ TensorProduct.mk R H H (C i j))
        (g := h ∘ₗ LinearMap.mul R H (untw s (C i j))) fun _ _ hD k l => integral_bmul_corep hh hC hD i j k l) b) a

variable (s) in
/-- **An integral that detects every element for the product of `H` also does so for the braided product.** -/
theorem detects_bmul (hh : Integral h) (hd : Detects h) (a : H) (ha : ∀ b, h (bmul s (a ⊗ₜ b)) = 0) : a = 0 :=
  untw_injective (s := s) ((hd _ fun b => (integral_bmul s hh a b).symm.trans (ha b)).trans (map_zero _).symm)

end HopfTransmutation
