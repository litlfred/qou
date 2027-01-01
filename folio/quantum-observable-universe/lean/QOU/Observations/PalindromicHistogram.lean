import QOU.Observations.NormalFormConjectures

/-!
# The word-length histogram of the quotient atom (`prop:palindromicity-orbital-type`)

The histogram of an element of the Hecke algebra counts the words of each length in its normal form
(`histogram`). It is symmetric if reversing the lengths about some centre does not change it
(`Symmetric`).

* `histogram_full`, `fullCount_symmetric`: if every normal word occurs, the histogram is that of the
  lengths of all normal words, and it is symmetric.
* `quotientAtom_symmetric`: if the quotient atom with `Z ≥ 1` electrons has the largest possible
  number of terms, `(⌈Z/2⌉ + 1)!`, its histogram is symmetric. Over every commutative ring.
* `quotientAtom_symmetric_five_six`: over `ℤ[q, q⁻¹]` the histograms at `Z = 5` and `Z = 6` are
  symmetric. So the symmetry does not break at the first `p`-electron.
* `quotientAtom_histogram_five`, `quotientAtom_histogram_six`: they are `1, 3, 5, 6, 5, 3, 1`, from
  length `3` and from length `6` on.
* `palindromicity_statement`: the proposition, all of the above in one statement.

The reason: the atom is `E · x`, where `x` is one fixed word and `E` lies in the algebra on the first
`⌈Z/2⌉ + 1` strands. Multiplying by `x` shifts every length by the same amount.
-/

set_option autoImplicit false

namespace QOU.Molecular.PalindromicHistogram

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS QOU.SchurWeyl.HeckeCoset
open QOU.Molecular.HeckeNormalForm QOU.Molecular.QuotientAtom QOU.Molecular.NormalFormConjectures
open LaurentPolynomial

variable {K : Type*} [CommRing K] (q qi : K)

/-- The number of words of length `l` in the normal form. -/
noncomputable def histogram {m : ℕ} (x : Hecke K q qi m) (l : ℕ) : ℕ :=
  {w : NormalWord m | normalForm q qi x w ≠ 0 ∧ w.1.length = l}.ncard

/-- A histogram is symmetric: it agrees with its reversal about `s / 2`, and is zero beyond `s`. -/
def Symmetric (f : ℕ → ℕ) : Prop := ∃ s, (∀ i j, i + j = s → f i = f j) ∧ ∀ i, s < i → f i = 0

/-- The number of normal words of length `l`. -/
noncomputable def fullCount (m l : ℕ) : ℕ := {w : NormalWord m | w.1.length = l}.ncard

/-! ## The lengths of all normal words -/

/-- Reverse every digit of a coset index. -/
def rev : (m : ℕ) → cosetIndex m → cosetIndex m
  | 0, p => p
  | m + 1, p => (rev m p.1, p.2.rev)

theorem rev_rev : ∀ (m : ℕ) (p : cosetIndex m), rev m (rev m p) = p
  | 0, _ => rfl
  | m + 1, p => Prod.ext (rev_rev m p.1) (Fin.rev_rev p.2)

/-- The largest length, `1 + 2 + ⋯ + m`. -/
def top : ℕ → ℕ
  | 0 => 0
  | m + 1 => top m + (m + 1)

theorem cosetWord_length_rev : ∀ (m : ℕ) (p : cosetIndex m),
    (cosetWord m p).length + (cosetWord m (rev m p)).length = top m
  | 0, _ => rfl
  | m + 1, p => by
      have h := cosetWord_length_rev m p.1
      have h2 := p.2.isLt
      simp only [cosetWord, List.length_append, List.length_map, descWord_length, rev, Fin.val_rev,
        top] at h ⊢
      omega

theorem fullCount_eq (m l : ℕ) : fullCount m l = {p | (cosetWord m p).length = l}.ncard := by
  rw [fullCount, ← Set.ncard_image_of_injective _ (cosetNormalEquiv m).injective]
  congr 1
  ext w
  obtain ⟨p, rfl⟩ := (cosetNormalEquiv m).surjective w
  rw [(cosetNormalEquiv m).injective.mem_set_image]
  rfl

theorem fullCount_reverse {m i j : ℕ} (h : i + j = top m) : fullCount m i = fullCount m j := by
  have hr : Function.Injective (rev m) := Function.LeftInverse.injective (rev_rev m)
  rw [fullCount_eq, fullCount_eq, ← Set.ncard_image_of_injective _ hr]
  congr 1
  ext p
  constructor
  · rintro ⟨p, hp, rfl⟩
    have := cosetWord_length_rev m p
    simp only [Set.mem_ofPred_eq] at hp ⊢
    omega
  · intro hp
    have := cosetWord_length_rev m p
    simp only [Set.mem_ofPred_eq] at hp
    exact ⟨rev m p, by simp only [Set.mem_ofPred_eq]; omega, rev_rev m p⟩

theorem fullCount_eq_zero {m i : ℕ} (h : top m < i) : fullCount m i = 0 := by
  rw [fullCount_eq, Set.ncard_eq_zero (Set.toFinite _), Set.eq_empty_iff_forall_notMem]
  intro p hp
  have := cosetWord_length_rev m p
  simp only [Set.mem_ofPred_eq] at hp
  omega

/-- **The lengths of all normal words are distributed symmetrically.** -/
theorem fullCount_symmetric (m : ℕ) : Symmetric (fullCount m) :=
  ⟨top m, fun _ _ => fullCount_reverse, fun _ => fullCount_eq_zero⟩

/-! ## Elements with every term -/

theorem forall_ne_zero_of_termCount {m : ℕ} {x : Hecke K q qi m}
    (h : termCount q qi x = (m + 1).factorial) (w : NormalWord m) : normalForm q qi x w ≠ 0 := by
  have hu : {w | normalForm q qi x w ≠ 0} = Set.univ :=
    Set.eq_of_subset_of_ncard_le (Set.subset_univ _) (by
      rw [Set.ncard_univ, Nat.card_eq_fintype_card, card_normalWord_eq, ← h, termCount])
      Set.finite_univ
  exact Set.eq_univ_iff_forall.1 hu w

theorem histogram_full {m : ℕ} {x : Hecke K q qi m} (h : termCount q qi x = (m + 1).factorial)
    (l : ℕ) : histogram q qi x l = fullCount m l := by
  rw [histogram, fullCount]
  congr 1
  ext w
  simp [forall_ne_zero_of_termCount q qi h w]

/-! ## Multiplying by descending runs shifts the histogram -/

theorem exists_normalForm_incl_mul_runs {m M h k : ℕ} (hm : m ≤ M) (hmh : m ≤ h) (hk : k ≤ h + 1)
    (hM : h + k ≤ M) (y : Hecke K q qi m) :
    ∃ f : NormalWord m → NormalWord M, Function.Injective f ∧
      (∀ u, (f u).1.length = u.1.length + (runs h k).length) ∧
      normalForm q qi (incl q qi hm y * ev (gen q qi M) (runs h k))
        = Function.extend f (normalForm q qi y) 0 := by
  have hr : ∀ i ∈ runs h k, i < M := fun i hi => by have := mem_runs hi; omega
  let f : NormalWord m → NormalWord M := fun u =>
    ⟨u.1.map (Fin.castLE hm) ++ toFin (runs h k) hr, by
      have hv : (u.1.map (Fin.castLE hm) ++ toFin (runs h k) hr).map Fin.val
          = u.1.map Fin.val ++ runs h k := by
        rw [List.map_append, toFin_val, List.map_map]; rfl
      rw [IsNormalWord, hv]
      refine isNormal_append_runs k h hk u.2 fun z hz => ?_
      obtain ⟨i, -, rfl⟩ := List.mem_map.1 hz
      exact lt_of_lt_of_le i.2 hmh⟩
  have hf : Function.Injective f := fun u v huv => by
    have := congrArg Subtype.val huv
    exact Subtype.ext ((Fin.castLE_injective hm).list_map (List.append_cancel_right this))
  refine ⟨f, hf, fun u => by simp [f, toFin], normalForm_eq q qi ?_⟩
  conv_rhs => rw [← value_normalForm q qi y]
  rw [value, value, map_sum, Finset.sum_mul]
  refine (Fintype.sum_of_injective f hf _ _ (fun v hv => ?_) fun u => ?_).symm
  · rw [Function.extend_apply' _ _ _ (by simpa using hv), Pi.zero_apply, zero_smul]
  · rw [hf.extend_apply, map_smul, smul_mul_assoc, incl_wordElt]
    change _ = _ • wordElt q qi (u.1.map (Fin.castLE hm) ++ toFin (runs h k) hr)
    rw [wordElt_append, wordElt_toFin]

/-- **Shift.** Every length grows by the length of the runs. -/
theorem histogram_incl_mul_runs {m M h k : ℕ} (hm : m ≤ M) (hmh : m ≤ h) (hk : k ≤ h + 1)
    (hM : h + k ≤ M) (y : Hecke K q qi m) (l : ℕ) :
    histogram q qi (incl q qi hm y * ev (gen q qi M) (runs h k)) l
      = if (runs h k).length ≤ l then histogram q qi y (l - (runs h k).length) else 0 := by
  obtain ⟨f, hf, hl, key⟩ := exists_normalForm_incl_mul_runs q qi hm hmh hk hM y
  have hset : {v | normalForm q qi (incl q qi hm y * ev (gen q qi M) (runs h k)) v ≠ 0
      ∧ v.1.length = l}
      = f '' {u | normalForm q qi y u ≠ 0 ∧ u.1.length + (runs h k).length = l} := by
    rw [key]
    ext v
    constructor
    · rintro ⟨hv, hvl⟩
      by_cases hr : ∃ u, f u = v
      · obtain ⟨u, rfl⟩ := hr
        exact ⟨u, ⟨by simpa [hf.extend_apply] using hv, by rw [← hl, hvl]⟩, rfl⟩
      · exact absurd (Function.extend_apply' _ _ _ hr) hv
    · rintro ⟨u, ⟨hu, hul⟩, rfl⟩
      exact ⟨by simpa [hf.extend_apply] using hu, by rw [hl, hul]⟩
  rw [histogram, hset, Set.ncard_image_of_injective _ hf]
  split_ifs with hle
  · rw [histogram]
    congr 1
    ext u
    exact and_congr_right fun _ => by omega
  · rw [Set.ncard_eq_zero (Set.toFinite _), Set.eq_empty_iff_forall_notMem]
    rintro u ⟨-, hu⟩
    omega

theorem symmetric_shift {f g : ℕ → ℕ} (r : ℕ) (hf : Symmetric f)
    (h : ∀ l, g l = if r ≤ l then f (l - r) else 0) : Symmetric g := by
  obtain ⟨s, hs, h0⟩ := hf
  refine ⟨s + 2 * r, fun i j hij => ?_, fun i hi => ?_⟩
  · rw [h, h]
    split_ifs with h1 h2 h2
    · exact hs _ _ (by omega)
    · exact h0 _ (by omega)
    · exact (h0 _ (by omega)).symm
    · rfl
  · rw [h, ite_eq_left (by omega)]
    exact h0 _ (by omega)

/-! ## The quotient atom -/

/-- The quotient atom is an element of the algebra on `⌈Z/2⌉ + 1` strands times descending runs. -/
theorem exists_core {Z : ℕ} (hZ : 1 ≤ Z) :
    ∃ (y : Hecke K q qi ((Z + 1) / 2)) (hm : (Z + 1) / 2 ≤ Z),
      quotientAtom q qi Z
        = incl q qi hm y * ev (gen q qi Z) (runs ((Z + 1) / 2) (Z / 2)) := by
  obtain ⟨c, d, h⟩ := exists_crossing q qi hZ Z
  rw [quotientAtom, h]
  clear h
  obtain ⟨m, rfl | rfl⟩ : ∃ m, Z = 2 * m + 1 ∨ Z = 2 * m + 2 := ⟨(Z - 1) / 2, by omega⟩
  · have e1 : (2 * m + 1 + 1) / 2 = m + 1 := by omega
    have e2 : (2 * m + 1) / 2 = m := by omega
    rw [e1, e2]
    refine ⟨coreOdd (gen q qi (m + 1)) (crossing q qi _ c d) m, by omega, ?_⟩
    refine ((atom_even_odd (isBraidFamily_gen q qi _) (crossing_comm q qi c d) m).2
      (by omega)).trans ?_
    congr 1
    exact ((map_core (L := m + 1) (incl q qi (by omega)).toMonoidHom
      (fun i hi => incl_gen q qi _ hi) (incl_crossing q qi _ (by omega) c d) m).2 le_rfl).symm
  · have e1 : (2 * m + 2 + 1) / 2 = m + 1 := by omega
    have e2 : (2 * m + 2) / 2 = m + 1 := by omega
    rw [e1, e2]
    refine ⟨coreEven (gen q qi (m + 1)) (crossing q qi _ c d) (m + 1), by omega, ?_⟩
    refine ((atom_even_odd (isBraidFamily_gen q qi _) (crossing_comm q qi c d) (m + 1)).1
      (by omega)).trans ?_
    congr 1
    exact ((map_core (L := m + 1) (incl q qi (by omega)).toMonoidHom
      (fun i hi => incl_gen q qi _ hi) (incl_crossing q qi _ (by omega) c d) (m + 1)).1 le_rfl).symm

/-- With the largest number of terms, the histogram is the shifted length distribution of all normal
words on `⌈Z/2⌉ + 1` strands. -/
theorem quotientAtom_histogram {Z : ℕ} (hZ : 1 ≤ Z)
    (h : termCount q qi (quotientAtom q qi Z) = ((Z + 1) / 2 + 1).factorial) (l : ℕ) :
    histogram q qi (quotientAtom q qi Z) l
      = if (runs ((Z + 1) / 2) (Z / 2)).length ≤ l
        then fullCount ((Z + 1) / 2) (l - (runs ((Z + 1) / 2) (Z / 2)).length) else 0 := by
  obtain ⟨y, hm, hy⟩ := exists_core q qi hZ
  have hy' : termCount q qi y = ((Z + 1) / 2 + 1).factorial := by
    rw [← h, hy, termCount_incl_mul_runs q qi hm le_rfl (by omega) (by omega)]
  rw [hy, histogram_incl_mul_runs q qi hm le_rfl (by omega) (by omega), histogram_full q qi hy']

/-- **Symmetry.** If the quotient atom has `(⌈Z/2⌉ + 1)!` terms, its histogram is symmetric. -/
theorem quotientAtom_symmetric {Z : ℕ} (hZ : 1 ≤ Z)
    (h : termCount q qi (quotientAtom q qi Z) = ((Z + 1) / 2 + 1).factorial) :
    Symmetric (histogram q qi (quotientAtom q qi Z)) :=
  symmetric_shift _ (fullCount_symmetric _) (quotientAtom_histogram q qi hZ h)

/-- **Five and six electrons**, over `ℤ[q, q⁻¹]`: the histogram is symmetric. -/
theorem quotientAtom_symmetric_five_six {Z : ℕ} (hZ : Z = 5 ∨ Z = 6) :
    Symmetric (histogram (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) Z)) :=
  quotientAtom_symmetric _ _ (by omega) (quotientAtom_termCount_five_six Z hZ)

/-- If the term-count conjecture holds, the histogram is symmetric for every `Z ≥ 1`. -/
theorem quotientAtom_symmetric_of_conjecture (h : QuotientAtomTermCount) {Z : ℕ} (hZ : 1 ≤ Z) :
    Symmetric (histogram (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) Z)) :=
  quotientAtom_symmetric _ _ hZ (h Z hZ)

/-! ## The values at five and six electrons -/

theorem fullCount_three (l : ℕ) : fullCount 3 l = [1, 3, 5, 6, 5, 3, 1].getD l 0 := by
  by_cases hl : l < 7
  · rw [fullCount_eq, Set.ncard_eq_toFinset_card']
    interval_cases l <;> decide
  · rw [fullCount_eq_zero (by simp [top]; omega), List.getD_eq_getElem?_getD,
      List.getElem?_eq_none (by simp; omega), Option.getD_none]

theorem quotientAtom_histogram_five (l : ℕ) :
    histogram (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) 5) l
      = [0, 0, 0, 1, 3, 5, 6, 5, 3, 1].getD l 0 := by
  rw [quotientAtom_histogram _ _ (by omega) (quotientAtom_termCount_five_six 5 (.inl rfl))]
  change (if 3 ≤ l then fullCount 3 (l - 3) else 0) = _
  split_ifs with h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [Nat.add_sub_cancel_left, fullCount_three, Nat.add_comm]; rfl
  · interval_cases l <;> rfl

theorem quotientAtom_histogram_six (l : ℕ) :
    histogram (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) 6) l
      = [0, 0, 0, 0, 0, 0, 1, 3, 5, 6, 5, 3, 1].getD l 0 := by
  rw [quotientAtom_histogram _ _ (by omega) (quotientAtom_termCount_five_six 6 (.inr rfl))]
  change (if 6 ≤ l then fullCount 3 (l - 6) else 0) = _
  split_ifs with h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [Nat.add_sub_cancel_left, fullCount_three, Nat.add_comm]; rfl
  · interval_cases l <;> rfl

/-- **Proposition `prop:palindromicity-orbital-type`.** Over every commutative ring and for every
`Z ≥ 1`, if the quotient atom has `(⌈Z/2⌉ + 1)!` terms, its histogram is symmetric. Over
`ℤ[q, q⁻¹]` it has that many terms for `Z = 5` and `Z = 6`, and the histograms are
`1, 3, 5, 6, 5, 3, 1` from length `3` and from length `6` on. -/
theorem palindromicity_statement :
    (∀ (K : Type*) [CommRing K] (q qi : K) (Z : ℕ), 1 ≤ Z →
      termCount q qi (quotientAtom q qi Z) = ((Z + 1) / 2 + 1).factorial →
      Symmetric (histogram q qi (quotientAtom q qi Z))) ∧
    (∀ Z : ℕ, Z = 5 ∨ Z = 6 →
      termCount (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) Z)
        = ((Z + 1) / 2 + 1).factorial) ∧
    (∀ l, histogram (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) 5) l
      = [0, 0, 0, 1, 3, 5, 6, 5, 3, 1].getD l 0) ∧
    (∀ l, histogram (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) 6) l
      = [0, 0, 0, 0, 0, 0, 1, 3, 5, 6, 5, 3, 1].getD l 0) :=
  ⟨fun _ _ q qi _ hZ h => quotientAtom_symmetric q qi hZ h, quotientAtom_termCount_five_six,
    quotientAtom_histogram_five, quotientAtom_histogram_six⟩

end QOU.Molecular.PalindromicHistogram
