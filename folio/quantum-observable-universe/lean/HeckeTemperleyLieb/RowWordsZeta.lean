import HeckeTemperleyLieb.RowWordsForm
import Mathlib.Data.Multiset.Range

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The row vector `ζ_l` and the operators that change one letter

`chi R w` is `1` if the word `w` lists the multiset `R`, and `0` if not. For row lengths
`l = [l₁, l₂, …]` the vector `ζ_l` (`zeta l`) is the product of `chi {0, …, l_j − 1}` over consecutive
blocks of lengths `l₁, l₂, …`.

If every row contains both of the letters `b`, `b + 1` or neither of them, then `opE b` and `opF b`
kill `ζ_l` (`opE_zeta`, `opF_zeta`). In a row with both letters the replacement gives a repeated
letter in two ways, with opposite signs; in a row with neither there is nothing to replace.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, §4
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RowWords

variable {K : Type*} [CommRing K] (Q : K)

/-- `1` on the words that list the multiset `R`, and `0` on the others. -/
def chi (R : Multiset ℕ) (w : List ℕ) : K := if (w : Multiset ℕ) = R then 1 else 0

theorem chi_cons (R : Multiset ℕ) (j : ℕ) (w : List ℕ) :
    chi (K := K) R (j :: w) = if j ∈ R then chi (R.erase j) w else 0 := by
  unfold chi
  rw [← Multiset.cons_coe]
  by_cases h : j ∈ R
  · rw [if_pos h]
    refine if_congr ⟨?_, ?_⟩ rfl rfl
    · rintro rfl; exact (Multiset.erase_cons_head _ _).symm
    · intro e; rw [e, Multiset.cons_erase h]
  · rw [if_neg h, if_neg]
    rintro rfl; exact h (Multiset.mem_cons_self _ _)

theorem chi_perm (R : Multiset ℕ) {w w' : List ℕ} (h : w.Perm w') :
    chi (K := K) R w = chi R w' := by
  unfold chi; rw [Multiset.coe_eq_coe.2 h]

variable (b : ℕ)

theorem opE_congr : ∀ {u v : List ℕ → K} (l : List ℕ),
    (∀ w, w.length = l.length → u w = v w) → opE Q b u l = opE Q b v l
  | _, _, [], _ => rfl
  | u, v, j :: l, h => by
    rw [opE_cons, opE_cons, h (b :: l) (by simp),
      opE_congr l fun w hw => h (j :: w) (by simp [hw])]

theorem opF_congr : ∀ {u v : List ℕ → K} (l : List ℕ),
    (∀ w, w.length = l.length → u w = v w) → opF Q b u l = opF Q b v l
  | _, _, [], _ => rfl
  | u, v, j :: l, h => by
    rw [opF_cons, opF_cons, h ((b + 1) :: l) (by simp),
      opF_congr l fun w hw => h (j :: w) (by simp [hw])]

theorem opE_zero (l : List ℕ) : opE Q b (fun _ => 0) l = 0 := by
  simpa using opE_smul Q b 0 (fun _ => 0) l

theorem opF_zero (l : List ℕ) : opF Q b (fun _ => 0) l = 0 := by
  simpa using opF_smul Q b 0 (fun _ => 0) l

/-! ### One row -/

theorem opE_chi_of_notMem : ∀ (l : List ℕ) (R : Multiset ℕ), b ∉ R → opE Q b (chi R) l = 0
  | [], _, _ => rfl
  | j :: l, R, h => by
    have e : (fun w => chi (K := K) R (j :: w)) = fun w => if j ∈ R then chi (R.erase j) w else 0 :=
      funext fun w => chi_cons R j w
    rw [opE_cons, chi_cons, if_neg h, mul_zero, ite_self, zero_add, e]
    by_cases hj : j ∈ R
    · simp only [hj, if_true]
      exact opE_chi_of_notMem l _ fun hb => h (Multiset.mem_of_mem_erase hb)
    · simp only [hj, if_false]; exact opE_zero Q b l

theorem opF_chi_of_notMem : ∀ (l : List ℕ) (R : Multiset ℕ), b + 1 ∉ R → opF Q b (chi R) l = 0
  | [], _, _ => rfl
  | j :: l, R, h => by
    have e : (fun w => chi (K := K) R (j :: w)) = fun w => if j ∈ R then chi (R.erase j) w else 0 :=
      funext fun w => chi_cons R j w
    rw [opF_cons, chi_cons, if_neg h, mul_zero, ite_self, zero_add, e]
    by_cases hj : j ∈ R
    · simp only [hj, if_true]
      rw [opF_chi_of_notMem l _ fun hb => h (Multiset.mem_of_mem_erase hb), mul_zero]
    · simp only [hj, if_false]; rw [opF_zero, mul_zero]

theorem chi_count {R : Multiset ℕ} {w : List ℕ} (h : (w : Multiset ℕ) = R) (x : ℕ) :
    w.count x = R.count x := by rw [← h, Multiset.coe_count]

theorem opE_chi_replace : ∀ (l : List ℕ) (R : Multiset ℕ), R.Nodup → b ∈ R → b + 1 ∉ R →
    opE Q b (chi R) l = chi ((b + 1) ::ₘ R.erase b) l
  | [], R, _, _, _ => by
    simp only [opE, chi, Multiset.coe_nil]
    rw [if_neg (Multiset.zero_ne_cons)]
  | j :: l, R, hR, hb, ha => by
    have e : (fun w => chi (K := K) R (j :: w)) = fun w => if j ∈ R then chi (R.erase j) w else 0 :=
      funext fun w => chi_cons R j w
    have hbb : b ∉ R.erase b := hR.notMem_erase
    rw [opE_cons, e, chi_cons, if_pos hb]
    by_cases hj : j = b + 1
    · subst hj
      simp only [ha, if_false, if_true, opE_zero, add_zero]
      rw [chi_cons, if_pos (Multiset.mem_cons_self _ _), Multiset.erase_cons_head]
      by_cases hl : (l : Multiset ℕ) = R.erase b
      · rw [chi_count hl, chi_count hl, Multiset.count_eq_zero.2 hbb,
          Multiset.count_eq_zero.2 fun h => ha (Multiset.mem_of_mem_erase h)]
        simp
      · rw [chi, if_neg hl, mul_zero]
    · rw [if_neg hj, zero_add, chi_cons, Multiset.erase_cons_tail _ (Ne.symm hj)]
      simp only [Multiset.mem_cons, hj, false_or]
      by_cases hjb : j = b
      · subst hjb
        simp only [hb, if_true, hbb, if_false]
        exact opE_chi_of_notMem Q j l _ hbb
      · by_cases hjR : j ∈ R
        · simp only [hjR, if_true, (Multiset.mem_erase_of_ne hjb).2 hjR]
          rw [opE_chi_replace l _ (hR.erase _) ((Multiset.mem_erase_of_ne (Ne.symm hjb)).2 hb)
            fun h => ha (Multiset.mem_of_mem_erase h), Multiset.erase_comm]
        · rw [if_neg fun h => hjR (Multiset.mem_of_mem_erase h)]; simp only [hjR, if_false, opE_zero]

theorem opF_chi_replace : ∀ (l : List ℕ) (R : Multiset ℕ), R.Nodup → b + 1 ∈ R → b ∉ R →
    opF Q b (chi R) l = chi (b ::ₘ R.erase (b + 1)) l
  | [], R, _, _, _ => by
    simp only [opF, chi, Multiset.coe_nil]
    rw [if_neg (Multiset.zero_ne_cons)]
  | j :: l, R, hR, ha, hb => by
    have e : (fun w => chi (K := K) R (j :: w)) = fun w => if j ∈ R then chi (R.erase j) w else 0 :=
      funext fun w => chi_cons R j w
    have haa : b + 1 ∉ R.erase (b + 1) := hR.notMem_erase
    rw [opF_cons, e, chi_cons, if_pos ha]
    by_cases hj : j = b
    · subst hj
      simp only [hb, if_false, if_true, opF_zero, mul_zero, add_zero]
      rw [chi_cons, if_pos (Multiset.mem_cons_self _ _), Multiset.erase_cons_head]
      by_cases hl : (l : Multiset ℕ) = R.erase (j + 1)
      · rw [chi_count hl, chi_count hl, Multiset.count_eq_zero.2 haa,
          Multiset.count_eq_zero.2 fun h => hb (Multiset.mem_of_mem_erase h)]
        simp
      · rw [chi, if_neg hl, mul_zero]
    · rw [if_neg hj, zero_add, chi_cons, Multiset.erase_cons_tail _ (Ne.symm hj)]
      simp only [Multiset.mem_cons, hj, false_or]
      by_cases hja : j = b + 1
      · subst hja
        simp only [ha, if_true, haa, if_false]
        rw [opF_chi_of_notMem Q b l _ haa, mul_zero]
      · by_cases hjR : j ∈ R
        · simp only [hjR, if_true, (Multiset.mem_erase_of_ne hja).2 hjR, hja, if_false, one_mul]
          rw [opF_chi_replace l _ (hR.erase _) ((Multiset.mem_erase_of_ne (Ne.symm hja)).2 ha)
            fun h => hb (Multiset.mem_of_mem_erase h), Multiset.erase_comm]
        · rw [if_neg fun h => hjR (Multiset.mem_of_mem_erase h)]
          simp only [hjR, if_false, opF_zero, mul_zero]

/-- A row with both letters `b`, `b + 1`, or with neither, is killed by `opE b`. -/
theorem opE_chi : ∀ (l : List ℕ) (R : Multiset ℕ), R.Nodup → (b ∈ R → b + 1 ∈ R) →
    opE Q b (chi R) l = 0
  | [], _, _, _ => rfl
  | j :: l, R, hR, h => by
    by_cases hb : b ∈ R
    swap
    · exact opE_chi_of_notMem Q b _ R hb
    have ha := h hb
    have e : (fun w => chi (K := K) R (j :: w)) = fun w => if j ∈ R then chi (R.erase j) w else 0 :=
      funext fun w => chi_cons R j w
    have hne : b ≠ b + 1 := by omega
    rw [opE_cons, e, chi_cons, if_pos hb]
    by_cases hj : j = b + 1
    · subst hj
      have hb' : b ∈ R.erase (b + 1) := (Multiset.mem_erase_of_ne hne).2 hb
      have ha' : b + 1 ∈ R.erase b := (Multiset.mem_erase_of_ne hne.symm).2 ha
      simp only [ha, if_true]
      rw [opE_chi_replace Q b l _ (hR.erase _) hb' hR.notMem_erase, Multiset.erase_comm,
        Multiset.cons_erase ha']
      by_cases hl : (l : Multiset ℕ) = R.erase b
      · rw [chi_count hl, chi_count hl, Multiset.count_eq_zero.2 hR.notMem_erase,
          Multiset.count_eq_one_of_mem (hR.erase _) ha']
        ring
      · rw [chi, if_neg hl, mul_zero, zero_add]
    · rw [if_neg hj, zero_add]
      by_cases hjR : j ∈ R
      · simp only [hjR, if_true]
        refine opE_chi l _ (hR.erase _) fun _ => ?_
        exact (Multiset.mem_erase_of_ne (Ne.symm hj)).2 ha
      · simp only [hjR, if_false, opE_zero]

/-- A row with both letters `b`, `b + 1`, or with neither, is killed by `opF b`. -/
theorem opF_chi : ∀ (l : List ℕ) (R : Multiset ℕ), R.Nodup → (b + 1 ∈ R → b ∈ R) →
    opF Q b (chi R) l = 0
  | [], _, _, _ => rfl
  | j :: l, R, hR, h => by
    by_cases ha : b + 1 ∈ R
    swap
    · exact opF_chi_of_notMem Q b _ R ha
    have hb := h ha
    have e : (fun w => chi (K := K) R (j :: w)) = fun w => if j ∈ R then chi (R.erase j) w else 0 :=
      funext fun w => chi_cons R j w
    have hne : b ≠ b + 1 := by omega
    rw [opF_cons, e, chi_cons, if_pos ha]
    by_cases hj : j = b
    · subst hj
      have hb' : j ∈ R.erase (j + 1) := (Multiset.mem_erase_of_ne hne).2 hb
      have ha' : j + 1 ∈ R.erase j := (Multiset.mem_erase_of_ne hne.symm).2 ha
      simp only [hb, if_true, if_neg hne, one_mul]
      rw [opF_chi_replace Q j l _ (hR.erase _) ha' hR.notMem_erase, Multiset.erase_comm,
        Multiset.cons_erase hb']
      by_cases hl : (l : Multiset ℕ) = R.erase (j + 1)
      · rw [chi_count hl, chi_count hl, Multiset.count_eq_zero.2 hR.notMem_erase,
          Multiset.count_eq_one_of_mem (hR.erase _) hb']
        ring
      · rw [chi, if_neg hl, mul_zero, zero_add]
    · rw [if_neg hj, zero_add]
      by_cases hjR : j ∈ R
      · simp only [hjR, if_true]
        rw [opF_chi l _ (hR.erase _) fun _ => (Multiset.mem_erase_of_ne (Ne.symm hj)).2 hb, mul_zero]
      · simp only [hjR, if_false, opF_zero, mul_zero]

/-! ### Several rows -/

theorem opE_append : ∀ (l : List ℕ) (v : List ℕ → K) (r : List ℕ),
    opE Q b v (l ++ r) = (-1) ^ r.count (b + 1) * (-Q) ^ r.count b * opE Q b (fun w => v (w ++ r)) l
      + opE Q b (fun w => v (l ++ w)) r
  | [], v, r => by simp [opE]
  | j :: l, v, r => by
    rw [List.cons_append, opE_cons, opE_append l, opE_cons, List.count_append, List.count_append]
    simp only [List.cons_append]
    split_ifs <;> ring

theorem opF_append : ∀ (l : List ℕ) (v : List ℕ → K) (r : List ℕ),
    opF Q b v (l ++ r) = (-1) ^ (r.count (b + 1) + r.count b) * opF Q b (fun w => v (w ++ r)) l
      + Q ^ l.count (b + 1) * opF Q b (fun w => v (l ++ w)) r
  | [], v, r => by simp [opF]
  | j :: l, v, r => by
    rw [List.cons_append, opF_cons, opF_append l, opF_cons, List.count_append, List.count_append]
    simp only [List.cons_append, List.count_cons, beq_iff_eq]
    split_ifs <;> first | (exfalso; omega) | ring

/-- The vector `ζ_l`: the product of `chi {0, …, l_j − 1}` over consecutive blocks. -/
def zeta : List ℕ → List ℕ → K
  | [], w => if w = [] then 1 else 0
  | a :: l, w => chi (Multiset.range a) (w.take a) * zeta l (w.drop a)

theorem zeta_append (a : ℕ) (l r w : List ℕ) (h : r.length = a) :
    zeta (K := K) (a :: l) (r ++ w) = chi (Multiset.range a) r * zeta l w := by
  subst h; simp [zeta]

theorem zeta_eq_zero_of_short (a : ℕ) (l w : List ℕ) (h : w.length < a) :
    zeta (K := K) (a :: l) w = 0 := by
  rw [zeta, chi, if_neg, zero_mul]
  intro e
  have := congrArg Multiset.card e
  simp at this; omega

theorem opE_zeta : ∀ (l : List ℕ), (∀ a ∈ l, b < a → b + 1 < a) → ∀ w, opE Q b (zeta l) w = 0
  | [], _, w => by
    match w with
    | [] => rfl
    | j :: w =>
      rw [opE_cons, opE_congr Q b (v := fun _ => 0) w fun _ _ => by simp [zeta], opE_zero]
      simp [zeta]
  | a :: l, h, w => by
    rcases lt_or_ge w.length a with hw | hw
    · rw [opE_congr Q b (v := fun _ => 0) w fun w' hw' =>
        zeta_eq_zero_of_short a l w' (hw'.trans_lt hw), opE_zero]
    · obtain ⟨r, w, rfl, hr⟩ : ∃ r w', w = r ++ w' ∧ r.length = a :=
        ⟨w.take a, w.drop a, (List.take_append_drop a w).symm, by simp [hw]⟩
      have h1 : opE Q b (fun w' => zeta (a :: l) (w' ++ w)) r = 0 := by
        rw [opE_congr Q b (v := fun w' => zeta l w * chi (Multiset.range a) w') r fun w' hw' => by
          rw [zeta_append a l w' w (hw'.trans hr), mul_comm], opE_smul,
          opE_chi Q b r _ (Multiset.nodup_range a) (by simpa using h a (by simp)), mul_zero]
      have h2 : opE Q b (fun w' => zeta (a :: l) (r ++ w')) w = 0 := by
        rw [show (fun w' => zeta (K := K) (a :: l) (r ++ w'))
            = fun w' => chi (Multiset.range a) r * zeta l w' from
          funext fun w' => zeta_append a l r w' hr, opE_smul,
          opE_zeta l (fun x hx => h x (by simp [hx])), mul_zero]
      rw [opE_append, h1, h2, mul_zero, add_zero]

theorem opF_zeta : ∀ (l : List ℕ) (w), opF Q b (zeta l) w = 0
  | [], w => by
    match w with
    | [] => rfl
    | j :: w =>
      rw [opF_cons, opF_congr Q b (v := fun _ => 0) w fun _ _ => by simp [zeta], opF_zero]
      simp [zeta]
  | a :: l, w => by
    rcases lt_or_ge w.length a with hw | hw
    · rw [opF_congr Q b (v := fun _ => 0) w fun w' hw' =>
        zeta_eq_zero_of_short a l w' (hw'.trans_lt hw), opF_zero]
    · obtain ⟨r, w, rfl, hr⟩ : ∃ r w', w = r ++ w' ∧ r.length = a :=
        ⟨w.take a, w.drop a, (List.take_append_drop a w).symm, by simp [hw]⟩
      have h1 : opF Q b (fun w' => zeta (a :: l) (w' ++ w)) r = 0 := by
        rw [opF_congr Q b (v := fun w' => zeta l w * chi (Multiset.range a) w') r fun w' hw' => by
          rw [zeta_append a l w' w (hw'.trans hr), mul_comm], opF_smul,
          opF_chi Q b r _ (Multiset.nodup_range a) (by simp; omega), mul_zero]
      have h2 : opF Q b (fun w' => zeta (a :: l) (r ++ w')) w = 0 := by
        rw [show (fun w' => zeta (K := K) (a :: l) (r ++ w'))
            = fun w' => chi (Multiset.range a) r * zeta l w' from
          funext fun w' => zeta_append a l r w' hr, opF_smul, opF_zeta l, mul_zero]
      rw [opF_append, h1, h2, mul_zero, mul_zero, add_zero]

/-! ### The support of `ζ_l` -/

/-- `ζ_l` is `0` on a word that misses a letter `< a` for a row length `a`. -/
theorem zeta_eq_zero_of_notMem : ∀ (l w : List ℕ) (x a : ℕ), a ∈ l → x < a → x ∉ w →
    zeta (K := K) l w = 0
  | [], _, _, _, h, _, _ => by simp at h
  | c :: l, w, x, a, h, hx, hw => by
    rw [zeta]
    rcases List.mem_cons.1 h with rfl | h
    · rw [chi, if_neg, zero_mul]
      intro e
      have : x ∈ (w.take a : Multiset ℕ) := e ▸ Multiset.mem_range.2 hx
      exact hw (List.mem_of_mem_take (Multiset.mem_coe.1 this))
    · rw [zeta_eq_zero_of_notMem l _ x a h hx fun h' => hw (List.mem_of_mem_drop h'), mul_zero]

end QOU.BraidKnot.RowWords
