/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# Content vectors: the Okounkov–Vershik "between" lemma

The Jucys–Murphy spectrum of `H_n(q)`, read as integer content vectors, obeys three local rules
(`CableJMSpectrumStep`): no two equal neighbours (`eq_zero_of_diag`), no `(c, c ± 1, c)`
(`eq_zero_of_row_col`), and closure under swapping neighbours whose contents differ by at least
two (intertwiner arrows, `CableIntertwinerUnits`). This file proves, as pure combinatorics, the
consequence that pins the spectrum down to genuine content vectors:

* `between`: between two equal entries `c` of such a vector both `c + 1` and `c − 1` occur.

The proof is by strong induction on the gap: a neighbour of an end that is far from `c` is swapped
out; otherwise both inner neighbours are `c ± 1`, and either they differ (done), the gap is two
(the `(c, c ± 1, c)` rule), or they are equal and the induction finds `c` strictly inside.

-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, Selecta Math. 2 (1996) 581–605, §5.
-/
import Mathlib.Tactic

namespace QOU.MassTheory.MTower.CableContentVectors

/-- Swap the entries at `k` and `k+1`. -/
def sw (k : ℕ) (v : ℕ → ℤ) : ℕ → ℤ := fun l => if l = k then v (k + 1) else if l = k + 1 then v k else v l

variable (n : ℕ) (S : Set (ℕ → ℤ))

/-- The local rules a Jucys–Murphy spectrum satisfies. -/
structure LocalRules : Prop where
  adj : ∀ v ∈ S, ∀ k, k + 1 < n → v k ≠ v (k + 1)
  rowcol : ∀ v ∈ S, ∀ k, k + 2 < n → v (k + 2) = v k → v (k + 1) ≠ v k + 1 ∧ v (k + 1) ≠ v k - 1
  swap : ∀ v ∈ S, ∀ k, k + 1 < n → 2 ≤ |v k - v (k + 1)| → sw k v ∈ S

variable {n S}

theorem sw_apply_of_lt {k l : ℕ} (v : ℕ → ℤ) (h : l < k) : sw k v l = v l := by
  unfold sw; rw [if_neg (by omega), if_neg (by omega)]

theorem sw_apply_of_gt {k l : ℕ} (v : ℕ → ℤ) (h : k + 1 < l) : sw k v l = v l := by
  unfold sw; rw [if_neg (by omega), if_neg (by omega)]

theorem sw_apply_left (k : ℕ) (v : ℕ → ℤ) : sw k v k = v (k + 1) := by simp [sw]

theorem sw_apply_right (k : ℕ) (v : ℕ → ℤ) : sw k v (k + 1) = v k := by simp [sw]

theorem two_le_abs {a b : ℤ} (h1 : a ≠ b) (h2 : a ≠ b + 1) (h3 : a ≠ b - 1) : 2 ≤ |b - a| := by
  rw [le_abs]; omega

/-- **Okounkov–Vershik, vector form.** In a set of integer vectors obeying the local rules
(no equal neighbours, no `(c, c ± 1, c)`, closed under swaps of entries at distance `≥ 2`),
between two equal entries `c` both `c + 1` and `c − 1` occur. -/
theorem between (hS : LocalRules n S) :
    ∀ d, ∀ v ∈ S, ∀ i j, 0 < d → j = i + d → j < n → v i = v j →
      (∃ k, i < k ∧ k < j ∧ v k = v i + 1) ∧ (∃ k, i < k ∧ k < j ∧ v k = v i - 1) := by
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
  intro v hv i j hd hj hjn hij
  -- `d = 1` is excluded by the neighbour rule
  have hd2 : 2 ≤ d := by
    by_contra h
    have : d = 1 := by omega
    subst this; subst hj
    exact hS.adj v hv i hjn hij
  have hx0 : v (i + 1) ≠ v i := fun h => hS.adj v hv i (by omega) h.symm
  have hy0 : v (j - 1) ≠ v i := by
    intro h
    have := hS.adj v hv (j - 1) (by omega)
    rw [show j - 1 + 1 = j by omega, h] at this
    exact this hij
  -- far left neighbour: swap it out and recurse
  by_cases hxf : v (i + 1) ≠ v i + 1 ∧ v (i + 1) ≠ v i - 1
  · have hw := hS.swap v hv i (by omega) (two_le_abs hx0 hxf.1 hxf.2)
    obtain ⟨⟨k, hk1, hk2, hk3⟩, ⟨l, hl1, hl2, hl3⟩⟩ := ih (d - 1) (by omega) (sw i v) hw (i + 1) j
      (by omega) (by omega) hjn (by rw [sw_apply_right, sw_apply_of_gt v (by omega)]; exact hij)
    rw [sw_apply_right, sw_apply_of_gt v (by omega)] at hk3 hl3
    exact ⟨⟨k, by omega, hk2, hk3⟩, ⟨l, by omega, hl2, hl3⟩⟩
  by_cases hyf : v (j - 1) ≠ v i + 1 ∧ v (j - 1) ≠ v i - 1
  · have hw := hS.swap v hv (j - 1) (by omega) (by
      rw [show j - 1 + 1 = j by omega, ← hij]
      have := two_le_abs hy0 hyf.1 hyf.2; rwa [abs_sub_comm] at this)
    obtain ⟨⟨k, hk1, hk2, hk3⟩, ⟨l, hl1, hl2, hl3⟩⟩ := ih (d - 1) (by omega) (sw (j - 1) v) hw i
      (j - 1) (by omega) (by omega) (by omega) (by
        rw [sw_apply_of_lt v (by omega), sw_apply_left, show j - 1 + 1 = j by omega]; exact hij)
    rw [sw_apply_of_lt v (by omega)] at hk3 hl3
    rw [sw_apply_of_lt v (by omega)] at hk3 hl3
    exact ⟨⟨k, hk1, by omega, hk3⟩, ⟨l, hl1, by omega, hl3⟩⟩
  -- both neighbours are `c ± 1`
  push_neg at hxf hyf
  have hx : v (i + 1) = v i + 1 ∨ v (i + 1) = v i - 1 := by
    by_cases h : v (i + 1) = v i + 1
    · exact Or.inl h
    · exact Or.inr (hxf h)
  have hy : v (j - 1) = v i + 1 ∨ v (j - 1) = v i - 1 := by
    by_cases h : v (j - 1) = v i + 1
    · exact Or.inl h
    · exact Or.inr (hyf h)
  -- an inner equal pair at `i+1, j-1` produces `c` strictly inside; recurse on `(i, k)`
  have inner : v (i + 1) = v (j - 1) → 3 ≤ d → (∃ k, i + 1 < k ∧ k < j - 1 ∧ v k = v i) →
      (∃ k, i < k ∧ k < j ∧ v k = v i + 1) ∧ (∃ k, i < k ∧ k < j ∧ v k = v i - 1) := by
    rintro - - ⟨k, hk1, hk2, hk3⟩
    obtain ⟨⟨a, ha1, ha2, ha3⟩, ⟨b, hb1, hb2, hb3⟩⟩ :=
      ih (k - i) (by omega) v hv i k (by omega) (by omega) (by omega) hk3.symm
    exact ⟨⟨a, ha1, by omega, ha3⟩, ⟨b, hb1, by omega, hb3⟩⟩
  have hrow : d = 2 → v (i + 1) ≠ v i + 1 ∧ v (i + 1) ≠ v i - 1 := by
    intro h2
    have := hS.rowcol v hv i (by omega) (by rw [show i + 2 = j by omega]; exact hij.symm)
    exact this
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · by_cases hd3 : d = 2
    · exact absurd hx (hrow hd3).1
    obtain ⟨-, ⟨k, hk1, hk2, hk3⟩⟩ := ih (d - 2) (by omega) v hv (i + 1) (j - 1) (by omega)
      (by omega) (by omega) (hx.trans hy.symm)
    exact inner (hx.trans hy.symm) (by omega) ⟨k, hk1, hk2, by rw [hk3, hx]; ring⟩
  · exact ⟨⟨i + 1, by omega, by omega, hx⟩, ⟨j - 1, by omega, by omega, hy⟩⟩
  · exact ⟨⟨j - 1, by omega, by omega, hy⟩, ⟨i + 1, by omega, by omega, hx⟩⟩
  · by_cases hd3 : d = 2
    · exact absurd hx (hrow hd3).2
    obtain ⟨⟨k, hk1, hk2, hk3⟩, -⟩ := ih (d - 2) (by omega) v hv (i + 1) (j - 1) (by omega)
      (by omega) (by omega) (hx.trans hy.symm)
    exact inner (hx.trans hy.symm) (by omega) ⟨k, hk1, hk2, by rw [hk3, hx]; ring⟩


/-- **Content vectors** of length `n` (Okounkov–Vershik): start at `0`; each later entry is a
neighbour of an earlier one; between two equal entries both neighbours occur. -/
def IsCont (n : ℕ) (v : ℕ → ℤ) : Prop :=
  v 0 = 0 ∧ (∀ k, 0 < k → k < n → ∃ i < k, v i = v k + 1 ∨ v i = v k - 1) ∧
    ∀ i j, i < j → j < n → v i = v j →
      (∃ k, i < k ∧ k < j ∧ v k = v i + 1) ∧ (∃ k, i < k ∧ k < j ∧ v k = v i - 1)

/-- The entries of a content vector fill an interval through `0`. -/
theorem IsCont.interval {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) :
    ∀ k, k < n → ∀ x : ℤ, min 0 (v k) ≤ x → x ≤ max 0 (v k) → ∃ i ≤ k, v i = x := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro hk x hx1 hx2
  by_cases hxk : x = v k
  · exact ⟨k, le_rfl, hxk.symm⟩
  rcases Nat.eq_zero_or_pos k with rfl | hk0
  · refine ⟨0, le_rfl, ?_⟩; rw [hv.1] at hx1 hx2 ⊢; simp at hx1 hx2; omega
  obtain ⟨i, hi, hvi⟩ := hv.2.1 k hk0 hk
  obtain ⟨j, hj, hvj⟩ := ih i hi (by omega) x (by
      rcases hvi with h | h <;> rw [h] <;> simp only [min_le_iff, le_max_iff] at hx1 hx2 ⊢ <;> omega)
    (by rcases hvi with h | h <;> rw [h] <;> simp only [min_le_iff, le_max_iff] at hx1 hx2 ⊢ <;> omega)
  exact ⟨j, by omega, hvj⟩

/-- The `k`-th entry of a content vector lies in `[−k, k]`. -/
theorem IsCont.abs_le {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) : ∀ k < n, |v k| ≤ k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro hk
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · simp [hv.1]
    obtain ⟨i, hi, hvi⟩ := hv.2.1 k hk0 hk
    have := ih i hi (by omega)
    rw [_root_.abs_le] at this ⊢
    constructor <;> rcases hvi with h | h <;> omega

/-- Neighbouring entries of a content vector differ. -/
theorem IsCont.adj_ne {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) {k : ℕ} (hk : k + 1 < n) :
    v k ≠ v (k + 1) := by
  intro h
  obtain ⟨⟨j, hj1, hj2, -⟩, -⟩ := hv.2.2 k (k + 1) (by omega) hk h
  omega

/-- **Addable contents are never adjacent.** A content vector cannot be extended both by `c`
and by `c + 1`. -/
theorem not_adjacent_nodes {n : ℕ} {v w : ℕ → ℤ} (hvw : ∀ i < n, v i = w i) {c : ℤ}
    (hv : IsCont (n + 1) v) (hw : IsCont (n + 1) w) (hvn : v n = c) (hwn : w n = c + 1) : False := by
  have hn : 0 < n := by
    by_contra h; have : n = 0 := by omega
    subst this; have := hv.1; have := hw.1; omega
  -- every `c` below `n` is followed (before `n`) by a `c + 1`, and vice versa
  have hc : ∀ i < n, v i = c → ∃ k, i < k ∧ k < n ∧ v k = c + 1 := by
    intro i hi hvi
    obtain ⟨⟨k, hk1, hk2, hk3⟩, -⟩ := hv.2.2 i n hi (by omega) (by rw [hvi, hvn])
    exact ⟨k, hk1, hk2, by rw [hk3, hvi]⟩
  have hc1 : ∀ i < n, v i = c + 1 → ∃ k, i < k ∧ k < n ∧ v k = c := by
    intro i hi hvi
    obtain ⟨-, ⟨k, hk1, hk2, hk3⟩⟩ := hw.2.2 i n hi (by omega) (by rw [← hvw i hi, hvi, hwn])
    exact ⟨k, hk1, hk2, by rw [hvw k (by omega), hk3, ← hvw i hi, hvi]; ring⟩
  by_cases hex : ∃ i < n, v i = c ∨ v i = c + 1
  · -- the last such position gives a contradiction
    let P := (Finset.range n).filter (fun i => v i = c ∨ v i = c + 1)
    have hP : P.Nonempty := by
      obtain ⟨i, hi, h⟩ := hex; exact ⟨i, Finset.mem_filter.2 ⟨Finset.mem_range.2 hi, h⟩⟩
    set m := P.max' hP
    have hm := Finset.mem_filter.1 (P.max'_mem hP)
    have hmn := Finset.mem_range.1 hm.1
    rcases hm.2 with h | h
    · obtain ⟨k, hk1, hk2, hk3⟩ := hc m hmn h
      have := P.le_max' k (Finset.mem_filter.2 ⟨Finset.mem_range.2 hk2, Or.inr hk3⟩); omega
    · obtain ⟨k, hk1, hk2, hk3⟩ := hc1 m hmn h
      have := P.le_max' k (Finset.mem_filter.2 ⟨Finset.mem_range.2 hk2, Or.inl hk3⟩); omega
  · push_neg at hex
    obtain ⟨i, hi, hvi⟩ := hv.2.1 n hn (by omega)
    obtain ⟨j, hj, hwj⟩ := hw.2.1 n hn (by omega)
    rw [hvn] at hvi; rw [hwn, ← hvw j hj] at hwj
    have hi' : v i = c - 1 := by have := (hex i hi).2; rcases hvi with h | h <;> omega
    have hj' : v j = c + 2 := by have := (hex j hj).1; rcases hwj with h | h <;> omega
    rcases le_or_gt 0 c with h0 | h0
    · obtain ⟨k, hk, hvk⟩ := hv.interval j (by omega) c (by rw [hj']; simp only [min_le_iff]; omega)
        (by rw [hj']; simp only [le_max_iff]; omega)
      exact (hex k (by omega)).1 hvk
    · obtain ⟨k, hk, hvk⟩ := hv.interval i (by omega) c (by rw [hi']; simp only [min_le_iff]; omega)
        (by rw [hi']; simp only [le_max_iff]; omega)
      exact (hex k (by omega)).1 hvk

/-- Bounded pieces of `IsCont`, each decidable. -/
def ContNb (n : ℕ) (v : ℕ → ℤ) : Prop := ∀ k < n, 0 < k → ∃ i < k, v i = v k + 1 ∨ v i = v k - 1

/-- Between equal entries a `c + 1` occurs. -/
def ContUp (n : ℕ) (v : ℕ → ℤ) : Prop := ∀ j < n, ∀ i < j, v i = v j → ∃ k < j, i < k ∧ v k = v i + 1

/-- Between equal entries a `c − 1` occurs. -/
def ContDn (n : ℕ) (v : ℕ → ℤ) : Prop := ∀ j < n, ∀ i < j, v i = v j → ∃ k < j, i < k ∧ v k = v i - 1

instance (n : ℕ) : DecidablePred (ContNb n) := fun _ => by unfold ContNb; infer_instance
instance (n : ℕ) : DecidablePred (ContUp n) := fun _ => by unfold ContUp; infer_instance
instance (n : ℕ) : DecidablePred (ContDn n) := fun _ => by unfold ContDn; infer_instance

theorem isCont_iff_bounded {n : ℕ} {v : ℕ → ℤ} :
    IsCont n v ↔ v 0 = 0 ∧ ContNb n v ∧ ContUp n v ∧ ContDn n v := by
  constructor
  · rintro ⟨h0, h1, h2⟩
    refine ⟨h0, fun k hk hk0 => h1 k hk0 hk, fun j hj i hij hv => ?_, fun j hj i hij hv => ?_⟩
    · obtain ⟨⟨a, ha1, ha2, ha3⟩, -⟩ := h2 i j hij hj hv; exact ⟨a, ha2, ha1, ha3⟩
    · obtain ⟨-, ⟨a, ha1, ha2, ha3⟩⟩ := h2 i j hij hj hv; exact ⟨a, ha2, ha1, ha3⟩
  · rintro ⟨h0, h1, h2, h3⟩
    refine ⟨h0, fun k hk0 hk => h1 k hk hk0, fun i j hij hj hv => ⟨?_, ?_⟩⟩
    · obtain ⟨a, ha1, ha2, ha3⟩ := h2 j hj i hij hv; exact ⟨a, ha2, ha1, ha3⟩
    · obtain ⟨a, ha1, ha2, ha3⟩ := h3 j hj i hij hv; exact ⟨a, ha2, ha1, ha3⟩

instance (n : ℕ) : DecidablePred (IsCont n) := fun v =>
  decidable_of_iff' _ (isCont_iff_bounded (n := n) (v := v))

/-- An entry at distance `≥ 2` from every earlier entry can be swapped to the front. -/
theorem move_left (hS : LocalRules n S) :
    ∀ k, ∀ v ∈ S, k < n → (∀ i < k, 2 ≤ |v i - v k|) → ∃ v' ∈ S, v' 0 = v k := by
  intro k
  induction k with
  | zero => intro v hv _ _; exact ⟨v, hv, rfl⟩
  | succ k ih =>
    intro v hv hk hfar
    have hsw := hS.swap v hv k hk (hfar k (by omega))
    obtain ⟨v', hv', h0⟩ := ih (sw k v) hsw (by omega) (fun i hi => by
      rw [sw_apply_of_lt _ hi, sw_apply_left]; exact hfar i (by omega))
    exact ⟨v', hv', by rw [h0, sw_apply_left]⟩

/-- **Okounkov–Vershik.** A set of vectors obeying the local rules whose members all start at `0`
consists of content vectors. -/
theorem isCont_of_localRules (hS : LocalRules n S) (h0 : ∀ v ∈ S, v 0 = 0) {v : ℕ → ℤ}
    (hv : v ∈ S) : IsCont n v := by
  refine ⟨h0 v hv, fun k hk0 hk => ?_, fun i j hij hj hvij =>
    between hS (j - i) v hv i j (by omega) (by omega) hj hvij⟩
  by_contra hno
  push_neg at hno
  have hfar : ∀ i < k, 2 ≤ |v i - v k| := by
    intro i hi
    have hne : v k ≠ v i := by
      intro he
      obtain ⟨⟨a, ha1, ha2, ha3⟩, -⟩ := between hS (k - i) v hv i k (by omega) (by omega) hk he.symm
      exact (hno a (by omega)).1 (by rw [ha3, he])
    exact two_le_abs hne (fun h => (hno i hi).2 (by omega)) (fun h => (hno i hi).1 (by omega))
  obtain ⟨v', hv', hv'0⟩ := move_left hS k v hv hk hfar
  have := hfar 0 hk0
  rw [h0 v hv, ← hv'0, h0 v' hv'] at this
  simp at this

theorem sw_sw (k : ℕ) (v : ℕ → ℤ) : sw k (sw k v) = v := by
  funext l
  by_cases h1 : l = k
  · subst h1; rw [sw_apply_left, sw_apply_right]
  by_cases h2 : l = k + 1
  · subst h2; rw [sw_apply_right, sw_apply_left]
  · unfold sw; rw [if_neg h1, if_neg h2, if_neg h1, if_neg h2]

/-- Prefixes of content vectors are content vectors. -/
theorem IsCont.mono {m k : ℕ} {v : ℕ → ℤ} (hv : IsCont m v) (hk : k ≤ m) : IsCont k v :=
  ⟨hv.1, fun i hi0 hi => hv.2.1 i hi0 (by omega), fun i j hij hj h => hv.2.2 i j hij (by omega) h⟩

/-- **Swapping neighbouring contents `c, c ± 1` leaves the content vectors.** -/
theorem not_isCont_sw {m k : ℕ} {v : ℕ → ℤ} (hv : IsCont m v) (hk : k + 1 < m)
    (h1 : v (k + 1) = v k + 1 ∨ v (k + 1) = v k - 1) : ¬ IsCont m (sw k v) := by
  intro hw
  have hv' := hv.mono (k := k + 1) (by omega)
  have hw' := hw.mono (k := k + 1) (by omega)
  have hagree : ∀ i < k, v i = sw k v i := fun i hi => (sw_apply_of_lt v hi).symm
  rcases h1 with h | h
  · exact not_adjacent_nodes hagree hv' hw' rfl (by rw [sw_apply_left, h])
  · exact not_adjacent_nodes (fun i hi => (hagree i hi).symm) hw' hv' (sw_apply_left k v)
      (by rw [h]; ring)

end QOU.MassTheory.MTower.CableContentVectors
