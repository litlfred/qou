import HeckeTemperleyLieb.TLGluedFusion
import MathlibExt.CategoryTheory.Monoidal.OrderTwoAlgebra
import MathlibExt.RibbonSelfBraiding

/-!
# The algebra of type `D` in the Temperley–Lieb category at level `k`

`typeD_obj`: in the Temperley–Lieb modular category at level `k`, over any commutative ring, the
object `V_0 ⊕ V_k` exists and is a commutative separable algebra when `4 ∣ k`.

* `isIdempotentComplete`: idempotents split in `TLMonObj T hε`;
* `exists_bicone`: two different simple summands of an object have a direct sum;
* `braiding_obj_last`: for `4 ∣ k` the braiding of `V_k` with itself is the identity, because `V_k`
  has quantum dimension `1` and trivial twist.

-- Ref: [kirillov-ostrik2002] Theorem 6.1, type `D_{even}`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace
open CategoryTheory.SeparableAlgebra

/-! ## Direct sums inside a sum of simple objects -/

section Sum

variable {C : Type*} [Category C] [Preadditive C] {I : Type*} [Fintype I] [DecidableEq I]
  {V : I → C} {X : C} {n : I → ℕ}

/-- A sum with the single summand `V l` is isomorphic to `V l`. -/
theorem iso_of_isSumOf {l : I} (h : IsSumOf V X fun m => if m = l then 1 else 0) :
    Nonempty (X ≅ V l) := by
  obtain ⟨i, r, hir, hs⟩ := h
  have a : Fin (if l = l then 1 else 0) := ⟨0, by simp⟩
  refine ⟨⟨r l a, i l a, ?_, by rw [hir, if_pos rfl]⟩⟩
  rw [← hs, Finset.sum_eq_single l (fun m _ hm => ?_) (fun h => absurd (Finset.mem_univ l) h)]
  · haveI : Subsingleton (Fin (if l = l then 1 else 0)) := by rw [if_pos rfl]; infer_instance
    rw [Fintype.sum_subsingleton _ a]
  · haveI : IsEmpty (Fin (if m = l then 1 else 0)) := by rw [if_neg hm]; infer_instance
    exact Fintype.sum_empty _

omit [DecidableEq I] in
/-- Two different summands without morphisms between them have a direct sum, when idempotents
split. -/
theorem exists_bicone [IsIdempotentComplete C] (h : IsSumOf V X n) {l m : I} (hl : 0 < n l)
    (hm : 0 < n m) (h1 : ∀ f : V l ⟶ V m, f = 0) (h2 : ∀ f : V m ⟶ V l, f = 0) :
    ∃ b : BinaryBicone (V l) (V m), Nonempty b.IsBilimit := by
  obtain ⟨i, r, hir, -⟩ := h
  have a1 : i l ⟨0, hl⟩ ≫ r l ⟨0, hl⟩ = 𝟙 _ := by rw [hir, if_pos rfl]
  have a2 : i m ⟨0, hm⟩ ≫ r m ⟨0, hm⟩ = 𝟙 _ := by rw [hir, if_pos rfl]
  generalize i l ⟨0, hl⟩ = i1 at a1
  generalize r l ⟨0, hl⟩ = r1 at a1
  generalize i m ⟨0, hm⟩ = i2 at a2
  generalize r m ⟨0, hm⟩ = r2 at a2
  have a3 := h1 (i1 ≫ r2)
  have a4 := h2 (i2 ≫ r1)
  obtain ⟨A, j, p, hjp, hpj⟩ := IsIdempotentComplete.idempotents_split X (r1 ≫ i1 + r2 ≫ i2) (by
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, reassoc_of% a1,
      reassoc_of% a2, reassoc_of% a3, reassoc_of% a4, zero_comp, comp_zero, add_zero, zero_add])
  refine ⟨{ pt := A, fst := j ≫ r1, snd := j ≫ r2, inl := i1 ≫ p, inr := i2 ≫ p
            inl_fst := ?_, inl_snd := ?_, inr_fst := ?_, inr_snd := ?_ },
    ⟨isBinaryBilimitOfTotal _ ?_⟩⟩
  · rw [Category.assoc, reassoc_of% hpj]
    simp [Preadditive.add_comp, a1, a4]
  · rw [Category.assoc, reassoc_of% hpj]
    simp [Preadditive.add_comp, a2, a3]
  · rw [Category.assoc, reassoc_of% hpj]
    simp [Preadditive.add_comp, a1, a4]
  · rw [Category.assoc, reassoc_of% hpj]
    simp [Preadditive.add_comp, a2, a3]
  · change (j ≫ r1) ≫ i1 ≫ p + (j ≫ r2) ≫ i2 ≫ p = 𝟙 A
    calc _ = j ≫ (r1 ≫ i1 + r2 ≫ i2) ≫ p := by
          simp [Preadditive.add_comp, Preadditive.comp_add]
      _ = _ := by rw [← hpj, Category.assoc, hjp, Category.comp_id, hjp]

/-- A direct sum of two members of a family, as a sum over the family. -/
theorem isSumOf_bicone {l m : I} (hlm : l ≠ m) {b : BinaryBicone (V l) (V m)} (hb : b.IsBilimit) :
    IsSumOf V b.pt fun j => if j = l ∨ j = m then 1 else 0 := by
  refine ⟨fun j _ => if h : j = l then eqToHom (by rw [h]) ≫ b.inl else
      if h : j = m then eqToHom (by rw [h]) ≫ b.inr else 0,
    fun j _ => if h : j = l then b.fst ≫ eqToHom (by rw [h]) else
      if h : j = m then b.snd ≫ eqToHom (by rw [h]) else 0, fun j a a' => ?_, ?_⟩
  · have hj : j = l ∨ j = m := by
      by_contra hj; have := a.2; simp [hj] at this
    haveI : Subsingleton (Fin (if j = l ∨ j = m then 1 else 0)) := by
      rw [if_pos hj]; infer_instance
    rw [if_pos (Subsingleton.elim a a')]
    rcases hj with rfl | rfl
    · simp
    · simp [hlm.symm]
  · rw [← IsBilimit.binary_total hb, Finset.sum_eq_add l m hlm (fun j _ hj => ?_)
      (fun h => absurd (Finset.mem_univ _) h) (fun h => absurd (Finset.mem_univ _) h)]
    · haveI : Unique (Fin (if l = l ∨ l = m then 1 else 0)) := by
        rw [if_pos (Or.inl rfl)]; infer_instance
      haveI : Unique (Fin (if m = l ∨ m = m then 1 else 0)) := by
        rw [if_pos (Or.inr rfl)]; infer_instance
      rw [Fintype.sum_unique, Fintype.sum_unique]
      simp [hlm.symm]
    · haveI : IsEmpty (Fin (if j = l ∨ j = m then 1 else 0)) := by
        rw [if_neg (by tauto)]; infer_instance
      exact Fintype.sum_empty _

end Sum

/-! ## The Temperley–Lieb category -/

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}

/-- **Idempotents split** in the Temperley–Lieb category. -/
instance isIdempotentComplete : IsIdempotentComplete (TLMonObj T hε) where
  idempotents_split P e he := by
    have h : e.f ≫ e.f = e.f := congrArg TLMonHom.f he
    exact ⟨⟨P.X, e.f, h⟩, ⟨e.f, by rw [e.comm_right, h]⟩, ⟨e.f, by rw [h, e.comm_left]⟩,
      TLMonHom.ext h, TLMonHom.ext h⟩

variable (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
  {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
include hA hδ hι

omit hι in
/-- `[k + 1] = 1` when `(-A²)^(k + 2) = -1` and `k` is even. -/
theorem qint_last (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (hk : Even k) : qint δ (k + 1) = 1 := by
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  have hd : IsUnit (A ^ 2 - Ring.inverse A ^ 2) := isUnit_sub huw (hδ ▸ h0) hℓ
  have hu : (A ^ 2) ^ (k + 2) = -1 := by rwa [Even.neg_pow (by simpa [parity_simps] using hk)] at hz
  have hw : (Ring.inverse A ^ 2) ^ (k + 2) = -1 := by
    have := congrArg (· ^ (k + 2)) huw
    simp only [mul_pow, one_pow, hu] at this
    linear_combination -this
  have h1 := sub_mul_qint huw (k + 1)
  rw [← hδ] at h1
  refine hd.mul_left_cancel (h1.trans ?_)
  linear_combination (-(A ^ 2) ^ (k + 1) + (Ring.inverse A ^ 2) ^ (k + 1)) * huw +
    Ring.inverse A ^ 2 * hu - A ^ 2 * hw

omit hA hδ in
/-- The twist of `V_k` is trivial when `4 ∣ k`. -/
theorem twist_last (hz : (-A ^ 2) ^ (k + 2) = -1) (hk : 4 ∣ k) :
    ι ^ (k * k) * A ^ (k * (k + 2)) = 1 := by
  obtain ⟨m, rfl⟩ := hk
  have hu : (A ^ 2) ^ (4 * m + 2) = -1 := by
    rwa [Even.neg_pow ⟨2 * m + 1, by ring⟩] at hz
  calc _ = (ι ^ 2) ^ (2 * (4 * m * m)) * ((A ^ 2) ^ (4 * m + 2)) ^ (2 * m) := by ring
    _ = 1 := by rw [hι, hu, pow_mul, pow_mul]; norm_num

/-- **`V_k` is its own inverse**: `V_k ⊗ V_k ≅ V_0`. -/
theorem obj_last_tensor (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) :
    Nonempty (obj T hε hU k (by omega) ⊗ obj T hε hU k (by omega) ≅ 𝟙_ (TLMonObj T hε)) := by
  have h := isSumOf_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ (Fin.last k) (Fin.last k)
  have e : (fun l : Fin (k + 1) => fusionN k (Fin.last k : Fin (k + 1))
      (Fin.last k : Fin (k + 1)) l) =
      fun l => if l = 0 then 1 else 0 := by
    funext l
    simp only [fusionN, Fin.val_last, Fin.ext_iff, Fin.val_zero]
    have := l.2
    split_ifs <;> omega
  rw [e] at h
  exact iso_of_isSumOf (V := fun l : Fin (k + 1) => obj T hε hU l (by omega)) (l := 0) h

/-- **The braiding of `V_k` with itself is the identity** when `4 ∣ k`. -/
theorem braiding_obj_last (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (hk : 4 ∣ k) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    (β_ (obj T hε hU k (by omega)) (obj T hε hU k (by omega))).hom = 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  obtain ⟨e⟩ := obj_last_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ
  obtain ⟨u, hu⟩ := end_unit (e.inv ≫ (β_ (obj T hε hU k (by omega))
    (obj T hε hU k (by omega))).hom ≫ e.hom)
  refine braiding_self_eq_id (R := K) (u := u) ?_ ?_ ?_ (end_obj hU k le_rfl).1
  · rw [← cancel_epi e.inv, ← cancel_mono e.hom, Category.assoc, hu]
    simp
  · rw [dimR_obj hU hA hδ hι, qint_last hA hδ h0 hz hℓ (even_iff_two_dvd.2 (by omega)),
      one_smul]
  · rw [twist_obj hA hδ hι hU k le_rfl, twist_last hι hz hk, one_smul]

/-- **The algebra of type `D` at level `k`.** Over any commutative ring, with the hypotheses of the
modular category at level `k ≥ 1`, if `4 ∣ k` then the direct sum `V_0 ⊕ V_k` exists and is a
commutative separable algebra. -/
theorem typeD_obj (h1 : 1 ≤ k) (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (hk : 4 ∣ k) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B), IsCommMonObj B ∧ Separable B ∧
      IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B
        fun l => if l = 0 ∨ l = Fin.last k then 1 else 0 := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  obtain ⟨m, hm⟩ : ∃ m, k = 2 * m := ⟨k / 2, by omega⟩
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ ⟨m, by omega⟩ ⟨m, by omega⟩
  have hv : ∀ l a : Fin (k + 1), l ≠ a → ∀ f : obj T hε hU l (by omega) ⟶ obj T hε hU a (by omega),
      f = 0 := by
    intro l a hla f
    obtain ⟨E⟩ := nonempty_hom_obj (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ l a (by omega)
      (by omega)
    have : fusionN k a 0 l = 0 := by
      have : (l : ℕ) ≠ a := fun h => hla (Fin.ext h)
      unfold fusionN; split_ifs <;> omega
    haveI : IsEmpty (Fin (fusionN k a 0 l)) := by rw [this]; infer_instance
    exact E.injective (Subsingleton.elim _ _)
  have hne : (0 : Fin (k + 1)) ≠ Fin.last k := fun h => by
    have := congrArg Fin.val h; simp at this; omega
  have hp : ∀ l : Fin (k + 1), (l : ℕ) = 0 ∨ (l : ℕ) = k → 0 < fusionN k m m l := by
    intro l hl
    unfold fusionN
    rw [if_pos (by omega)]
    exact Nat.one_pos
  obtain ⟨b, ⟨hb⟩⟩ := exists_bicone hS (l := 0) (m := Fin.last k)
    (hp _ (Or.inl rfl)) (hp _ (Or.inr rfl)) (hv _ _ hne) (hv _ _ hne.symm)
  obtain ⟨e⟩ := obj_last_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ
  have hβ := braiding_obj_last (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ hk
  letI : Invertible (2 : K) := (isUnit_of_mul_isUnit_left hℓ).invertible
  have ha := OrderTwo.assoc_of_braiding e.hom hβ
  exact ⟨b.pt, OrderTwo.algebra (b := b) e.hom hb ha,
    OrderTwo.isCommMonObj (b := b) e.hom hb ha (by erw [hβ, Category.id_comp]),
    OrderTwo.separable (b := b) e.hom K hb ha, isSumOf_bicone hne hb⟩

end QOU.HeckeTemperleyLieb.TLGluedBraided
