import HeckeTemperleyLieb.TLTypeDModules
import HeckeTemperleyLieb.TLVertexBraiding
import MathlibExt.CategoryTheory.Monoidal.InvariantPairing

/-!
# Which modules over the algebra of type `D` are dual to each other

Let `m = k / 2` be even and `B = V_0 ⊕ V_k` the algebra of type `D`. Two modules live on the object `V_m`. A
pairing of modules is invariant when `B` can be moved from one factor to the other past the braiding.

`pairings_D`: let `M`, `N` be modules on `V_m` with no morphisms from `M` to `N`.

* If `4 ∣ m`, every pairing of `M` with itself is invariant and no nonzero pairing of `M` with `N` is: both
  modules are self-dual.
* If `m ≡ 2 mod 4`, every pairing of `M` with `N` is invariant and no nonzero pairing of `M` with itself is: the
  two modules are dual to each other.

`duals_D` states this for perfect pairings, and `modules_D_dual` adds it to the list of modules `modules_D`.

The sign that decides is `(ι q)^(2m(m+1)) = (-1)^(m/2)`, the ratio of the braidings of `V_m` with itself on the
channels `V_k` and `V_0`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §7
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLExceptional QOU.HeckeTemperleyLieb.TLTypeD SeparableAlgebra LinPresheafCat
open _root_.MathlibExt.InvariantPairing

section Sum

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C] [Linear K C] {I : Type*} [Fintype I]
  {V : I → C} {X Z : C} {n : I → ℕ}

/-- Morphisms out of a sum agree when they agree on the summands. -/
theorem ext_isSumOf (h : IsSumOf V X n) {f f' : X ⟶ Z} (hf : ∀ l, 0 < n l → ∀ i : V l ⟶ X, i ≫ f = i ≫ f') :
    f = f' := by
  obtain ⟨i, r, -, hs⟩ := h
  rw [← Category.id_comp f, ← Category.id_comp f', ← hs]
  simp only [Preadditive.sum_comp, Category.assoc]
  exact sum_congr rfl fun l _ => sum_congr rfl fun a _ => by rw [hf l (by have := a.2; omega)]

/-- The same after tensoring with an object on the left. -/
theorem ext_isSumOf_whisker [MonoidalCategory C] [MonoidalPreadditive C] (J : C) (h : IsSumOf V X n)
    {f f' : J ⊗ X ⟶ Z} (hf : ∀ l, 0 < n l → ∀ i : V l ⟶ X, J ◁ i ≫ f = J ◁ i ≫ f') : f = f' := by
  obtain ⟨i, r, -, hs⟩ := h
  rw [← Category.id_comp f, ← Category.id_comp f', ← MonoidalCategory.whiskerLeft_id, ← hs]
  simp only [whiskerLeft_sum, MonoidalCategory.whiskerLeft_comp, Preadditive.sum_comp,
    Category.assoc]
  exact sum_congr rfl fun l _ => sum_congr rfl fun a _ => by rw [hf l (by have := a.2; omega)]

end Sum

section Unit

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [MonoidalCategory C] [Preadditive C] [Linear K C]
  [MonoidalPreadditive C] [MonoidalLinear K C] {A : C} [MonObj A]

open MonObj in
/-- When `A` has only scalar endomorphisms as a module, every element of `A` is a multiple of the unit. -/
theorem exists_smul_unit (h : ∀ f : Mod_.regular A ⟶ Mod_.regular A, ∃ c : K, f = c • 𝟙 _) (x : 𝟙_ C ⟶ A) :
    ∃ c : K, x = c • η[A] := by
  have h1 : act (Mod_.regular A) = μ[A] := rfl
  let f : A ⟶ A := (ρ_ A).inv ≫ A ◁ x ≫ μ[A]
  have h2 : μ[A] ≫ f = A ◁ f ≫ μ[A] := by
    simp only [f, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc, MonObj.mul_assoc]
    simp
  obtain ⟨c, hc⟩ := h (homMk (M := Mod_.regular A) (N := Mod_.regular A) f h2)
  refine ⟨c, ?_⟩
  have h3 : f = c • 𝟙 A := congrArg Mod_.Hom.hom hc
  have h4 : η[A] ≫ f = x := by
    simp only [f]
    rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc, MonObj.one_mul]
    rw [← unitors_inv_equal]; simp
  rw [← h4, h3, Linear.comp_smul, Category.comp_id]

end Unit

section Eigen

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {m : ℕ}
  (hm : 2 ≤ m) (he : m % 2 = 0) (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
  (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (2 * m + 2) = 0)
  (hz : (-q ^ 2) ^ (2 * m + 2) = -1) (hℓ : IsUnit (2 * (((2 * m : ℕ) : K) + 2)))
include hm he hq hδ hι h0 hz hℓ

/-- The object `V_l`. -/
local notation "𝒱" => fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)

/-- The braiding of `V_m` with itself on the channel `V_0`. -/
theorem braiding_ev (ev : 𝒱 ⟨m, by omega⟩ ⊗ 𝒱 ⟨m, by omega⟩ ⟶ 𝟙_ (TLMonObj T hε)) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (ι * q) ^ (m * (m + 2)) • ((β_ (𝒱 ⟨m, by omega⟩) (𝒱 ⟨m, by omega⟩)).hom ≫ ev) = ev := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨m, by omega⟩ ⟨m, by omega⟩
  refine ext_isSumOf hS fun l hl i => ?_
  have h1 : (l : ℕ) % 2 = 0 := by
    unfold fusionN at hl
    split_ifs at hl with h
    · obtain ⟨-, -, -, -, h⟩ := h
      dsimp only at h
      omega
    · omega
  rcases Nat.eq_zero_or_pos (l : ℕ) with hl0 | hl0
  · obtain rfl : l = 0 := Fin.ext hl0
    have h2 := braiding_channel (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (m := 0) (i := m) (by omega) (by omega)
      (by omega) (by omega) i
    rw [Nat.sub_zero, Even.neg_one_pow (Nat.even_iff.2 he)] at h2
    simp only [mul_zero, zero_mul, pow_zero, _root_.mul_one, one_smul] at h2
    rw [Linear.comp_smul, ← Category.assoc, ← Linear.smul_comp]
    exact congrArg (· ≫ ev) h2
  · have h2 : ∀ f : 𝒱 l ⟶ 𝟙_ (TLMonObj T hε), f = 0 := fun f =>
      obj_hom_zero (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (i := l) (j := 0) (by omega) (by omega) (by omega) f
    rw [h2 (i ≫ ev), h2 (i ≫ _)]

/-- The braiding of `V_m` with itself on the channel `V_{2m}`. -/
theorem braiding_top [Nontrivial K]
    (φ : 𝒱 ⟨2 * m, by omega⟩ ⊗ (𝒱 ⟨m, by omega⟩ ⊗ 𝒱 ⟨m, by omega⟩) ⟶ 𝟙_ (TLMonObj T hε)) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (ι * q) ^ (m * (m + 2)) • (𝒱 ⟨2 * m, by omega⟩ ◁ (β_ (𝒱 ⟨m, by omega⟩) (𝒱 ⟨m, by omega⟩)).hom ≫ φ) =
      (ι * q) ^ (2 * m * (m + 1)) • φ := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := (selfDual (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (i := 2 * m) le_rfl).some
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨m, by omega⟩ ⟨m, by omega⟩
  have hT : 2 * m < 2 * m + 1 := by omega
  refine ext_isSumOf_whisker _ hS fun l _ i => ?_
  rcases Nat.lt_or_ge (l : ℕ) (2 * m) with hl | hl
  · have h2 : ∀ f : 𝒱 ⟨2 * m, by omega⟩ ⊗ 𝒱 l ⟶ 𝟙_ (TLMonObj T hε), f = 0 := fun f =>
      pairing_eq_zero (T := T) hε hg hq hδ hι h0 hz hℓ (i := 2 * m) (j := l) le_rfl (by omega) (by omega) f
    rw [h2 (_ ◁ i ≫ _), h2 (_ ◁ i ≫ _)]
  · obtain rfl : l = ⟨2 * m, hT⟩ := Fin.ext (by have := l.2; dsimp only; omega)
    have h2 := braiding_channel (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (m := m) (i := m) (by omega) (by omega)
      le_rfl (by omega) i
    rw [Nat.sub_self, pow_zero, _root_.one_mul] at h2
    rw [Linear.comp_smul, Linear.comp_smul, ← MonoidalCategory.whiskerLeft_comp_assoc, ← Linear.smul_comp,
      ← Linear.smul_comp, ← MonoidalLinear.whiskerLeft_smul, ← MonoidalLinear.whiskerLeft_smul]
    exact congrArg (fun f => 𝒱 ⟨2 * m, by omega⟩ ◁ f ≫ φ) h2

omit hm hδ h0 hℓ hq in
/-- The sign. -/
theorem sign_D : (ι * q) ^ (2 * m * (m + 1)) = (-1) ^ (m / 2) := by
  obtain ⟨n, rfl⟩ : ∃ n, m = 2 * n := ⟨m / 2, by omega⟩
  rw [show 2 * (2 * n) * (2 * n + 1) = 2 * ((2 * (2 * n) + 2) * n) by ring, pow_mul, pow_mul,
    show (ι * q) ^ 2 = -q ^ 2 by rw [mul_pow, hι]; ring, hz, Nat.mul_div_cancel_left _ (by omega)]

omit h0 hℓ in
/-- The double braiding of `V_{2m}` with `V_m` is trivial. -/
theorem monodromy_top (g : 𝒱 ⟨2 * m, by omega⟩ ⊗ 𝒱 ⟨m, by omega⟩ ≅ 𝒱 ⟨m, by omega⟩) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (β_ (𝒱 ⟨2 * m, by omega⟩) (𝒱 ⟨m, by omega⟩)).hom ≫
      (β_ (𝒱 ⟨m, by omega⟩) (𝒱 ⟨2 * m, by omega⟩)).hom = 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have h1 : BalancedCategory.twist (𝒱 ⟨2 * m, by omega⟩) = 𝟙 _ := by
    have h := twist_obj (T := T) (hε := hε) hq hδ hι hg (2 * m) le_rfl
    rw [show ι ^ (2 * m * (2 * m)) * q ^ (2 * m * (2 * m + 2)) = 1 by
      have h2 := θval_flip (q := q) he hι hz (c := 0) (Nat.zero_le m)
      rw [Nat.sub_zero, Nat.sub_zero, Even.neg_one_pow (Nat.even_iff.2 he)] at h2
      simpa [θval] using h2, one_smul] at h
    exact h
  have h2 : BalancedCategory.twist (𝒱 ⟨m, by omega⟩) = θval ι q m • 𝟙 _ :=
    twist_obj (T := T) (hε := hε) hq hδ hι hg m (by omega)
  have h3 : BalancedCategory.twist (𝒱 ⟨2 * m, by omega⟩ ⊗ 𝒱 ⟨m, by omega⟩) = θval ι q m • 𝟙 _ := by
    rw [← cancel_mono g.hom, BalancedCategory.twist_naturality, h2, Linear.comp_smul, Linear.smul_comp,
      Category.comp_id, Category.id_comp]
  rw [BalancedCategory.twist_tensor, h1, h2, id_tensorHom, MonoidalLinear.whiskerLeft_smul,
    MonoidalCategory.whiskerLeft_id, Linear.comp_smul, Linear.comp_smul, Category.comp_id] at h3
  exact ((isUnit_θval hι hq m).smul_left_cancel).1 h3

/-- **Pairings of the modules on `V_m`.** Let `M` and `N` be modules over `B = V_0 ⊕ V_{2m}` on the object `V_m`,
with no morphisms from `M` to `N`. If `4 ∣ m`, all pairings of `M` with itself are invariant and only the zero
pairing of `M` with `N` is. If `m ≡ 2 mod 4`, all pairings of `M` with `N` are invariant and only the zero pairing
of `M` with itself is. -/
theorem pairings_D {B : TLMonObj T hε} [MonObj B]
    (hB : IsSumOf 𝒱 B fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 2 * m then 1 else 0)
    (hB1 : ∀ f : Mod_.regular B ⟶ Mod_.regular B, ∃ c : K, f = c • 𝟙 _) {M N : Mod_ (TLMonObj T hε) B}
    (hM : IsSumOf 𝒱 M.X fun l => if (l : ℕ) = m then 1 else 0)
    (hN : IsSumOf 𝒱 N.X fun l => if (l : ℕ) = m then 1 else 0) (hMN : ∀ f : M ⟶ N, f = 0) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (m % 4 = 0 → (∀ p, Invariant M M p) ∧ ∀ p, Invariant M N p → p = 0) ∧
      (m % 4 = 2 → (∀ p, Invariant M N p) ∧ ∀ p, Invariant M M p → p = 0) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  rcases subsingleton_or_nontrivial K with hK | hK
  · have hz : ∀ {X Y : TLMonObj T hε} (f g : X ⟶ Y), f = g := fun f g => by
      rw [← one_smul K f, ← one_smul K g, Subsingleton.elim (1 : K) 0, zero_smul, zero_smul]
    exact ⟨fun _ => ⟨fun _ => hz _ _, fun _ _ => hz _ _⟩, fun _ => ⟨fun _ => hz _ _, fun _ _ => hz _ _⟩⟩
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hF := isModularFamily (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ
  have hm' : m < 2 * m + 1 := by omega
  have hT : 2 * m < 2 * m + 1 := by omega
  let W := 𝒱 ⟨m, hm'⟩
  let J := 𝒱 ⟨2 * m, hT⟩
  letI E : ExactPairing W W := (selfDual (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (i := m) (by omega)).some
  have hW : Function.Bijective fun x : K => x • 𝟙 W := hF.simple ⟨m, hm'⟩
  have hm1 : ∀ l : Fin (2 * m + 1), (l : ℕ) = m ↔ l = ⟨m, hm'⟩ := fun l =>
    ⟨fun h => Fin.ext h, fun h => congrArg Fin.val h⟩
  obtain ⟨e⟩ : Nonempty (M.X ≅ W) := iso_of_isSumOf (V := 𝒱) (l := ⟨m, hm'⟩) (by simpa only [hm1] using hM)
  obtain ⟨e'⟩ : Nonempty (N.X ≅ W) := iso_of_isSumOf (V := 𝒱) (l := ⟨m, hm'⟩) (by simpa only [hm1] using hN)
  obtain ⟨g⟩ : Nonempty (J ⊗ W ≅ W) := by
    have h := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨2 * m, hT⟩ ⟨m, hm'⟩
    refine iso_of_isSumOf (V := 𝒱) (l := ⟨m, hm'⟩) ?_
    rwa [show (fun l : Fin (2 * m + 1) => fusionN (2 * m) (2 * m) m l) = fun l => if l = ⟨m, hm'⟩ then 1 else 0 from
      funext fun l => by
        rw [← if_congr (hm1 l) rfl rfl]
        have := l.2
        unfold fusionN
        split_ifs <;> omega] at h
  have hJ : ∀ f : J ⊗ J ⟶ J, f = 0 := fun f => by
    refine ext_isSumOf (isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨2 * m, hT⟩ ⟨2 * m, hT⟩)
      fun l hl i => ?_
    have h1 : (l : ℕ) ≠ 2 * m := by
      unfold fusionN at hl
      split_ifs at hl with h
      · obtain ⟨-, -, -, h, -⟩ := h
        dsimp only at h
        omega
      · omega
    have h2 : ∀ f : 𝒱 l ⟶ J, f = 0 := fun f =>
      obj_hom_zero (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (i := l) (j := 2 * m) (by omega) le_rfl h1 f
    rw [h2 (i ≫ f), h2 (i ≫ 0)]
  obtain ⟨u, hA⟩ : ∃ u : J ⟶ B, ∃ (s : B ⟶ 𝟙_ _) (r : B ⟶ J), s ≫ MonObj.one + r ≫ u = 𝟙 B := by
    obtain ⟨i, r, -, hs⟩ := hB
    have a0 : Fin (if ((0 : Fin (2 * m + 1)) : ℕ) = 0 ∨ ((0 : Fin (2 * m + 1)) : ℕ) = 2 * m then 1 else 0) :=
      ⟨0, by simp⟩
    have a1 : Fin (if 2 * m = 0 ∨ 2 * m = 2 * m then 1 else 0) := ⟨0, by simp⟩
    obtain ⟨c, hc⟩ := exists_smul_unit hB1 (i 0 a0)
    let r0 : B ⟶ 𝟙_ (TLMonObj T hε) := r 0 a0
    refine ⟨i ⟨2 * m, hT⟩ a1, c • r0, r ⟨2 * m, hT⟩ a1, ?_⟩
    have h1 : (c • r0) ≫ MonObj.one = r 0 a0 ≫ i 0 a0 := by
      rw [Linear.smul_comp, ← Linear.comp_smul]
      exact congrArg (r 0 a0 ≫ ·) hc.symm
    rw [h1, ← hs, Finset.sum_eq_add (0 : Fin (2 * m + 1)) ⟨2 * m, hT⟩ (fun h => by
        have := congrArg Fin.val h; simp at this; omega) (fun l _ hl => ?_)
      (fun h => absurd (Finset.mem_univ _) h) (fun h => absurd (Finset.mem_univ _) h)]
    · haveI : Subsingleton (Fin (if ((0 : Fin (2 * m + 1)) : ℕ) = 0 ∨ ((0 : Fin (2 * m + 1)) : ℕ) = 2 * m
          then 1 else 0)) := by rw [if_pos (Or.inl (Fin.val_zero _))]; infer_instance
      haveI : Subsingleton (Fin (if 2 * m = 0 ∨ 2 * m = 2 * m then 1 else 0)) := by
        rw [if_pos (Or.inr rfl)]; infer_instance
      exact (congrArg₂ (· + ·) (Fintype.sum_subsingleton (fun a => r 0 a ≫ i 0 a) a0)
        (Fintype.sum_subsingleton (fun a => r ⟨2 * m, hT⟩ a ≫ i ⟨2 * m, hT⟩ a) a1)).symm
    · haveI : IsEmpty (Fin (if (l : ℕ) = 0 ∨ (l : ℕ) = 2 * m then 1 else 0)) := by
        rw [if_neg (fun h => h.elim (fun h => hl.1 (Fin.ext h)) fun h => hl.2 (Fin.ext h))]; infer_instance
      exact Fintype.sum_empty _
  obtain ⟨v, hv⟩ := ((isUnit_of_mul_eq_one ι (-ι) (by linear_combination -hι)).mul hq).pow (m * (m + 2))
  have hv1 : (v : K) * ((v⁻¹ : Kˣ) : K) = 1 := v.mul_inv
  have hv2 : ((v⁻¹ : Kˣ) : K) * (v : K) = 1 := v.inv_mul
  let ev : W ⊗ W ⟶ 𝟙_ (TLMonObj T hε) := ε_ W W
  have hs : (β_ J W).hom ▷ W ≫ (α_ W J W).hom ≫ W ◁ g.hom ≫ ev = ((-1 : K) ^ (m / 2)) • g.hom ▷ W ≫ ev := by
    have b1 : (v : K) • ((β_ W W).hom ≫ ev) = ev := by
      rw [hv]; exact braiding_ev hm he hg hq hδ hι h0 hz hℓ ev
    have b2 : (v : K) • (J ◁ (β_ W W).hom ≫ (α_ J W W).inv ≫ g.hom ▷ W ≫ ev) =
        ((-1 : K) ^ (m / 2)) • (α_ J W W).inv ≫ g.hom ▷ W ≫ ev := by
      rw [hv, ← sign_D he hι hz]
      exact braiding_top hm he hg hq hδ hι h0 hz hℓ ((α_ J W W).inv ≫ g.hom ▷ W ≫ ev)
    have h1 := slide g.hom ev (r := ((v⁻¹ : Kˣ) : K)) (r' := v) (t := ((v⁻¹ : Kˣ) : K) * (-1) ^ (m / 2)) hv1
      (by conv_rhs => rw [← b1, smul_smul, hv2, one_smul])
      (by rw [mul_smul, ← b2, smul_smul, hv2, one_smul])
      (monodromy_top hm he hg hq hδ hι hz g)
    rwa [← mul_assoc, hv1, _root_.one_mul] at h1
  have hall : ∀ f : W ⊗ W ⟶ 𝟙_ (TLMonObj T hε), ∃ y : K, f = y • ev :=
    LinPresheafAlgebra.exists_smul_ev fun f => (hW.2 f).imp fun _ h => h.symm
  have hev : ∀ y : K, y • ev = 0 → y = 0 := fun y hy => hW.1 (by
    have h1 : W ◁ η_ W W ⊗≫ (y • ε_ W W) ▷ W = 0 := by
      rw [show y • ε_ W W = 0 from hy]; simp [monoidalComp]
    have h2 : W ◁ η_ W W ⊗≫ (y • ε_ W W) ▷ W = y • ((ρ_ W).hom ≫ (λ_ W).inv) := by
      simp only [monoidalComp, MonoidalLinear.smul_whiskerRight, Linear.comp_smul]
      congr 1
      simp
    have h3 := congrArg (fun f => (ρ_ W).inv ≫ f ≫ (λ_ W).hom) (h2.symm.trans h1)
    simpa using h3)
  obtain ⟨a, ha⟩ := exists_acts (u := u) hW g M e
  obtain ⟨a', ha'⟩ := exists_acts (u := u) hW g N e'
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [Even.neg_one_pow (Nat.even_iff.2 (by omega)), one_smul] at hs
    exact self_dual hA hW hJ hs hev hall ha ha' hMN
  · rw [Odd.neg_one_pow (Nat.odd_iff.2 (by omega))] at hs
    exact dual_pair hA hW hJ hs hev hall ha ha' hMN

/-- **Duality of the two modules on `V_m`.** Let `M` and `N` be modules over `B = V_0 ⊕ V_{2m}` on the object
`V_m`, with no morphisms between them. If `4 ∣ m`, each is its own dual; if `m ≡ 2 mod 4`, they are dual to each
other. When the ring is not zero, these are the only dualities among them. -/
theorem duals_D {B : TLMonObj T hε} [MonObj B]
    (hB : IsSumOf 𝒱 B fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 2 * m then 1 else 0)
    (hB1 : ∀ f : Mod_.regular B ⟶ Mod_.regular B, ∃ c : K, f = c • 𝟙 _) {M N : Mod_ (TLMonObj T hε) B}
    (hM : IsSumOf 𝒱 M.X fun l => if (l : ℕ) = m then 1 else 0)
    (hN : IsSumOf 𝒱 N.X fun l => if (l : ℕ) = m then 1 else 0) (hMN : ∀ f : M ⟶ N, f = 0)
    (hNM : ∀ f : N ⟶ M, f = 0) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (m % 4 = 0 → (IsDual M M ∧ IsDual N N) ∧ (Nontrivial K → ¬ IsDual M N ∧ ¬ IsDual N M)) ∧
      (m % 4 = 2 → (IsDual M N ∧ IsDual N M) ∧ (Nontrivial K → ¬ IsDual M M ∧ ¬ IsDual N N)) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  have hm' : m < 2 * m + 1 := by omega
  have hm1 : ∀ l : Fin (2 * m + 1), (l : ℕ) = m ↔ l = ⟨m, hm'⟩ := fun l =>
    ⟨fun h => Fin.ext h, fun h => congrArg Fin.val h⟩
  have key : ∀ {P : Mod_ (TLMonObj T hε) B}, IsSumOf 𝒱 P.X (fun l => if (l : ℕ) = m then 1 else 0) →
      Nonempty (P.X ≅ 𝒱 ⟨m, hm'⟩) := fun h =>
    iso_of_isSumOf (V := 𝒱) (l := ⟨m, hm'⟩) (by simpa only [hm1] using h)
  obtain ⟨e⟩ := key hM
  obtain ⟨e'⟩ := key hN
  have hE : Nonempty (ExactPairing (𝒱 ⟨m, hm'⟩) (𝒱 ⟨m, hm'⟩)) := by
    rcases subsingleton_or_nontrivial K with hK | hK
    · have hz : ∀ {X Y : TLMonObj T hε} (f g : X ⟶ Y), f = g := fun f g => by
        rw [← one_smul K f, ← one_smul K g, Subsingleton.elim (1 : K) 0, zero_smul, zero_smul]
      exact ⟨⟨0, 0, hz _ _, hz _ _⟩⟩
    · exact selfDual (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ (i := m) (by omega)
  obtain ⟨E⟩ := hE
  have hne : Nontrivial K → ∀ {P : Mod_ (TLMonObj T hε) B}, (P.X ≅ 𝒱 ⟨m, hm'⟩) → 𝟙 P.X ≠ 0 := fun hK P f h => by
    letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
    have hF := isModularFamily (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ
    refine one_ne_zero (α := K) ((hF.simple ⟨m, hm'⟩).1 ?_)
    show (1 : K) • 𝟙 _ = (0 : K) • 𝟙 _
    rw [one_smul, zero_smul, ← f.inv_hom_id, ← Category.id_comp f.hom, h, Limits.zero_comp, Limits.comp_zero]
  have h1 := pairings_D hm he hg hq hδ hι h0 hz hℓ hB hB1 hM hN hMN
  have h2 := pairings_D hm he hg hq hδ hι h0 hz hℓ hB hB1 hN hM hNM
  refine ⟨fun h => ⟨⟨⟨exactPairingCongr e e, (h1.1 h).1 _⟩, ⟨exactPairingCongr e' e', (h2.1 h).1 _⟩⟩, fun hK =>
      ⟨fun ⟨E, hE⟩ => hne hK e' (id_eq_zero E ((h1.1 h).2 _ hE)),
        fun ⟨E, hE⟩ => hne hK e (id_eq_zero E ((h2.1 h).2 _ hE))⟩⟩,
    fun h => ⟨⟨⟨exactPairingCongr e' e, (h1.2 h).1 _⟩, ⟨exactPairingCongr e e', (h2.2 h).1 _⟩⟩, fun hK =>
      ⟨fun ⟨E, hE⟩ => hne hK e (id_eq_zero E ((h1.2 h).2 _ hE)),
        fun ⟨E, hE⟩ => hne hK e' (id_eq_zero E ((h2.2 h).2 _ hE))⟩⟩⟩

/-- **The modules over the algebra of type `D`, with the duality of the split pair.** The algebra and the modules
are those of `modules_D`; the last part says which of the two modules `M m`, `M (m+1)` on `V_m` are dual. -/
theorem modules_D_dual (T : MarkovTower δ ε) (hε : δ * ε = 1) (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B) (M : Fin (m + 2) → Mod_ (TLMonObj T hε) B),
      (IsSumOf (fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)) B
        (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 2 * m then 1 else 0) ∧
      IsCommMonObj B ∧ Separable B ∧ Nonempty (M 0 ≅ Mod_.regular B) ∧
      (∀ c : Fin (m + 2), (c : ℕ) < m → (c : ℕ) % 2 = 0 →
        IsSumOf (fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)) (M c).X
          fun l => if (l : ℕ) = c ∨ (l : ℕ) + c = 2 * m then 1 else 0) ∧
      (∀ c : Fin (m + 2), m ≤ (c : ℕ) →
        IsSumOf (fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)) (M c).X
          fun l => if (l : ℕ) = m then 1 else 0) ∧
      IsModuleList K M fun c => (c : ℕ) % 2 = 0 ∨ (c : ℕ) = m + 1) ∧
      ∀ c d : Fin (m + 2), m ≤ (c : ℕ) → m ≤ (d : ℕ) → c ≠ d →
        (m % 4 = 0 → IsDual (M c) (M c) ∧ (Nontrivial K → ¬ IsDual (M c) (M d))) ∧
          (m % 4 = 2 → IsDual (M c) (M d) ∧ (Nontrivial K → ¬ IsDual (M c) (M c))) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨B, hB, M, h⟩ := modules_D T hε hm he hg hq hδ hι h0 hz hℓ
  refine ⟨B, hB, M, h, fun c d hc hd hcd => ?_⟩
  obtain ⟨hs, -, -, ⟨i⟩, -, hend, hL⟩ := h
  have hB1 : ∀ f : Mod_.regular B ⟶ Mod_.regular B, ∃ c : K, f = c • 𝟙 _ := fun f => by
    obtain ⟨x, hx⟩ := (hL.end_scalar 0).2 (i.hom ≫ f ≫ i.inv)
    refine ⟨x, ?_⟩
    have h1 : f = i.inv ≫ (i.hom ≫ f ≫ i.inv) ≫ i.hom := by simp
    rw [h1, ← hx, Linear.smul_comp, Linear.comp_smul, Category.id_comp, i.inv_hom_id]
  have h1 := duals_D hm he hg hq hδ hι h0 hz hℓ hs hB1 (hend c hc) (hend d hd) (hL.hom_eq_zero c d hcd)
    (hL.hom_eq_zero d c hcd.symm)
  exact ⟨fun h => ⟨(h1.1 h).1.1, fun hK => ((h1.1 h).2 hK).1⟩, fun h => ⟨(h1.2 h).1.1, fun hK => ((h1.2 h).2 hK).1⟩⟩

end Eigen

/-- **The twist at level four.** The twist `ω = ι⁴ q⁸` of `V_2` satisfies `ω² + ω + 1 = 0`. -/
theorem twist_four {K : Type*} [CommRing K] {q ι : K} (hq : IsUnit q) (hδ : IsUnit (q ^ 2 + Ring.inverse q ^ 2))
    (hι : ι ^ 2 = -1) (hz : (-q ^ 2) ^ 6 = -1) : θval ι q 2 ^ 2 + θval ι q 2 + 1 = 0 := by
  have h1 : θval ι q 2 = q ^ 8 := by
    unfold θval
    linear_combination (ι ^ 2 - 1) * q ^ 8 * hι
  have h2 : IsUnit (q ^ 4 + 1) := by
    have h := hδ.mul (hq.pow 2)
    rwa [show (q ^ 2 + Ring.inverse q ^ 2) * q ^ 2 = q ^ 4 + (Ring.inverse q * q) ^ 2 by ring,
      Ring.inverse_mul_cancel q hq, one_pow] at h
  have h3 : q ^ 8 - q ^ 4 + 1 = 0 := h2.mul_left_cancel (by linear_combination hz)
  rw [h1]
  linear_combination (q ^ 8 + q ^ 4 + 1) * h3

end QOU.HeckeTemperleyLieb.TLPathPresheaf
