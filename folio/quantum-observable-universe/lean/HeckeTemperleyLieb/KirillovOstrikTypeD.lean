import HeckeTemperleyLieb.KirillovOstrikEveryLevel
import MathlibExt.CategoryTheory.Monoidal.OrderTwoAlgebra

/-!
# The algebra of type `D` at level `k`

`typeD`: in a braided category with the fusion rules of quantum `SU(2)` at level `k`, in which the
objects `L 1, …, L k` have no invariants, the object `L 0 ⊕ L k` is a commutative separable algebra
when the braiding of `L k` with itself is the identity. The coefficients form any field in which `2`
is invertible. The object `L k` is its own inverse (`isIso_evaluation`).

-- Ref: [kirillov-ostrik2002] Theorem 6.1, type `D_{even}`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module MonObj Limits
open CategoryTheory.RegularLinear CategoryTheory.SeparableAlgebra

namespace HeckeTemperleyLieb.KirillovOstrik

/-! ## Two solutions of the wave equation on the fusion table -/

/-- A function on the fusion table of level `k` that satisfies the discrete wave equation and
vanishes on row `k + 1` takes the same value at the corners `(0, 0)` and `(k, k)`. -/
theorem corner {k : ℕ} (d : ℕ → ℕ → ℕ)
    (r : ∀ a < k, ∀ b < k, d (a + 2) (b + 1) + d a (b + 1) = d (a + 1) (b + 2) + d (a + 1) b)
    (r0 : ∀ a < k, d (a + 2) 0 + d a 0 = d (a + 1) 1) (top : ∀ b ≤ k, d (k + 1) b = 0) :
    d k k = d 0 0 := by
  rcases k with _ | k
  · rfl
  have h (a : ℕ) (ha : a ≤ k) : d (a + 1) (a + 1) = d 0 0 + d (a + 2) a := by
    induction a with
    | zero =>
      have h1 : d 2 0 + d 0 0 = d 1 1 := r0 0 (by omega)
      change d 1 1 = d 0 0 + d 2 0; omega
    | succ a ih =>
      have h1 : d (a + 3) (a + 1) + d (a + 1) (a + 1) = d (a + 2) (a + 2) + d (a + 2) a :=
        r (a + 1) (by omega) a (by omega)
      have h2 := ih (by omega)
      change d (a + 2) (a + 2) = d 0 0 + d (a + 3) (a + 1); omega
  rw [h k le_rfl, top k (by omega), add_zero]

/-- A solution whose row `0` is concentrated at `0` is the identity table. -/
theorem diagonal {k : ℕ} (d : ℕ → ℕ → ℕ)
    (r : ∀ a < k, ∀ b < k, d (a + 2) (b + 1) + d a (b + 1) = d (a + 1) (b + 2) + d (a + 1) b)
    (r0 : ∀ a < k, d (a + 2) 0 + d a 0 = d (a + 1) 1)
    (c : ∀ b < k, d 1 (b + 1) = d 0 (b + 2) + d 0 b) (c0 : d 1 0 = d 0 1)
    (top : ∀ a ≤ k, d a (k + 1) = 0) (h0 : ∀ b ≤ k, d 0 b = if b = 0 then 1 else 0) (a : ℕ) :
    a ≤ k → ∀ b ≤ k, d a b = if a = b then 1 else 0 := by
  have h0' (b : ℕ) (hb : b ≤ k + 1) : d 0 b = if 0 = b then 1 else 0 := by
    rcases hb.lt_or_eq with h | rfl
    · rw [h0 b (by omega)]; simp only [eq_comm]
    · rw [top 0 (by omega)]; rfl
  induction a using Nat.strong_induction_on with
  | h a ih =>
    intro ha b hb
    have ih' (a' : ℕ) (h : a' < a) (b' : ℕ) (hb' : b' ≤ k + 1) :
        d a' b' = if a' = b' then 1 else 0 := by
      rcases hb'.lt_or_eq with h1 | rfl
      · exact ih a' h (by omega) b' (by omega)
      · rw [top a' (by omega), if_neg (by omega)]
    rcases a with _ | _ | a
    · exact h0' b (by omega)
    · rcases b with _ | b
      · exact c0.trans (h0' 1 (by omega))
      · refine (c b (by omega)).trans ?_
        rw [h0' (b + 2) (by omega), h0' b (by omega)]
        rcases eq_or_ne b 0 with rfl | h
        · rfl
        · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    · change d (a + 2) b = if a + 2 = b then 1 else 0
      rcases b with _ | b
      · have := r0 a (by omega)
        rw [ih' a (by omega) 0 (by omega), ih' (a + 1) (by omega) 1 (by omega)] at this
        rcases eq_or_ne a 0 with rfl | h
        · rw [if_neg (by omega)]
          exact Nat.add_right_cancel (this.trans (zero_add 1).symm)
        · rwa [if_neg (by omega), if_neg (by omega), add_zero] at this
      · have := r a (by omega) b (by omega)
        rw [ih' a (by omega) _ (by omega), ih' (a + 1) (by omega) _ (by omega),
          ih' (a + 1) (by omega) _ (by omega)] at this
        rcases eq_or_ne a (b + 1) with h | h
        · rw [if_neg (by omega)]
          rw [if_pos h, if_pos (by omega), if_neg (by omega)] at this
          omega
        · rw [if_neg h, if_neg (by omega)] at this
          rw [add_zero, zero_add] at this
          rw [this]
          exact if_congr (by omega) rfl rfl

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  [MonoidalPreadditive C] {K : Type*} [Field K] [Linear K C]
  [MonoidalLinear K C] [∀ X Y : C, FiniteDimensional K (X ⟶ Y)] {L : ℕ → C} {k : ℕ}

variable (K) in
omit [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
  [∀ X Y : C, FiniteDimensional K (X ⟶ Y)] in
theorem finrank_eq_zero_of_id {X Y : C} (h : 𝟙 X = 0 ∨ 𝟙 Y = 0) : finrank K (X ⟶ Y) = 0 := by
  have : Subsingleton (X ⟶ Y) := subsingleton_of_forall_eq 0 fun f => by
    rcases h with h | h
    · rw [← Category.id_comp f, h, zero_comp]
    · rw [← Category.comp_id f, h, comp_zero]
  exact finrank_zero_of_subsingleton

variable (K) in
omit [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
  [∀ X Y : C, FiniteDimensional K (X ⟶ Y)] in
/-- An object with one-dimensional endomorphisms has no idempotents but `0` and `1`. -/
theorem indec_of_finrank {X : C} (h : finrank K (X ⟶ X) = 1) : Indec X := by
  have h0 : 𝟙 X ≠ 0 := fun h0 => by rw [finrank_eq_zero_of_id K (Or.inl h0)] at h; omega
  refine ⟨h0, fun e he => ?_⟩
  obtain ⟨c, rfl⟩ := exists_smul_eq_of_finrank_eq_one h h0 e
  have h1 : (c * c - c) • 𝟙 X = 0 := by
    rw [sub_smul, sub_eq_zero, mul_smul]
    simpa only [Linear.smul_comp, Linear.comp_smul, Category.comp_id] using he
  have h2 : c * (c - 1) = 0 := by
    have := (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right h0; linear_combination this
  rcases mul_eq_zero.1 h2 with h3 | h3
  · left; rw [h3, zero_smul]
  · right; rw [sub_eq_zero.1 h3, one_smul]

variable (K) in
/-- **The objects `L 0, …, L k` are simple and pairwise different**, as soon as `L 1, …, L k` have
no invariants. -/
theorem LevelRules.finrank_hom (hk : 1 ≤ k) (hL : LevelRules L k)
    (h1 : ∀ j ≤ k, finrank K (𝟙_ C ⟶ L j) = if j = 0 then 1 else 0) :
    ∀ i ≤ k, ∀ j ≤ k, finrank K (L i ⟶ L j) = if i = j then 1 else 0 := by
  letI := hL.dual 1 hk
  have hz : ∀ X Y : C, finrank K (X ⊗ L 1 ⟶ Y) = finrank K (X ⟶ Y ⊗ L 1) := fun X Y =>
    finrank_adj K (tensorRightAdjunction (L 1) (L 1)) X Y
  have e0 : L 0 ⊗ L 1 ≅ L 1 := whiskerRightIso hL.unit (L 1) ≪≫ λ_ (L 1)
  have st : ∀ X, ∀ b < k, finrank K (X ⟶ L (b + 1) ⊗ L 1) =
      finrank K (X ⟶ L (b + 2)) + finrank K (X ⟶ L b) := fun X b hb => by
    rw [(hL.step b hb).finrank_to K]; (try simp) <;> (try rfl)
  have st' : ∀ X, ∀ a < k, finrank K (L (a + 1) ⊗ L 1 ⟶ X) =
      finrank K (L (a + 2) ⟶ X) + finrank K (L a ⟶ X) := fun X a ha => by
    rw [(hL.step a ha).finrank_from K]; (try simp) <;> (try rfl)
  refine diagonal (fun i j => finrank K (L i ⟶ L j)) (fun a ha b hb => ?_) (fun a ha => ?_)
    (fun b hb => ?_) ?_ (fun a _ => finrank_eq_zero_of_id K (Or.inr hL.top)) fun b hb => ?_
  all_goals beta_reduce
  · rw [← st' _ a ha, hz, st _ b hb]
  · rw [← st' _ a ha, hz, finrank_congr_right K e0]
  · rw [← finrank_congr_left K e0, hz, st _ b hb]
  · rw [← finrank_congr_left K e0, hz, finrank_congr_right K e0]
  · rw [finrank_congr_left K hL.unit, h1 b hb]

variable [BraidedCategory C]

omit [MonoidalLinear K C] in
variable (K) in
/-- **`L k` is its own inverse**, seen by morphisms from any object. -/
theorem LevelRules.finrank_top_tensor (hL : LevelRules L k) (X : C) :
    finrank K (X ⟶ L k ⊗ L k) = finrank K (X ⟶ 𝟙_ C) := by
  have e (a b : ℕ) : (L a ⊗ L 1) ⊗ L b ≅ L a ⊗ (L b ⊗ L 1) :=
    α_ _ _ _ ≪≫ whiskerLeftIso (L a) (β_ (L 1) (L b))
  have e0 (Y : C) : L 0 ⊗ Y ≅ Y := whiskerRightIso hL.unit Y ≪≫ λ_ Y
  have st : ∀ Y, ∀ a < k, finrank K (X ⟶ (L (a + 1) ⊗ L 1) ⊗ Y) =
      finrank K (X ⟶ L (a + 2) ⊗ Y) + finrank K (X ⟶ L a ⊗ Y) := fun Y a ha => by
    refine (((hL.step a ha).map (tensorRight Y)).finrank_to K X).trans ?_; (try simp) <;> (try rfl)
  have st' : ∀ Y, ∀ b < k, finrank K (X ⟶ Y ⊗ (L (b + 1) ⊗ L 1)) =
      finrank K (X ⟶ Y ⊗ L (b + 2)) + finrank K (X ⟶ Y ⊗ L b) := fun Y b hb => by
    refine (((hL.step b hb).map (tensorLeft Y)).finrank_to K X).trans ?_; (try simp) <;> (try rfl)
  have := corner (k := k) (fun a b => finrank K (X ⟶ L a ⊗ L b)) (fun a ha b hb => ?_)
    (fun a ha => ?_) (fun b _ => finrank_eq_zero_of_id K (Or.inr ?_))
  all_goals beta_reduce
  · exact this.trans (finrank_congr_right K (e0 _ ≪≫ hL.unit))
  · rw [← st _ a ha, finrank_congr_right K (e _ _), st' _ b hb]
  · rw [← st _ a ha, finrank_congr_right K (e _ _),
      finrank_congr_right K (whiskerLeftIso (L (a + 1)) (e0 (L 1)))]
  · rw [← id_whiskerRight, hL.top, MonoidalPreadditive.zero_whiskerRight]

variable (K) in
/-- `L k ⊗ L k` has only scalar endomorphisms. -/
theorem finrank_end_top_tensor (hk : 1 ≤ k) (hL : LevelRules L k)
    (h1 : ∀ j ≤ k, finrank K (𝟙_ C ⟶ L j) = if j = 0 then 1 else 0) :
    finrank K (L k ⊗ L k ⟶ L k ⊗ L k) = 1 := by
  letI := hL.dual k le_rfl
  rw [hL.finrank_top_tensor K]
  refine (finrank_adj K (tensorRightAdjunction (L k) (L k)) (L k) (𝟙_ C)).trans
    ((finrank_congr_right K (λ_ (L k))).trans ?_)
  rw [hL.finrank_hom K hk h1 k le_rfl k le_rfl, if_pos rfl]

variable (K) in
/-- **Trivial twist and dimension one make the braiding trivial.** In a ribbon category the partial
trace of the braiding of `L k` with itself is the twist of `L k`. If that partial trace is the
identity and the loop `e ≫ e'` (the quantum dimension) is `1`, then the braiding is the identity. -/
theorem braiding_eq_id (hk : 1 ≤ k) (hL : LevelRules L k)
    (h1 : ∀ j ≤ k, finrank K (𝟙_ C ⟶ L j) = if j = 0 then 1 else 0)
    (e : 𝟙_ C ⟶ L k ⊗ L k) (e' : L k ⊗ L k ⟶ 𝟙_ C) (hd : e ≫ e' = 𝟙 _)
    (ht : (ρ_ (L k)).inv ≫ L k ◁ e ≫ (α_ _ _ _).inv ≫ (β_ (L k) (L k)).hom ▷ L k ≫
      (α_ _ _ _).hom ≫ L k ◁ e' ≫ (ρ_ (L k)).hom = 𝟙 _) :
    (β_ (L k) (L k)).hom = 𝟙 _ := by
  have hg := finrank_end_top_tensor K hk hL h1
  obtain ⟨c, hc⟩ := exists_smul_eq_of_finrank_eq_one hg (indec_of_finrank K hg).1
    (β_ (L k) (L k)).hom
  rw [← hc] at ht ⊢
  simp only [MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp,
    Linear.comp_smul, Category.id_comp, Iso.inv_hom_id_assoc] at ht
  rw [← MonoidalCategory.whiskerLeft_comp_assoc, hd, MonoidalCategory.whiskerLeft_id,
    Category.id_comp, Iso.inv_hom_id] at ht
  have hkk := hL.finrank_hom K hk h1 k le_rfl k le_rfl
  rw [if_pos rfl] at hkk
  have h0 : (c - 1) • 𝟙 (L k) = 0 := by rw [sub_smul, one_smul, ht, sub_self]
  rw [sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h0).resolve_right (indec_of_finrank K hkk).1), one_smul]

variable (K) in
/-- **The evaluation `L k ⊗ L k ⟶ 1` is an isomorphism.** -/
theorem isIso_evaluation (hk : 1 ≤ k) (hL : LevelRules L k) (hC : Regular C)
    (h1 : ∀ j ≤ k, finrank K (𝟙_ C ⟶ L j) = if j = 0 then 1 else 0) :
    letI := hL.dual k le_rfl
    IsIso (ε_ (L k) (L k)) := by
  letI := hL.dual k le_rfl
  have hkk := hL.finrank_hom K hk h1 k le_rfl k le_rfl
  rw [if_pos rfl] at hkk
  have hu : finrank K (𝟙_ C ⟶ 𝟙_ C) = 1 := by
    rw [← finrank_congr_right K hL.unit, h1 0 (by omega), if_pos rfl]
  have he := finrank_end_top_tensor K hk hL h1
  refine hC.isIso (indec_of_finrank K he) (indec_of_finrank K hu) fun h0 => ?_
  refine (indec_of_finrank K hkk).1 ?_
  have h2 := ExactPairing.evaluation_coevaluation (L k) (L k)
  rw [h0, MonoidalPreadditive.whiskerLeft_zero, comp_zero, comp_zero] at h2
  rw [← cancel_epi (λ_ (L k)).hom, ← cancel_mono (ρ_ (L k)).inv]
  simpa using h2.symm

/-- **The algebra of type `D`.** Let `C` be a braided linear category over a field in which `2` is
invertible, with finite-dimensional spaces of morphisms and a generalised inverse for every
morphism, and with objects `L 0, …, L k` that follow the fusion rules of quantum `SU(2)` at level `k ≥ 1`,
where `L j` has no invariants for `j > 0`. If the braiding of `L k` with itself is the identity,
then `L 0 ⊕ L k` is a commutative separable algebra. -/
theorem typeD [HasBinaryBiproducts C] (hk : 1 ≤ k) (hL : LevelRules L k) (hC : Regular C)
    (h1 : ∀ j ≤ k, finrank K (𝟙_ C ⟶ L j) = if j = 0 then 1 else 0) (h2 : (2 : K) ≠ 0)
    (hβ : (β_ (L k) (L k)).hom = 𝟙 _) :
    ∃ (A : C) (_ : MonObj A), IsCommMonObj A ∧ Separable A ∧
      ∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 ∨ j = k then 1 else 0 := by
  letI := hL.dual k le_rfl
  haveI := isIso_evaluation K hk hL hC h1
  letI := invertibleOfNonzero h2
  let φ := ε_ (L k) (L k)
  have hb := BinaryBiproduct.isBilimit (𝟙_ C) (L k)
  have ha := OrderTwo.assoc_of_braiding φ hβ
  refine ⟨_, OrderTwo.algebra φ hb ha, OrderTwo.isCommMonObj φ hb ha (by rw [hβ, Category.id_comp]),
    OrderTwo.separable φ K hb ha, fun j hj => ?_⟩
  have hs : IsSum (BinaryBiproduct.bicone (𝟙_ C) (L k)).pt
      (fun b : Bool => cond b (𝟙_ C) (L k)) := by
    refine ⟨Bool.rec biprod.inr biprod.inl, Bool.rec biprod.snd biprod.fst, ?_, ?_, ?_⟩
    · rintro (_ | _) <;> first | exact biprod.inr_snd | exact biprod.inl_fst | simp
    · rintro (_ | _) (_ | _) h <;> simp at h ⊢ <;> first | exact biprod.inr_fst | exact biprod.inl_snd
    · rw [Fintype.sum_bool]; exact biprod.total
  have hh := hL.finrank_hom K hk h1 j hj
  rw [hs.finrank_to K]
  simp only [Fintype.sum_bool, cond_true, cond_false]
  rw [hh k le_rfl, ← finrank_congr_right K hL.unit, hh 0 (by omega)]
  split_ifs <;> omega

end HeckeTemperleyLieb.KirillovOstrik
