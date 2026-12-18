import MathlibExt.CitedLatticeCounts

/-!
# F8's FCC simplex bond count, for every `R`

`ordBonds (tet R)` counts ordered nearest-neighbour pairs (the 12 roots of `A₃`) among the FCC
simplex sites `tet R` (F8, `computations/probes/mtower/f8_fcc_counts.lean`, branch
`claude/mtower-f8-tower-network`; `isNN` and `ordBonds` are F8's definitions). F8 had
`ordBonds (tet R) = 2·R(R+1)(R+2)` for `R ≤ 4` by kernel enumeration; `tet_bonds` proves it for
every `R`.

Proof: in lattice coordinates `(a,b,c)` (site `a(1,1,0)+b(1,0,1)+c(0,1,1)`), two sites are nearest
neighbours iff they differ by one of the twelve vectors `±e_x`, `e_x − e_y` (`isNN_iff`, `D`). So
the degree of a site inside the simplex is `3·[a+b+c+1 ≤ R] + 3·([a≥1]+[b≥1]+[c≥1])` (`degree`),
and each of the four resulting counts is a tetrahedral number `C(R+2,3)` (`box_count`).
Sorry-free; standard axioms.
-/

namespace MathlibExt.CitedLattice

open Finset

def isNN (p r : ℕ × ℕ × ℕ) : Bool :=
  let a := ad p.1 r.1; let b := ad p.2.1 r.2.1; let c := ad p.2.2 r.2.2
  a ≤ 1 && b ≤ 1 && c ≤ 1 && a + b + c == 2

def ordBonds (S : List (ℕ × ℕ × ℕ)) : ℕ :=
  S.foldl (fun acc p => acc + S.countP fun r => isNN p r) 0

/-! ### Bridges -/

theorem foldl_add {α : Type*} (f : α → ℕ) : ∀ (L : List α) (acc : ℕ),
    L.foldl (fun acc p => acc + f p) acc = acc + (L.map f).sum
  | [], acc => by simp
  | x :: L, acc => by simp [foldl_add f L, add_assoc]

theorem sum_flatMap {α β : Type*} (L : List α) (f : α → List β) (g : β → ℕ) :
    ((L.flatMap f).map g).sum = (L.map fun x => ((f x).map g).sum).sum := by
  induction L with
  | nil => simp
  | cons x L ih => simp [List.flatMap_cons, ih]

/-- The lattice embedding `(a,b,c) ↦ a(1,1,0) + b(1,0,1) + c(0,1,1)`. -/
def emb (a b c : ℕ) : ℕ × ℕ × ℕ := (a + b, a + c, b + c)

/-- Sum of `g` over the simplex list, as a nested Finset sum. -/
theorem tet_sum_eq (R : ℕ) (g : ℕ × ℕ × ℕ → ℕ) :
    ((tet R).map g).sum = ∑ a ∈ range (R + 1), ∑ b ∈ range (R + 1 - a),
      ∑ c ∈ range (R + 1 - a - b), g (emb a b c) := by
  rw [tet, sum_flatMap, list_sum_map_range]
  refine sum_congr rfl fun a _ => ?_
  rw [sum_flatMap, list_sum_map_range]
  refine sum_congr rfl fun b _ => ?_
  rw [List.map_map, list_sum_map_range]
  rfl

theorem ordBonds_tet (R : ℕ) :
    ordBonds (tet R) = ∑ a ∈ range (R + 1), ∑ b ∈ range (R + 1 - a),
      ∑ c ∈ range (R + 1 - a - b), ∑ a' ∈ range (R + 1), ∑ b' ∈ range (R + 1 - a'),
        ∑ c' ∈ range (R + 1 - a' - b'), (if isNN (emb a b c) (emb a' b' c') then 1 else 0) := by
  rw [ordBonds, foldl_add, zero_add, tet_sum_eq]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => ?_
  rw [countP_eq_sum, tet_sum_eq]

/-! ### The twelve lattice directions -/

/-- Direction `i` sends `(a,b,c)` to `(a',b',c')`: `±e_x` and `e_x − e_y` in the lattice basis. -/
def D : Fin 12 → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Prop
  | 0, a, b, c, a', b', c' => a' = a + 1 ∧ b' = b ∧ c' = c
  | 1, a, b, c, a', b', c' => a' = a ∧ b' = b + 1 ∧ c' = c
  | 2, a, b, c, a', b', c' => a' = a ∧ b' = b ∧ c' = c + 1
  | 3, a, b, c, a', b', c' => a' + 1 = a ∧ b' = b ∧ c' = c
  | 4, a, b, c, a', b', c' => a' = a ∧ b' + 1 = b ∧ c' = c
  | 5, a, b, c, a', b', c' => a' = a ∧ b' = b ∧ c' + 1 = c
  | 6, a, b, c, a', b', c' => a' = a + 1 ∧ b' + 1 = b ∧ c' = c
  | 7, a, b, c, a', b', c' => a' + 1 = a ∧ b' = b + 1 ∧ c' = c
  | 8, a, b, c, a', b', c' => a' = a + 1 ∧ b' = b ∧ c' + 1 = c
  | 9, a, b, c, a', b', c' => a' + 1 = a ∧ b' = b ∧ c' = c + 1
  | 10, a, b, c, a', b', c' => a' = a ∧ b' = b + 1 ∧ c' + 1 = c
  | 11, a, b, c, a', b', c' => a' = a ∧ b' + 1 = b ∧ c' = c + 1

instance instDecidableD (i : Fin 12) (a b c a' b' c' : ℕ) : Decidable (D i a b c a' b' c') :=
  match i with
  | ⟨0, _⟩ | ⟨1, _⟩ | ⟨2, _⟩ | ⟨3, _⟩ | ⟨4, _⟩ | ⟨5, _⟩
  | ⟨6, _⟩ | ⟨7, _⟩ | ⟨8, _⟩ | ⟨9, _⟩ | ⟨10, _⟩ | ⟨11, _⟩ => by dsimp [D]; infer_instance
  | ⟨_ + 12, h⟩ => absurd h (by omega)

set_option maxHeartbeats 2000000 in
theorem D_unique (a b c a' b' c' : ℕ) (i j : Fin 12) (hi : D i a b c a' b' c')
    (hj : D j a b c a' b' c') : i = j := by
  fin_cases i <;> fin_cases j <;> simp only [D] at hi hj <;> first | rfl | omega

theorem isNN_iff (a b c a' b' c' : ℕ) :
    isNN (emb a b c) (emb a' b' c') = true ↔ ∃ i, D i a b c a' b' c' := by
  constructor
  · intro h
    simp only [isNN, emb, ad, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
    replace h1 := of_decide_eq_true h1
    replace h2 := of_decide_eq_true h2
    replace h3 := of_decide_eq_true h3
    have hu : a' + b' = a + b + 1 ∨ a' + b' = a + b ∨ a' + b' + 1 = a + b := by omega
    have hv : a' + c' = a + c + 1 ∨ a' + c' = a + c ∨ a' + c' + 1 = a + c := by omega
    have hw : b' + c' = b + c + 1 ∨ b' + c' = b + c ∨ b' + c' + 1 = b + c := by omega
    rcases hu with hu | hu | hu <;> rcases hv with hv | hv | hv <;> rcases hw with hw | hw | hw <;>
      first
      | omega
      | exact ⟨0, by simp only [D]; omega⟩ | exact ⟨1, by simp only [D]; omega⟩
      | exact ⟨2, by simp only [D]; omega⟩ | exact ⟨3, by simp only [D]; omega⟩
      | exact ⟨4, by simp only [D]; omega⟩ | exact ⟨5, by simp only [D]; omega⟩
      | exact ⟨6, by simp only [D]; omega⟩ | exact ⟨7, by simp only [D]; omega⟩
      | exact ⟨8, by simp only [D]; omega⟩ | exact ⟨9, by simp only [D]; omega⟩
      | exact ⟨10, by simp only [D]; omega⟩ | exact ⟨11, by simp only [D]; omega⟩
  · rintro ⟨i, hi⟩
    fin_cases i <;> simp only [D] at hi <;>
      simp only [isNN, emb, ad, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] <;>
      refine ⟨⟨⟨decide_eq_true ?_, decide_eq_true ?_⟩, decide_eq_true ?_⟩, ?_⟩ <;> omega

/-- (A) The neighbour indicator is the sum of the twelve direction indicators. -/
theorem isNN_ind (a b c a' b' c' : ℕ) :
    (if isNN (emb a b c) (emb a' b' c') then 1 else 0)
      = ∑ i : Fin 12, (if D i a b c a' b' c' then 1 else 0) := by
  by_cases h : isNN (emb a b c) (emb a' b' c') = true
  · obtain ⟨i, hi⟩ := (isNN_iff a b c a' b' c').mp h
    rw [if_pos h, sum_eq_single i (fun j _ hj => if_neg fun hD => hj (D_unique _ _ _ _ _ _ j i hD hi))
      (fun h' => absurd (mem_univ i) h'), if_pos hi]
  · rw [if_neg h]
    refine (sum_eq_zero fun i _ => if_neg fun hD => h ((isNN_iff a b c a' b' c').mpr ⟨i, hD⟩)).symm

/-! ### (B) simplex sums as box sums -/

theorem range_trunc (n m : ℕ) (hm : m ≤ n) (g : ℕ → ℕ) :
    ∑ k ∈ range (m + 1), g k = ∑ k ∈ range (n + 1), (if k ≤ m then g k else 0) :=
  (sum_trunc n m hm g).symm

theorem simplex_box (R : ℕ) (f : ℕ → ℕ → ℕ → ℕ) :
    ∑ a ∈ range (R + 1), ∑ b ∈ range (R + 1 - a), ∑ c ∈ range (R + 1 - a - b), f a b c
      = ∑ a ∈ range (R + 1), ∑ b ∈ range (R + 1), ∑ c ∈ range (R + 1),
          (if a + b + c ≤ R then f a b c else 0) := by
  refine sum_congr rfl fun a ha => ?_
  have haR := Nat.lt_succ_iff.mp (mem_range.mp ha)
  rw [show R + 1 - a = (R - a) + 1 by omega, range_trunc R (R - a) (by omega)]
  refine sum_congr rfl fun b hb => ?_
  split_ifs with hab
  · rw [show R - a + 1 - b = (R - a - b) + 1 by omega, range_trunc R (R - a - b) (by omega)]
    exact sum_congr rfl fun c _ => by split_ifs <;> first | rfl | omega
  · exact (sum_eq_zero fun c _ => if_neg (by omega)).symm

/-! ### (C) each direction collapses to one point -/

/-- Target of direction `i` from `(a,b,c)`. -/
def tgt : Fin 12 → ℕ → ℕ → ℕ → ℕ × ℕ × ℕ
  | 0, a, b, c => (a + 1, b, c) | 1, a, b, c => (a, b + 1, c) | 2, a, b, c => (a, b, c + 1)
  | 3, a, b, c => (a - 1, b, c) | 4, a, b, c => (a, b - 1, c) | 5, a, b, c => (a, b, c - 1)
  | 6, a, b, c => (a + 1, b - 1, c) | 7, a, b, c => (a - 1, b + 1, c)
  | 8, a, b, c => (a + 1, b, c - 1) | 9, a, b, c => (a - 1, b, c + 1)
  | 10, a, b, c => (a, b + 1, c - 1) | 11, a, b, c => (a, b - 1, c + 1)

/-- Validity (no coordinate goes below `0`). -/
def vld : Fin 12 → ℕ → ℕ → ℕ → Prop
  | 0, _, _, _ => True | 1, _, _, _ => True | 2, _, _, _ => True
  | 3, a, _, _ => 1 ≤ a | 4, _, b, _ => 1 ≤ b | 5, _, _, c => 1 ≤ c
  | 6, _, b, _ => 1 ≤ b | 7, a, _, _ => 1 ≤ a | 8, _, _, c => 1 ≤ c
  | 9, a, _, _ => 1 ≤ a | 10, _, _, c => 1 ≤ c | 11, _, b, _ => 1 ≤ b

instance instDecidableVld (i : Fin 12) (a b c : ℕ) : Decidable (vld i a b c) :=
  match i with
  | ⟨0, _⟩ | ⟨1, _⟩ | ⟨2, _⟩ | ⟨3, _⟩ | ⟨4, _⟩ | ⟨5, _⟩
  | ⟨6, _⟩ | ⟨7, _⟩ | ⟨8, _⟩ | ⟨9, _⟩ | ⟨10, _⟩ | ⟨11, _⟩ => by dsimp [vld]; infer_instance
  | ⟨_ + 12, h⟩ => absurd h (by omega)

theorem D_iff (i : Fin 12) (a b c a' b' c' : ℕ) :
    D i a b c a' b' c' ↔ (a' = (tgt i a b c).1 ∧ b' = (tgt i a b c).2.1 ∧ c' = (tgt i a b c).2.2)
      ∧ vld i a b c := by
  fin_cases i <;> simp only [D, tgt, vld, and_true] <;> omega

theorem sum_single (N x : ℕ) (f : ℕ → ℕ) (h : ∀ a, a ≠ x → f a = 0) :
    ∑ a ∈ range N, f a = if x < N then f x else 0 := by
  split_ifs with hx
  · exact sum_eq_single_of_mem x (mem_range.mpr hx) fun a _ ha => h a ha
  · exact sum_eq_zero fun a ha => h a (by have := mem_range.mp ha; omega)

theorem triple_delta (x y z N : ℕ) (F : ℕ → ℕ → ℕ → ℕ) :
    ∑ a' ∈ range N, ∑ b' ∈ range N, ∑ c' ∈ range N,
      (if a' = x ∧ b' = y ∧ c' = z then F a' b' c' else 0)
      = if x < N ∧ y < N ∧ z < N then F x y z else 0 := by
  rw [sum_single N x _ fun a ha => sum_eq_zero fun b _ => sum_eq_zero fun c _ =>
    if_neg fun h => ha h.1]
  rw [sum_single N y _ fun b hb => sum_eq_zero fun c _ => if_neg fun h => hb h.2.1]
  rw [sum_single N z _ fun c hc => if_neg fun h => hc h.2.2]
  by_cases hx : x < N <;> by_cases hy : y < N <;> by_cases hz : z < N <;> simp [hx, hy, hz]

/-- Per-direction contribution, as a closed form (for `a + b + c ≤ R`). -/
def dval : Fin 12 → ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, a, b, c, R => if a + b + c + 1 ≤ R then 1 else 0
  | 1, a, b, c, R => if a + b + c + 1 ≤ R then 1 else 0
  | 2, a, b, c, R => if a + b + c + 1 ≤ R then 1 else 0
  | 3, a, _, _, _ => if 1 ≤ a then 1 else 0 | 4, _, b, _, _ => if 1 ≤ b then 1 else 0
  | 5, _, _, c, _ => if 1 ≤ c then 1 else 0 | 6, _, b, _, _ => if 1 ≤ b then 1 else 0
  | 7, a, _, _, _ => if 1 ≤ a then 1 else 0 | 8, _, _, c, _ => if 1 ≤ c then 1 else 0
  | 9, a, _, _, _ => if 1 ≤ a then 1 else 0 | 10, _, _, c, _ => if 1 ≤ c then 1 else 0
  | 11, _, b, _, _ => if 1 ≤ b then 1 else 0

theorem dir_sum (i : Fin 12) (R a b c : ℕ) (hs : a + b + c ≤ R) :
    ∑ a' ∈ range (R + 1), ∑ b' ∈ range (R + 1), ∑ c' ∈ range (R + 1),
      (if a' + b' + c' ≤ R then (if D i a b c a' b' c' then 1 else 0) else 0) = dval i a b c R := by
  have hpt : ∀ a' b' c', (if a' + b' + c' ≤ R then (if D i a b c a' b' c' then 1 else 0) else 0)
      = if a' = (tgt i a b c).1 ∧ b' = (tgt i a b c).2.1 ∧ c' = (tgt i a b c).2.2 then
          (if vld i a b c ∧ (tgt i a b c).1 + (tgt i a b c).2.1 + (tgt i a b c).2.2 ≤ R then 1 else 0)
        else 0 := by
    intro a' b' c'
    simp only [D_iff]
    by_cases ht : a' = (tgt i a b c).1 ∧ b' = (tgt i a b c).2.1 ∧ c' = (tgt i a b c).2.2
    · obtain ⟨h1, h2, h3⟩ := ht
      subst h1 h2 h3
      simp only [true_and, and_self, if_true]
      by_cases hv : vld i a b c <;> by_cases hR : (tgt i a b c).1 + (tgt i a b c).2.1
        + (tgt i a b c).2.2 ≤ R <;> simp [hv, hR]
    · simp only [ht, false_and, if_false, ite_self]
  simp only [hpt]
  rw [triple_delta]
  -- Lean v4.35 port: `split_ifs` no longer rewrites these `if`s; close them with `if_congr`/`if_neg`.
  fin_cases i <;> simp only [tgt, vld, dval, true_and] <;> clear hpt <;> split_ifs <;> (try simp_all) <;>
    first | omega | exact if_congr (by omega) rfl rfl | (rw [if_neg (by omega), if_neg (by omega)])

theorem dval_sum (R a b c : ℕ) :
    ∑ i : Fin 12, dval i a b c R
      = 3 * (if a + b + c + 1 ≤ R then 1 else 0)
        + 3 * ((if 1 ≤ a then 1 else 0) + (if 1 ≤ b then 1 else 0) + (if 1 ≤ c then 1 else 0)) := by
  rw [Finset.sum_fin_eq_sum_range]
  simp only [sum_range_succ, sum_range_zero]
  simp [dval]
  split_ifs <;> omega

/-! ### (D) degrees and the total -/

/-- Degree of a simplex point inside the simplex. -/
theorem degree (R a b c : ℕ) (hs : a + b + c ≤ R) :
    ∑ a' ∈ range (R + 1), ∑ b' ∈ range (R + 1 - a'), ∑ c' ∈ range (R + 1 - a' - b'),
      (if isNN (emb a b c) (emb a' b' c') then 1 else 0)
      = 3 * (if a + b + c + 1 ≤ R then 1 else 0)
        + 3 * ((if 1 ≤ a then 1 else 0) + (if 1 ≤ b then 1 else 0) + (if 1 ≤ c then 1 else 0)) := by
  rw [simplex_box R (fun a' b' c' => if isNN (emb a b c) (emb a' b' c') then 1 else 0)]
  have hpt : ∀ a' b' c', (if a' + b' + c' ≤ R then
      (if isNN (emb a b c) (emb a' b' c') then 1 else 0) else 0)
      = ∑ i : Fin 12, (if a' + b' + c' ≤ R then (if D i a b c a' b' c' then 1 else 0) else 0) := by
    intro a' b' c'
    by_cases h : a' + b' + c' ≤ R
    · simp only [h, if_true]; exact isNN_ind a b c a' b' c'
    · simp only [h, if_false, sum_const_zero]
  simp only [hpt]
  calc _ = ∑ a' ∈ range (R + 1), ∑ b' ∈ range (R + 1), ∑ i : Fin 12, ∑ c' ∈ range (R + 1),
        (if a' + b' + c' ≤ R then (if D i a b c a' b' c' then 1 else 0) else 0) :=
        sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_comm
    _ = ∑ a' ∈ range (R + 1), ∑ i : Fin 12, ∑ b' ∈ range (R + 1), ∑ c' ∈ range (R + 1),
        (if a' + b' + c' ≤ R then (if D i a b c a' b' c' then 1 else 0) else 0) :=
        sum_congr rfl fun _ _ => sum_comm
    _ = ∑ i : Fin 12, ∑ a' ∈ range (R + 1), ∑ b' ∈ range (R + 1), ∑ c' ∈ range (R + 1),
        (if a' + b' + c' ≤ R then (if D i a b c a' b' c' then 1 else 0) else 0) := sum_comm
    _ = ∑ i : Fin 12, dval i a b c R := sum_congr rfl fun i _ => dir_sum i R a b c hs
    _ = _ := dval_sum R a b c

theorem range_shrink (N m : ℕ) (hm : m < N) (g : ℕ → ℕ) (hg : ∀ a, m < a → g a = 0) :
    ∑ a ∈ range N, g a = ∑ a ∈ range (m + 1), g a := by
  obtain ⟨N', rfl⟩ : ∃ N', N = N' + 1 := ⟨N - 1, by omega⟩
  rw [← sum_trunc N' m (by omega) g]
  exact sum_congr rfl fun a _ => by
    split_ifs with h
    · rfl
    · exact hg a (by omega)

/-- Box count: `6 · #{a < N₁, b < N₂, c < N₃ : a + b + c ≤ m} = (m+1)(m+2)(m+3)` when every
`Nᵢ > m`. -/
theorem box_count (m N₁ N₂ N₃ : ℕ) (h₁ : m < N₁) (h₂ : m < N₂) (h₃ : m < N₃) :
    6 * ∑ a ∈ range N₁, ∑ b ∈ range N₂, ∑ c ∈ range N₃, (if a + b + c ≤ m then 1 else 0)
      = (m + 1) * (m + 2) * (m + 3) := by
  have e₃ : ∀ a b, ∑ c ∈ range N₃, (if a + b + c ≤ m then 1 else 0)
      = ∑ c ∈ range (m + 1), (if a + b + c ≤ m then 1 else 0) :=
    fun a b => range_shrink N₃ m h₃ _ fun c hc => if_neg (by omega)
  have e₂ : ∀ a, ∑ b ∈ range N₂, ∑ c ∈ range (m + 1), (if a + b + c ≤ m then 1 else 0)
      = ∑ b ∈ range (m + 1), ∑ c ∈ range (m + 1), (if a + b + c ≤ m then 1 else 0) :=
    fun a => range_shrink N₂ m h₂ _ fun b hb => sum_eq_zero fun c _ => if_neg (by omega)
  simp only [e₃, e₂]
  rw [range_shrink N₁ m h₁ _ fun a ha => sum_eq_zero fun b _ => sum_eq_zero fun c _ =>
    if_neg (by omega)]
  have hs := (simplex_box m (fun _ _ _ => 1)).symm
  rw [show (∑ a ∈ range (m + 1), ∑ b ∈ range (m + 1), ∑ c ∈ range (m + 1),
      (if a + b + c ≤ m then 1 else 0)) = _ from hs]
  simp only [sum_const, card_range, smul_eq_mul, mul_one]
  rw [tet_sum (m + 1)]

/-- **F8's simplex bond count, for every `R`:** `ordBonds (tet R) = 2 · R(R+1)(R+2)`. -/
theorem tet_bonds (R : ℕ) : ordBonds (tet R) = 2 * (R * (R + 1) * (R + 2)) := by
  rcases Nat.eq_zero_or_pos R with rfl | hR
  · decide
  obtain ⟨r, rfl⟩ : ∃ r, R = r + 1 := ⟨R - 1, by omega⟩
  rw [ordBonds_tet]
  have hdeg : ∀ a ∈ range (r + 1 + 1), ∀ b ∈ range (r + 1 + 1 - a),
      ∀ c ∈ range (r + 1 + 1 - a - b), a + b + c ≤ r + 1 := by
    intro a ha b hb c hc
    have := mem_range.mp ha; have := mem_range.mp hb; have := mem_range.mp hc; omega
  rw [sum_congr rfl fun a ha => sum_congr rfl fun b hb => sum_congr rfl fun c hc =>
    degree (r + 1) a b c (hdeg a ha b hb c hc)]
  rw [simplex_box (r + 1) (fun a b c => 3 * (if a + b + c + 1 ≤ r + 1 then 1 else 0)
    + 3 * ((if 1 ≤ a then 1 else 0) + (if 1 ≤ b then 1 else 0) + (if 1 ≤ c then 1 else 0)))]
  -- split the summand into four box counts
  have hX : ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 2),
      (if a + b + c ≤ r + 1 then (if a + b + c + 1 ≤ r + 1 then 1 else 0) else 0)
      = ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 2),
          (if a + b + c ≤ r then 1 else 0) :=
    sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => by
      split_ifs <;> omega
  have hA : ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 2),
      (if a + b + c ≤ r + 1 then (if 1 ≤ a then 1 else 0) else 0)
      = ∑ a ∈ range (r + 1), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 2),
          (if a + b + c ≤ r then 1 else 0) := by
    rw [sum_range_succ']
    simp only [show ¬ (1 ≤ 0) from by omega, if_false, ite_self, sum_const_zero, add_zero]
    exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => by
      split_ifs <;> omega
  have hB : ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 2),
      (if a + b + c ≤ r + 1 then (if 1 ≤ b then 1 else 0) else 0)
      = ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 1), ∑ c ∈ range (r + 2),
          (if a + b + c ≤ r then 1 else 0) := by
    refine sum_congr rfl fun a _ => ?_
    rw [sum_range_succ']
    simp only [show ¬ (1 ≤ 0) from by omega, if_false, ite_self, sum_const_zero, add_zero]
    exact sum_congr rfl fun b _ => sum_congr rfl fun c _ => by split_ifs <;> omega
  have hC : ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 2),
      (if a + b + c ≤ r + 1 then (if 1 ≤ c then 1 else 0) else 0)
      = ∑ a ∈ range (r + 2), ∑ b ∈ range (r + 2), ∑ c ∈ range (r + 1),
          (if a + b + c ≤ r then 1 else 0) := by
    refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
    rw [sum_range_succ']
    simp only [show ¬ (1 ≤ 0) from by omega, if_false, ite_self, add_zero]
    exact sum_congr rfl fun c _ => by split_ifs <;> omega
  have split : ∀ a b c, (if a + b + c ≤ r + 1 then 3 * (if a + b + c + 1 ≤ r + 1 then 1 else 0)
      + 3 * ((if 1 ≤ a then 1 else 0) + (if 1 ≤ b then 1 else 0) + (if 1 ≤ c then 1 else 0)) else 0)
      = 3 * (if a + b + c ≤ r + 1 then (if a + b + c + 1 ≤ r + 1 then 1 else 0) else 0)
        + 3 * (if a + b + c ≤ r + 1 then (if 1 ≤ a then 1 else 0) else 0)
        + 3 * (if a + b + c ≤ r + 1 then (if 1 ≤ b then 1 else 0) else 0)
        + 3 * (if a + b + c ≤ r + 1 then (if 1 ≤ c then 1 else 0) else 0) := by
    intro a b c; split_ifs <;> omega
  simp only [split, sum_add_distrib, ← mul_sum]
  rw [hX, hA, hB, hC]
  have c1 := box_count r (r + 2) (r + 2) (r + 2) (by omega) (by omega) (by omega)
  have c2 := box_count r (r + 1) (r + 2) (r + 2) (by omega) (by omega) (by omega)
  have c3 := box_count r (r + 2) (r + 1) (r + 2) (by omega) (by omega) (by omega)
  have c4 := box_count r (r + 2) (r + 2) (r + 1) (by omega) (by omega) (by omega)
  ring_nf at c1 c2 c3 c4 ⊢
  omega

end MathlibExt.CitedLattice
