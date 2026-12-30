import HeckeTemperleyLieb.MeanderArcs
import HeckeTemperleyLieb.KaroubiTLRigidity

/-!
# The Gram matrix of the noncrossing diagrams, one strand at a time

`p k` is the Jones–Wenzl projector on `k` strands in the Temperley–Lieb category with loop value `δ`, for `δ` such that every
`[k + 1]` is a unit. For `f : k ⟶ k` the scalar `sc k f` is defined by `p k ≫ f ≫ p k = sc k f • p k`. The matrix
`gram m k` has the entries `sc k (D ≫ E*)`, for `D` and `E` in `Arc m k`.

* `cup_split`, `cap_split`: `p (j + 1)`, the cup, and `p (j + 2)` beside one strand, is `p (j + 1)` and the cup minus something
  that lets the last strand pass; and the reflected statement.
* `partial_trace`: closing the last strand of `p (k + 1)` gives `[k + 2] / [k + 1]` times `p k`.
* `gram_det_succ`, `gram_det_zero`: the recursion for the determinants.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.Meander

open CategoryTheory CategoryTheory.Idempotents RTL QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLDecomp QOU.HeckeTemperleyLieb.KaroubiTLWedderburn QOU.HeckeTemperleyLieb.KaroubiTLRigidity
open MathlibExt.QuantumSL2 (Arc)

variable {K : Type u} [CommRing K]

section Snakes

variable (δ : K)

theorem cup_snake (j : ℕ) : cupH (j + 1) ≫ addMap δ (capH j) = 𝟙 (obj δ (j + 1)) := by
  rw [addMap_dg, dg_comp (cup_addD (Cap j)), pow_zero, one_smul, id_eq_dg]
  congr 1
  refine eq_id_of_bot _ fun q hq => ?_
  show j + 1 ≤ partner (Cap j).w q
  simp only [Cap]
  rw [partner_mkD (by omega)]
  by_cases h : q = j
  · rw [sw4_a h]
  · rw [sw4_r h (by omega) h (by omega) h (by omega) h (by omega)]; omega

theorem cap_snake (j : ℕ) : addMap δ (cupH j) ≫ capH (j + 1) = 𝟙 (obj δ (j + 1)) := by
  rw [addMap_dg, dg_comp (addD_cap (Cup j)), pow_zero, one_smul, id_eq_dg]
  congr 1
  refine eq_id_of_bot _ fun q hq => ?_
  show j + 1 ≤ partner (Cup j).w q
  simp only [Cup]
  rw [partner_mkD (by omega)]
  by_cases h : q = j
  · rw [sw4_a h]
  · rw [sw4_r h (by omega) h (by omega) h (by omega) h (by omega)]; omega

/-- The projector on `k` strands: the identity for `k = 0`, and the Jones–Wenzl element of the Temperley–Lieb algebra after that. -/
noncomputable def p : ∀ k : ℕ, (obj δ k ⟶ obj δ k)
  | 0 => 𝟙 _
  | s + 1 => (toEnd δ s (jw δ s)).asHom

/-- The coefficient of the recursion. -/
noncomputable def rat (j : ℕ) : K := qint δ (j + 1) * Ring.inverse (qint δ (j + 2))

theorem p_one : p δ 1 = 𝟙 (obj δ 1) := toEnd_one δ 0

theorem p_succ (j : ℕ) : p δ (j + 2) = addMap δ (p δ (j + 1)) -
    rat δ j • (addMap δ (p δ (j + 1)) ≫ (capH j ≫ cupH j) ≫ addMap δ (p δ (j + 1))) := by
  have h : addMap δ (p δ (j + 1)) = (toEnd δ (j + 1) (incl δ j (jw δ j))).asHom := addStrand_toEnd j _
  rw [h, capH_cupH, p, jw_succ_inverse, map_sub, map_smul, End.sub_asHom, End.smul_asHom, toEnd_mul,
    toEnd_mul]
  rfl

theorem p_cup (j : ℕ) : p δ (j + 1) ≫ cupH (j + 1) = cupH (j + 1) ≫ addMap δ (addMap δ (p δ (j + 1))) := by
  refine (toEnd_comp_cupH j (jw δ j)).trans ?_
  rw [show addMap δ (addMap δ (p δ (j + 1))) = (toEnd δ (j + 2) (incl2 j (jw δ j))).asHom from
    (congrArg (addMap δ) (addStrand_toEnd j (jw δ j))).trans (addStrand_toEnd (j + 1) _)]

theorem p_cap (j : ℕ) : addMap δ (addMap δ (p δ (j + 1))) ≫ capH (j + 1) = capH (j + 1) ≫ p δ (j + 1) := by
  refine Eq.trans ?_ (toEnd_comp_capH j (jw δ j))
  rw [show addMap δ (addMap δ (p δ (j + 1))) = (toEnd δ (j + 2) (incl2 j (jw δ j))).asHom from
    (congrArg (addMap δ) (addStrand_toEnd j (jw δ j))).trans (addStrand_toEnd (j + 1) _)]

end Snakes

section Generic

variable {δ : K} (hg : ∀ k, IsUnit (qint δ (k + 1)))

theorem S_X : ∀ k, (S hg k).X = obj δ k
  | 0 => rfl
  | _ + 1 => rfl

include hg in
theorem p_idem : ∀ k, p δ k ≫ p δ k = p δ k
  | 0 => Category.comp_id _
  | s + 1 => (S hg (s + 1)).idem

include hg in
/-- **A map between different projectors is zero.** -/
theorem p_off {j k : ℕ} (h : j ≠ k) (f : obj δ j ⟶ obj δ k) : p δ j ≫ f ≫ p δ k = 0 := by
  have hj := p_idem hg j
  have hk := p_idem hg k
  have hc : p δ j ≫ (p δ j ≫ f ≫ p δ k) ≫ p δ k = p δ j ≫ f ≫ p δ k := by
    simp only [Category.assoc, hk]
    rw [← Category.assoc, hj]
  match j, k, h, f, hc with
  | 0, 0, h, _, _ => exact absurd rfl h
  | 0, b + 1, h, f, hc => exact congrArg Karoubi.Hom.f (hom_S_eq_zero hg h (⟨_, hc⟩ : S hg 0 ⟶ S hg (b + 1)))
  | a + 1, 0, h, f, hc => exact congrArg Karoubi.Hom.f (hom_S_eq_zero hg h (⟨_, hc⟩ : S hg (a + 1) ⟶ S hg 0))
  | a + 1, b + 1, h, f, hc => exact congrArg Karoubi.Hom.f (hom_S_eq_zero hg h (⟨_, hc⟩ : S hg (a + 1) ⟶ S hg (b + 1)))

include hg in
/-- **A map from a projector to itself is a scalar**, and the scalar is unique. -/
theorem exists_sc (k : ℕ) : (∀ f : obj δ k ⟶ obj δ k, ∃ c : K, p δ k ≫ f ≫ p δ k = c • p δ k) ∧
    ∀ c c' : K, c • p δ k = c' • p δ k → c = c' := by
  have hk := p_idem hg k
  have key : ∀ (P : Karoubi (TLCat K δ)) (e : End P ≃+* K) (he : ∀ c, e (End.of (scal P c)) = c),
      (∀ f : P ⟶ P, ∃ c : K, f.f = c • P.p) ∧ ∀ c c' : K, c • P.p = c' • P.p → c = c' := fun P e he =>
    ⟨fun f => ⟨e (End.of f), congrArg Karoubi.Hom.f
      (congrArg End.asHom (e.injective ((he (e (End.of f))).symm)) : f = scal P (e (End.of f)))⟩, fun c c' h => by
      rw [← he c, ← he c', show scal P c = scal P c' from Karoubi.hom_ext _ _ h]⟩
  have hc : ∀ f, p δ k ≫ (p δ k ≫ f ≫ p δ k) ≫ p δ k = p δ k ≫ f ≫ p δ k := fun f => by
    simp only [Category.assoc, hk]
    rw [← Category.assoc, hk]
  have h := key (S hg k) (endS hg k) (endS_scal k)
  match k, h, hc with
  | 0, h, hc => exact ⟨fun f => h.1 (⟨_, hc f⟩ : S hg 0 ⟶ S hg 0), h.2⟩
  | s + 1, h, hc => exact ⟨fun f => h.1 (⟨_, hc f⟩ : S hg (s + 1) ⟶ S hg (s + 1)), h.2⟩

/-- The scalar of a map from `k` strands to `k` strands between two projectors. -/
noncomputable def sc (k : ℕ) (f : obj δ k ⟶ obj δ k) : K := ((exists_sc hg k).1 f).choose

theorem sc_spec (k : ℕ) (f : obj δ k ⟶ obj δ k) : p δ k ≫ f ≫ p δ k = sc hg k f • p δ k := ((exists_sc hg k).1 f).choose_spec

theorem sc_eq {k : ℕ} {f : obj δ k ⟶ obj δ k} {c : K} (h : p δ k ≫ f ≫ p δ k = c • p δ k) : sc hg k f = c :=
  (exists_sc hg k).2 _ _ ((sc_spec hg k f).symm.trans h)

include hg in
/-- The larger projector absorbs the smaller one beside a strand. -/
theorem absorb : ∀ j, p δ (j + 1) ≫ addMap δ (p δ j) = p δ (j + 1) ∧ addMap δ (p δ j) ≫ p δ (j + 1) = p δ (j + 1)
  | 0 => by rw [p, addMap_id]; exact ⟨Category.comp_id _, Category.id_comp _⟩
  | j + 1 => by
    have h : addMap δ (p δ (j + 1)) ≫ addMap δ (p δ (j + 1)) = addMap δ (p δ (j + 1)) := by rw [← addMap_comp, p_idem hg]
    have h' : ∀ {Z : TLCat K δ} (f : obj δ (j + 2) ⟶ Z), addMap δ (p δ (j + 1)) ≫ addMap δ (p δ (j + 1)) ≫ f =
      addMap δ (p δ (j + 1)) ≫ f := fun f => by rw [← Category.assoc, h]
    rw [p_succ]
    constructor
    · rw [Preadditive.sub_comp, Linear.smul_comp]; simp only [Category.assoc, h]
    · rw [Preadditive.comp_sub, Linear.comp_smul, h, h']

include hg in
/-- **The cup and the larger projector.** -/
theorem cup_split (j : ℕ) : p δ (j + 1) ≫ cupH (j + 1) ≫ addMap δ (p δ (j + 2)) =
    p δ (j + 1) ≫ cupH (j + 1) - p δ (j + 1) ≫ addMap δ (rat δ j • (cupH j ≫ addMap δ (p δ (j + 1)))) := by
  have hc := p_cup δ j
  have hs := cup_snake δ j
  have hi := p_idem hg (j + 1)
  have e2 : ∀ {Z : TLCat K δ} (f : obj δ (j + 1 + 2) ⟶ Z), p δ (j + 1) ≫ cupH (j + 1) ≫ addMap δ (addMap δ (p δ (j + 1))) ≫ f =
      p δ (j + 1) ≫ cupH (j + 1) ≫ f := fun f => by
    rw [← Category.assoc (cupH (j + 1)), ← hc, Category.assoc, ← Category.assoc, hi]
  have e3 : p δ (j + 1) ≫ cupH (j + 1) ≫ addMap δ (addMap δ (p δ (j + 1))) = p δ (j + 1) ≫ cupH (j + 1) := by
    rw [← hc, ← Category.assoc, hi]
  have e4 : ∀ {Z : TLCat K δ} (f : obj δ (j + 1) ⟶ Z), cupH (j + 1) ≫ addMap δ (capH j) ≫ f = f := fun f => by
    rw [← Category.assoc, hs, Category.id_comp]
  rw [p_succ, map_sub, map_smul, map_smul, addMap_comp, addMap_comp, addMap_comp, addMap_comp, Preadditive.comp_sub, Preadditive.comp_sub,
    e3, Linear.comp_smul, Linear.comp_smul, Linear.comp_smul]
  exact congrArg (fun z => p δ (j + 1) ≫ cupH (j + 1) - rat δ j • z)
    ((e2 _).trans (congrArg (p δ (j + 1) ≫ ·) ((congrArg (cupH (j + 1) ≫ ·) (Category.assoc _ _ _)).trans (e4 _))))

include hg in
/-- The reflected statement. -/
theorem cap_split (j : ℕ) : addMap δ (p δ (j + 2)) ≫ capH (j + 1) ≫ p δ (j + 1) =
    capH (j + 1) ≫ p δ (j + 1) - addMap δ (rat δ j • (addMap δ (p δ (j + 1)) ≫ capH j)) ≫ p δ (j + 1) := by
  have hc := p_cap δ j
  have hs := cap_snake δ j
  have hi := p_idem hg (j + 1)
  rw [p_succ, map_sub, map_smul, map_smul, addMap_comp, addMap_comp, addMap_comp, addMap_comp]
  simp only [Preadditive.sub_comp, Linear.smul_comp]
  congr 1
  · rw [← Category.assoc, hc, Category.assoc, hi]
  · congr 1
    simp only [Category.assoc]
    rw [← Category.assoc (addMap δ (addMap δ (p δ (j + 1)))) (capH (j + 1)), hc, Category.assoc, hi, ← Category.assoc (addMap δ (cupH j)),
      hs, Category.id_comp]

include hg in
/-- **Closing the last strand of a projector.** -/
theorem partial_trace : ∀ k, p δ k ≫ cupH k ≫ addMap δ (p δ (k + 1)) ≫ capH k ≫ p δ k =
    (qint δ (k + 2) * Ring.inverse (qint δ (k + 1))) • p δ k
  | 0 => by
    rw [p_one, addMap_id, Category.id_comp, ← Category.assoc (cupH 0), cupH_capH]
    simp only [p, Linear.comp_smul, Category.comp_id, qint, Ring.inverse_one]
    congr 1; ring
  | j + 1 => by
    have hi := p_idem hg (j + 1)
    have e : p δ (j + 1) ≫ addMap δ (cupH j ≫ addMap δ (p δ (j + 1))) ≫ capH (j + 1) ≫ p δ (j + 1) = p δ (j + 1) := by
      rw [addMap_comp, Category.assoc, ← Category.assoc _ (capH (j + 1)), p_cap, Category.assoc, hi, ← Category.assoc (addMap δ (cupH j)),
        cap_snake, Category.id_comp, hi]
    have h := congrArg (· ≫ capH (j + 1) ≫ p δ (j + 1)) (cup_split hg j)
    simp only [Category.assoc, Preadditive.sub_comp, map_smul, Linear.smul_comp, Linear.comp_smul] at h
    rw [h, e, ← Category.assoc (cupH (j + 1)), cupH_capH, Linear.smul_comp, Linear.comp_smul, Category.id_comp, hi, ← sub_smul]
    congr 1
    have hu : qint δ (j + 2) * Ring.inverse (qint δ (j + 2)) = 1 := Ring.mul_inverse_cancel _ (hg (j + 1))
    rw [rat, show qint δ (j + 1 + 2) = δ * qint δ (j + 2) - qint δ (j + 1) from rfl, sub_mul, mul_assoc, hu, mul_one]

end Generic

end QOU.HeckeTemperleyLieb.Meander
