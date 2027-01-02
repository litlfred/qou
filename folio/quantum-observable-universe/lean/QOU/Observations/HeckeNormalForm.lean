import HeckeTemperleyLieb.HeckeGroebnerShirshovNormalWords
import HeckeTemperleyLieb.HeckeMultiplicationRule

/-!
# The normal form of an element of `H_{m+1}(q)` as a family of coefficients

Every element of the Hecke algebra is a sum `∑ c_w w` over the normal words in exactly one way
(`existsUnique_normalForm`). `normalForm x` is that family of coefficients and `termCount x` is the
number of its non-zero members. Apart from one quotation of that library theorem
(`existsUnique_value`), everything here is an identity between elements of the algebra.
-/

set_option autoImplicit false

namespace QOU.Molecular.HeckeNormalForm

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS QOU.SchurWeyl.HeckeCoset

variable {K : Type*} [CommRing K] (q qi : K) {m : ℕ}

/-- The element with coefficients `c` on the normal words. -/
noncomputable def value (c : NormalWord m → K) : Hecke K q qi m :=
  ∑ w, c w • wordElt q qi w.1

/-- **Unique normal form**, for families of coefficients. The library states it with
`Finsupp.linearCombination`, which is a linear map; this is the only place where that form is used. -/
theorem existsUnique_value (x : Hecke K q qi m) : ∃! c : NormalWord m → K, value q qi c = x := by
  have h : ∀ c : NormalWord m →₀ K, Finsupp.linearCombination K
      (fun w : NormalWord m => wordElt q qi w.1) c = value q qi ⇑c := fun c => by
    rw [Finsupp.linearCombination_apply, value, Finsupp.sum_fintype _ _ (by simp)]
  obtain ⟨c, hc, hu⟩ := existsUnique_normalForm q qi m x
  refine ⟨c, (h c).symm.trans hc, fun d hd => ?_⟩
  have := hu (Finsupp.equivFunOnFinite.symm d) (by
    change Finsupp.linearCombination K _ _ = x
    rw [h]; simpa using hd)
  rw [← this]; simp

/-- The coefficients of the normal form. -/
noncomputable def normalForm (x : Hecke K q qi m) : NormalWord m → K :=
  (existsUnique_value q qi x).choose

theorem value_normalForm (x : Hecke K q qi m) : value q qi (normalForm q qi x) = x :=
  (existsUnique_value q qi x).choose_spec.1

theorem normalForm_eq {x : Hecke K q qi m} {c : NormalWord m → K} (h : value q qi c = x) :
    normalForm q qi x = c :=
  ((existsUnique_value q qi x).choose_spec.2 c h).symm

theorem normalForm_smul (c : K) (x : Hecke K q qi m) (w : NormalWord m) :
    normalForm q qi (c • x) w = c * normalForm q qi x w := by
  refine congrFun (normalForm_eq q qi (c := fun w => c * normalForm q qi x w) ?_) w
  conv_rhs => rw [← value_normalForm q qi x]
  rw [value, value, Finset.smul_sum]
  exact Finset.sum_congr rfl fun w _ => by rw [smul_smul]

theorem normalForm_sub (x y : Hecke K q qi m) (w : NormalWord m) :
    normalForm q qi (x - y) w = normalForm q qi x w - normalForm q qi y w := by
  refine congrFun (normalForm_eq q qi
    (c := fun w => normalForm q qi x w - normalForm q qi y w) ?_) w
  conv_rhs => rw [← value_normalForm q qi x, ← value_normalForm q qi y]
  rw [value, value, value, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun w _ => by rw [sub_smul]

/-- A normal word has no other normal word in its normal form. -/
theorem normalForm_wordElt_of_ne {v w : NormalWord m} (h : w ≠ v) :
    normalForm q qi (wordElt q qi v.1) w = 0 := by
  have e : normalForm q qi (wordElt q qi v.1) = Function.extend (fun _ : Unit => v) (fun _ => 1) 0 := by
    have hv : Function.Injective fun _ : Unit => v := fun _ _ _ => rfl
    refine normalForm_eq q qi ?_
    rw [value, Fintype.sum_eq_single v fun u hu => by
      rw [Function.extend_apply' _ _ _ (by rintro ⟨_, h⟩; exact hu h.symm), Pi.zero_apply, zero_smul]]
    rw [show Function.extend (fun _ : Unit => v) (fun _ => (1 : K)) 0 v = 1 from
      hv.extend_apply _ _ (), one_smul]
  rw [e, Function.extend_apply' _ _ _ (by rintro ⟨_, h'⟩; exact h h'.symm), Pi.zero_apply]

/-- The one-letter normal word. -/
def letter (i : Fin m) : NormalWord m := ⟨[i], isNormal_of_isChain (by simp)⟩

/-- The empty normal word. -/
def emptyWord (m : ℕ) : NormalWord m := ⟨[], isNormal_of_isChain (by simp)⟩

/-- The number of terms of the normal form. -/
noncomputable def termCount (x : Hecke K q qi m) : ℕ := {w | normalForm q qi x w ≠ 0}.ncard

theorem card_normalWord_eq : Fintype.card (NormalWord m) = (m + 1).factorial := by
  rw [← Nat.card_eq_fintype_card, card_normalWord]

theorem termCount_le (x : Hecke K q qi m) : termCount q qi x ≤ (m + 1).factorial := by
  rw [← card_normalWord_eq, ← Nat.card_eq_fintype_card, ← Set.ncard_univ]
  exact Set.ncard_le_ncard (Set.subset_univ _) Set.finite_univ

theorem termCount_eq_of_forall_ne_zero {x : Hecke K q qi m} (h : ∀ w, normalForm q qi x w ≠ 0) :
    termCount q qi x = (m + 1).factorial := by
  rw [termCount, show {w | normalForm q qi x w ≠ 0} = Set.univ from Set.eq_univ_of_forall h,
    Set.ncard_univ, Nat.card_eq_fintype_card, card_normalWord_eq]

/-- A normal word is the standard element `T_w` of its permutation. -/
theorem wordElt_eq_stdElt (w : NormalWord m) :
    wordElt q qi w.1 = stdElt (K := K) (q := q) (qi := qi) m (normalPermEquiv m w) := by
  obtain ⟨p, rfl⟩ := (cosetNormalEquiv m).surjective w
  simp only [stdElt, normalPermEquiv, Equiv.trans_apply, Equiv.symm_apply_apply]
  rw [cosetFam_eq_prod_word]
  rfl

/-- Coefficients on the `T_w` are the coefficients of the normal form. -/
theorem normalForm_of_std (v : Equiv.Perm (Fin (m + 1)) → K) (w : NormalWord m) :
    normalForm q qi (∑ u, v u • stdElt (K := K) (q := q) (qi := qi) m u) w
      = v (normalPermEquiv m w) := by
  refine congrFun (normalForm_eq q qi (c := fun w => v (normalPermEquiv m w)) ?_) w
  rw [value, ← (normalPermEquiv m).sum_comp]
  exact Finset.sum_congr rfl fun w _ => by rw [wordElt_eq_stdElt]

end QOU.Molecular.HeckeNormalForm
