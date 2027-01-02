import BraidKnotOctonion.HeckeCellularGarnirComposition
import BraidKnotOctonion.HeckeCellularDoubleCosetSum

/-!
# Mathas' Lemma 3.12, algebra half

Bean `qou-4lft`, brick 4 of issue #13014, on the Murphy-basis route of bean `qou-phir`.

> **3.12 Lemma (algebra half).** Let `g` be the Garnir tableau of a node `(i + 1, j)` of `λ`
> and `ν` its Garnir composition. Then
> `x_λ T_{d(g)} = Σ_f T_f x_ν − Σ_t x_λ T_{d(t)}`,
> where `t` runs over the row-standard `λ`-tableaux with `t ▷ g` and `t ≠ g`.

The proof reads one element two ways. Let `S = S_ν S_λ` and `Z = Σ_{w ∈ S} T_w`.

* `S` is a union of right `S_ν`-cosets, so `Z` is a sum of `T_f x_ν`
  (`HeckeCellularDoubleCosetSum.exists_sum_Tw_eq_sum_Tw_mul_xComp`).
* `S` is also a union of left `S_λ`-cosets, so `Z` is the sum of `x_λ T_e` over their minimal
  representatives `e` (`HeckeCellularDoubleCosetSum.sum_Tw_eq_sum_xComp_mul_Tw`). Each such `e` is
  `d(t)` for a row-standard `t` (`HeckeCellularYoungBridge.isDistinguishedL_iff_isRowStandard`).
  Because `e ∈ S_ν S_λ`, the tableau `t` agrees with `t^λ` off the Garnir belt and has the belt's
  row counts (`HeckeCellularGarnirComposition.belt_of_mem`), so it dominates `g`
  (`HeckeCellularGarnirBelt.domRel_garnirTab_of_belt`).
* The Garnir permutation lies in `S_ν` and is itself a minimal left `S_λ`-representative
  (`isDistinguishedL_garnirPerm`: `g` is row standard), so `x_λ T_{d(g)}` is one of the terms.
  Moving the others across gives the lemma.

The last step of the source, that `x_ν` lies in the span of the Murphy elements of one greater partition, is in
`MurphyLemma312`, by Lemma 3.9.
-/

namespace QOU.BraidKnot.HeckeCellularLemma312

open Equiv Finset
open QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.GarnirTableau QOU.BraidKnot.IntervalRotate
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionMinimal
open QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularDoubleCosetSum
open QOU.BraidKnot.HeckeCellularGarnirBelt QOU.BraidKnot.HeckeCellularGarnirComposition
open QOU.BraidKnot.SpechtDominanceCore (domRel)

variable {μ : YoungDiagram} {n i j : ℕ}

/-- **The inverse Garnir rotation, in closed form.** The first `j + 1` belt positions move up
by `λ_i - j`, onto the part of the belt in row `i + 1`; the remaining ones move down by `j + 1`,
onto the part in row `i`. -/
theorem garnirPerm_symm_val_of_mem (hg : (i + 1, j) ∈ μ) {x : ℕ}
    (hx : rowPrefix μ i + j ≤ x ∧ x < rowPrefix μ i + j + (μ.rowLen i + 1)) :
    rotNat (rowPrefix μ i + j) (μ.rowLen i + 1)
        (μ.rowLen i + 1 - (j + 1) % (μ.rowLen i + 1)) x
      = if x < rowPrefix μ i + j + (j + 1) then x + (μ.rowLen i - j)
        else x - (j + 1) := by
  have hlt := garnir_shift_lt hg
  rw [rotNat_of_mem hx, Nat.mod_eq_of_lt hlt]
  split_ifs with hc
  · rw [Nat.mod_eq_of_lt (by omega)]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    omega

/-- **The Garnir tableau is row standard**, in the form the Hecke algebra uses: the Garnir
permutation is the minimal representative of its left `S_λ`-coset. Its inverse is increasing
on each row of `t^λ`, because the two pieces of the belt it moves land in different rows. -/
theorem isDistinguishedL_garnirPerm (h : Specht.nOf μ = n + 1) (hg : (i + 1, j) ∈ μ) :
    IsDistinguishedL (rowComp μ h) (toFinSucc h (garnirPerm i j hg)) := by
  intro x y hidx hxy
  have hval : ∀ X : Fin (n + 1), (((toFinSucc h (garnirPerm i j hg))⁻¹ X : Fin (n + 1)) : ℕ)
      = rotNat (rowPrefix μ i + j) (μ.rowLen i + 1)
          (μ.rowLen i + 1 - (j + 1) % (μ.rowLen i + 1)) X := fun _ => rfl
  have hrow := congrArg Fin.val hidx
  change rowOf h _ = rowOf h _ at hrow
  rw [Fin.lt_iff_val_lt_val] at hxy ⊢
  rw [hval, hval]
  have hj : j < μ.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 hg
  have hanti : μ.rowLen (i + 1) ≤ μ.rowLen i := μ.rowLen_anti i (i + 1) (by omega)
  have p1 := rowPrefix_succ μ i
  obtain ⟨-, -, x3, -, x5⟩ := rowOf_bounds h hg ((toFinSucc h (garnirPerm i j hg))⁻¹ x)
  obtain ⟨-, -, y3, -, y5⟩ := rowOf_bounds h hg ((toFinSucc h (garnirPerm i j hg))⁻¹ y)
  rw [hval] at x3 x5 y3 y5
  by_cases hx : rowPrefix μ i + j ≤ (x : ℕ) ∧ (x : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)
  · rw [garnirPerm_symm_val_of_mem hg hx] at x3 x5 ⊢
    by_cases hy : rowPrefix μ i + j ≤ (y : ℕ) ∧ (y : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)
    · rw [garnirPerm_symm_val_of_mem hg hy] at y3 y5 ⊢
      split_ifs at x3 x5 y3 y5 ⊢ with h1 h2 h2
      · omega
      · -- `x` lands in row `i + 1`, `y` in row `i`: different rows
        exfalso
        have := x5.1 (by omega)
        have := y5.2.mt (by omega)
        omega
      · omega
      · omega
    · rw [rotNat_of_not_mem hy]
      split_ifs <;> omega
  · rw [rotNat_of_not_mem hx]
    by_cases hy : rowPrefix μ i + j ≤ (y : ℕ) ∧ (y : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)
    · rw [garnirPerm_symm_val_of_mem hg hy]
      split_ifs <;> omega
    · rw [rotNat_of_not_mem hy]
      exact hxy

variable (K : Type*) [CommRing K] (q : K)

/-- **Mathas' Lemma 3.12, algebra half.** For the Garnir tableau `g` of the node `(i + 1, j)`,
`x_λ T_{d(g)}` equals a sum of `T_f x_ν` minus the sum of `x_λ T_{d(t)}` over all row-standard
tableaux `t` that strictly dominate `g`. Every coefficient is `1`. The lemma as stated in the source,
with the sum of `T_f x_ν` in the span for one greater partition, is `MurphyLemma312.lemma_3_12`. -/
theorem lemma_3_12 (h : Specht.nOf μ = n + 1) (hg : (i + 1, j) ∈ μ)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))]
    [DecidablePred (· ∈ youngOfComp (garnirComposition h i j))] :
    ∃ (F E : Finset (Perm (Fin (n + 1)))),
      (∀ f ∈ F, IsDistinguished (garnirComposition h i j) f) ∧
      (∀ e, e ∈ E ↔ ∃ t : Specht.Tableau μ, toFinSucc h (dOf t) = e ∧
        QOU.BraidKnot.RowStandardTableau.IsRowStandard t ∧
        domRel (Specht.Tabloid.mk (garnirTab i j hg)) (Specht.Tabloid.mk t) ∧
        t ≠ garnirTab i j hg) ∧
      xComp K q (rowComp μ h) * Tw K q n (toFinSucc h (dOf (garnirTab i j hg)))
        = ∑ f ∈ F, Tw K q n f * xComp K q (garnirComposition h i j)
          - ∑ e ∈ E, xComp K q (rowComp μ h) * Tw K q n e := by
  set G : Finset (Perm (Fin (n + 1))) := {w | w ∈ youngOfComp (garnirComposition h i j)} with hG
  set L : Finset (Perm (Fin (n + 1))) := {w | w ∈ youngOfComp (rowComp μ h)} with hL
  set S : Finset (Perm (Fin (n + 1))) := (G ×ˢ L).image (fun p => p.1 * p.2) with hS
  have hmemS : ∀ w, w ∈ S ↔ ∃ a ∈ youngOfComp (garnirComposition h i j), ∃ b ∈ youngOfComp (rowComp μ h), a * b = w := by
    intro w
    simp only [hS, hG, hL, Finset.mem_image, Finset.mem_product, Finset.mem_filter,
      Finset.mem_univ, true_and, Prod.exists]
    constructor
    · rintro ⟨a, b, ⟨ha, hb⟩, rfl⟩; exact ⟨a, ha, b, hb, rfl⟩
    · rintro ⟨a, ha, b, hb, rfl⟩; exact ⟨a, b, ⟨ha, hb⟩, rfl⟩
  -- `S` is closed under `S_ν` on the left and `S_λ` on the right
  have hleft : ∀ w ∈ S, ∀ v ∈ youngOfComp (garnirComposition h i j), v * w ∈ S := by
    intro w hw v hv
    obtain ⟨a, ha, b, hb, rfl⟩ := (hmemS w).1 hw
    exact (hmemS _).2 ⟨v * a, mul_mem hv ha, b, hb, (mul_assoc _ _ _).symm⟩
  have hright : ∀ w ∈ S, ∀ v ∈ youngOfComp (rowComp μ h), w * v ∈ S := by
    intro w hw v hv
    obtain ⟨a, ha, b, hb, rfl⟩ := (hmemS w).1 hw
    exact (hmemS _).2 ⟨a, ha, b * v, mul_mem hb hv, (mul_assoc _ _ _)⟩
  -- the right-coset reading
  obtain ⟨F, hF, hZF⟩ := exists_sum_Tw_eq_sum_Tw_mul_xComp K q (garnirComposition h i j) S hleft
  -- the left-coset reading
  have hrep := fun w : Perm (Fin (n + 1)) => (existsUnique_isDistinguishedL (rowComp μ h) w).exists
  let r : Perm (Fin (n + 1)) → Perm (Fin (n + 1)) := fun w => (hrep w).choose
  have hr : ∀ w, IsDistinguishedL (rowComp μ h) (r w) ∧ w⁻¹ * r w ∈ youngOfComp (rowComp μ h) :=
    fun w => (hrep w).choose_spec
  set E : Finset (Perm (Fin (n + 1))) := S.image r with hE
  have hEmem : ∀ e ∈ E, IsDistinguishedL (rowComp μ h) e ∧ e ∈ S := by
    intro e he
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.1 he
    refine ⟨(hr w).1, ?_⟩
    have : r w = w * (w⁻¹ * r w) := by group
    rw [this]
    exact hright w hw _ (hr w).2
  have hZE : ∑ w ∈ S, Tw K q n w = ∑ e ∈ E, xComp K q (rowComp μ h) * Tw K q n e := by
    refine sum_Tw_eq_sum_xComp_mul_Tw K q (rowComp μ h) S E (fun e he => (hEmem e he).1) ?_ ?_
    · intro e he v hv
      exact hright e (hEmem e he).2 v hv
    · intro w hw
      refine ⟨r w, Finset.mem_image_of_mem r hw, (w⁻¹ * r w)⁻¹, inv_mem (hr w).2, ?_⟩
      group
  -- the Garnir term is one of the left-coset terms
  set eg := toFinSucc h (garnirPerm i j hg) with heg
  have hegDist : IsDistinguishedL (rowComp μ h) eg := isDistinguishedL_garnirPerm h hg
  have hegS : eg ∈ S :=
    (hmemS eg).2 ⟨eg, toFinSucc_garnirPerm_mem h hg, 1, one_mem _, mul_one _⟩
  have hegE : eg ∈ E := by
    exact Finset.mem_image.2 ⟨eg, hegS, eq_of_mul_mem (hr eg).1 hegDist (hr eg).2⟩
  refine ⟨F, E.erase eg, hF, ?_, ?_⟩
  · refine fun e => ⟨fun he => ?_, ?_⟩
    · obtain ⟨hne, heE⟩ := Finset.mem_erase.1 he
      obtain ⟨heDist, heS⟩ := hEmem e heE
      set t : Specht.Tableau μ := (toFinSucc h).symm e • refTab μ with ht
      have hdt : toFinSucc h (dOf t) = e := by
        rw [ht, dOf_smul_refTab, Equiv.apply_symm_apply]
      obtain ⟨a, ha, b, hb, hab⟩ := (hmemS e).1 heS
      obtain ⟨hout, hin, hcnt⟩ := belt_of_mem h hg t ha hb (hdt.trans hab.symm)
      refine ⟨t, hdt, ?_, domRel_garnirTab_of_belt hg t hout hin hcnt, ?_⟩
      · rw [← isDistinguishedL_iff_isRowStandard h t, hdt]
        exact heDist
      · intro htg
        apply hne
        rw [← hdt, htg, dOf_garnirTab]
    · rintro ⟨t, rfl, hrs, hdom, hne⟩
      obtain ⟨a, ha, b, hb, hab⟩ := mem_of_domRel h hg hdom
      have heS : toFinSucc h (dOf t) ∈ S := (hmemS _).2 ⟨a, ha, b, hb, hab⟩
      have heD := (isDistinguishedL_iff_isRowStandard h t).2 hrs
      refine Finset.mem_erase.2 ⟨fun h1 => hne ?_, Finset.mem_image.2 ⟨_, heS, eq_of_mul_mem (hr _).1 heD (hr _).2⟩⟩
      rw [heg, ← dOf_garnirTab, EmbeddingLike.apply_eq_iff_eq] at h1
      rw [← smul_refTab t, h1, smul_refTab]
  · have hsplit := Finset.add_sum_erase E (fun e => xComp K q (rowComp μ h) * Tw K q n e) hegE
    try simp only at hsplit
    rw [dOf_garnirTab, eq_sub_iff_add_eq]
    exact hsplit.trans (hZE.symm.trans hZF)
