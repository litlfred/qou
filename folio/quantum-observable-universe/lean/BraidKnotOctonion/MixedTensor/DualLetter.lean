import BraidKnotOctonion.MixedTensor.Summand

/-!
# `V* ⊗ det` is a summand of `V^{⊗(d−1)}`

`anti q n S` is the quantum antisymmetric vector of the set `S` of `n` letters: its coordinate at a word of the
letters of `S`, each once, is `(−q)^inv`, `inv` the number of inversions of the word, and `0` at the other words. It
is built one letter at a time.

* `raiseEnd_anti`, `lowerEnd_anti`: `E_i` replaces the letter `i` of `S` by `i + 1`, and is `0` if `i ∉ S` or
  `i + 1 ∈ S`; `F_i` is the reverse.
* `dot_anti`: `⟨anti S, anti T⟩` is `0` for `S ≠ T` and `[n]!` in `q²` (`qfac`) for `S = T`.
* `dletter`: `V* ⊗ det`, with the basis `w_x` of weight `∏_{y ≠ x} h_y`.
* `dletterSummand`: `w_x ↦ anti {y ≠ x}` makes it a summand of `V^{⊗(d−1)}` if `[d−1]!` in `q²` is a unit.

The base ring is any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL

variable {R : Type*} [CommRing R] {d : ℕ}

/-- The number of letters of `S` above `y`. -/
def above (S : Finset (Fin d)) (y : Fin d) : ℕ := #{z ∈ S | y < z}

/-- The quantum antisymmetric vector of `S`. -/
def anti (q : R) : (n : ℕ) → Finset (Fin d) → Tensor R d n
  | 0, S => fun _ => if S = ∅ then 1 else 0
  | n + 1, S => fun c => if c (Fin.last n) ∈ S then
      (-q) ^ above S (c (Fin.last n)) * anti q n (S.erase (c (Fin.last n))) (Fin.init c) else 0

theorem anti_succ (q : R) {n : ℕ} (S : Finset (Fin d)) (c : Fin (n + 1) → Fin d) :
    anti q (n + 1) S c = if c (Fin.last n) ∈ S then
      (-q) ^ above S (c (Fin.last n)) * anti q n (S.erase (c (Fin.last n))) (Fin.init c) else 0 := rfl

theorem anti_snoc (q : R) {n : ℕ} (S : Finset (Fin d)) (a : Fin n → Fin d) (x : Fin d) :
    anti q (n + 1) S (Fin.snoc a x) = if x ∈ S then (-q) ^ above S x * anti q n (S.erase x) a else 0 := by
  rw [anti_succ, Fin.snoc_last, Fin.init_snoc]

/-- The set with `i` replaced by `j`. -/
def move (S : Finset (Fin d)) (i j : Fin d) : Finset (Fin d) := insert j (S.erase i)

theorem mem_move {S : Finset (Fin d)} {i j x : Fin d} : x ∈ move S i j ↔ x = j ∨ x ≠ i ∧ x ∈ S := by
  rw [move, mem_insert, mem_erase]

theorem above_erase {S : Finset (Fin d)} {i j : Fin d} (hij : (j : ℕ) = i + 1) (hj : j ∈ S) :
    above S i = above S j + 1 := by
  have h : {z ∈ S | i < z} = insert j {z ∈ S | j < z} := by
    ext z
    simp only [mem_filter, mem_insert, Fin.lt_def, Fin.ext_iff]
    constructor
    · rintro ⟨h1, h2⟩
      by_cases h3 : (z : ℕ) = j
      · exact Or.inl h3
      · exact Or.inr ⟨h1, by omega⟩
    · rintro (h1 | ⟨h1, h2⟩)
      · exact ⟨Fin.ext h1 ▸ hj, by omega⟩
      · exact ⟨h1, by omega⟩
  rw [above, h, card_insert_of_notMem (by simp), above]

theorem above_eq {S : Finset (Fin d)} {i j : Fin d} (hij : (j : ℕ) = i + 1) (hj : j ∉ S) :
    above S i = above S j := by
  refine congrArg card (filter_congr fun z hz => ?_)
  have : (z : ℕ) ≠ j := fun h => hj (Fin.ext h ▸ hz)
  rw [Fin.lt_def, Fin.lt_def]; omega

theorem above_congr {S T : Finset (Fin d)} {y : Fin d} (h : ∀ z, y < z → (z ∈ S ↔ z ∈ T)) : above S y = above T y := by
  refine congrArg card (ext fun z => ?_)
  rw [mem_filter, mem_filter]
  exact ⟨fun ⟨h1, h2⟩ => ⟨(h z h2).1 h1, h2⟩, fun ⟨h1, h2⟩ => ⟨(h z h2).2 h1, h2⟩⟩

theorem above_insert_self (S : Finset (Fin d)) (y : Fin d) : above (insert y S) y = above S y :=
  above_congr fun z hz => by rw [mem_insert]; exact or_iff_right hz.ne'

theorem above_erase_self (S : Finset (Fin d)) (y : Fin d) : above (S.erase y) y = above S y :=
  above_congr fun z hz => by rw [mem_erase]; exact and_iff_right hz.ne'

/-- A letter other than `i, i + 1` sees no difference between `i` and `i + 1`. -/
theorem above_move {S : Finset (Fin d)} {i j y : Fin d} (hi : i ∈ S) (hj : j ∉ S)
    (h : ∀ z : Fin d, z = i ∨ z = j → (y < i ↔ y < j)) : above (move S i j) y = above S y := by
  by_cases hy : y < i
  · have hy' : y < j := (h i (Or.inl rfl)).1 hy
    have h1 : {z ∈ move S i j | y < z} = insert j ({z ∈ S | y < z}.erase i) := by
      ext z
      simp only [mem_filter, mem_move, mem_insert, mem_erase]
      constructor
      · rintro ⟨h1 | h1, h2⟩
        · exact Or.inl h1
        · exact Or.inr ⟨h1.1, h1.2, h2⟩
      · rintro (h1 | ⟨h1, h2, h3⟩)
        · exact ⟨Or.inl h1, h1 ▸ hy'⟩
        · exact ⟨Or.inr ⟨h1, h2⟩, h3⟩
    rw [above, h1, card_insert_of_notMem (by simp [hj]), card_erase_add_one (mem_filter.2 ⟨hi, hy⟩), above]
  · have hy' : ¬ y < j := fun h' => hy ((h i (Or.inl rfl)).2 h')
    refine above_congr fun z hz => ?_
    rw [mem_move]
    constructor
    · rintro (h1 | h1)
      · exact absurd (h1 ▸ hz) hy'
      · exact h1.2
    · exact fun h1 => Or.inr ⟨fun h2 => hy (h2 ▸ hz), h1⟩

theorem erase_move {S : Finset (Fin d)} {i j y : Fin d} (hj : y ≠ j) :
    (move S i j).erase y = move (S.erase y) i j := by
  ext z
  simp only [mem_erase, mem_move]
  constructor
  · rintro ⟨h1, h2 | h2⟩
    · exact Or.inl h2
    · exact Or.inr ⟨h2.1, h1, h2.2⟩
  · rintro (h1 | h1)
    · exact ⟨fun h => hj (h.symm.trans h1), Or.inl h1⟩
    · exact ⟨h1.2.1, Or.inr ⟨h1.1, h1.2.2⟩⟩

theorem erase_move_self {S : Finset (Fin d)} {i j : Fin d} (hj : j ∉ S) : (move S i j).erase j = S.erase i := by
  rw [move, erase_insert fun h => hj (mem_of_mem_erase h)]

theorem kap_left (q qi : R) {i j : Fin d} (hij : i ≠ j) : kap q qi i j i = qi := by
  rw [kap, if_neg hij, if_pos rfl]

theorem kap_right (q qi : R) (i j : Fin d) : kap q qi i j j = q := if_pos rfl

theorem kap_other (q qi : R) {i j x : Fin d} (hi : x ≠ i) (hj : x ≠ j) : kap q qi i j x = 1 := by
  rw [kap, if_neg hj, if_neg hi]

/-- `E_i` on the antisymmetric vectors. -/
theorem raiseEnd_anti (q qi : R) {i j : Fin d} (hij : (j : ℕ) = i + 1) : ∀ (n : ℕ) (S : Finset (Fin d)),
    raiseEnd q qi n i j (anti q n S) = if i ∈ S ∧ j ∉ S then anti q n (move S i j) else 0
  | 0, S => by
    rw [raiseEnd, endOf_raiseOp_zero, LinearMap.zero_apply]
    split_ifs with h
    · funext c
      exact (if_neg (insert_ne_empty _ _)).symm
    · rfl
  | n + 1, S => by
    have hne : i ≠ j := fun h => by rw [h] at hij; omega
    have ih := raiseEnd_anti q qi hij n
    funext c
    obtain ⟨⟨a, y⟩, rfl⟩ := (snocE d n).surjective c
    rw [snocE_apply, raiseEnd_snoc']
    have h1 : raiseEnd q qi n i j (fun b => anti q (n + 1) S (Fin.snoc b y)) a =
        if y ∈ S then (-q) ^ above S y *
          (if i ∈ S.erase y ∧ j ∉ S.erase y then anti q n (move (S.erase y) i j) else 0 : Tensor R d n) a else 0 := by
      simp only [anti_snoc]
      by_cases hy : y ∈ S
      · simp only [if_pos hy]
        rw [show (fun b => (-q) ^ above S y * anti q n (S.erase y) b) = (-q) ^ above S y • anti q n (S.erase y) from rfl,
          map_smul, ih]
        rfl
      · simp only [if_neg hy]
        exact congrFun (map_zero (raiseEnd q qi n i j)) a
    rw [h1, anti_snoc]
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · rw [if_neg (show ¬ (i ∈ S ∧ j ∉ S) from fun h => h.2 hj), if_pos hi]
        by_cases hyj : y = j
        · subst hyj
          rw [if_pos hj, if_pos rfl, kap_right,
            if_pos ⟨mem_erase.2 ⟨hne, hi⟩, notMem_erase _ _⟩, above_erase hij hj]
          have : move (S.erase y) i y = S.erase i := by
            ext z
            simp only [mem_move, mem_erase]
            constructor
            · rintro (h | h)
              · exact ⟨h ▸ hne.symm, h ▸ hj⟩
              · exact ⟨h.1, h.2.2⟩
            · rintro ⟨h2, h3⟩
              by_cases h4 : z = y
              · exact Or.inl h4
              · exact Or.inr ⟨h2, h4, h3⟩
          rw [this]
          simp only [Pi.zero_apply]; ring
        · rw [if_neg hyj, if_neg (show ¬ (i ∈ S.erase y ∧ j ∉ S.erase y) from fun h =>
            h.2 (mem_erase.2 ⟨Ne.symm hyj, hj⟩))]
          simp
      · rw [if_pos (show i ∈ S ∧ j ∉ S from ⟨hi, hj⟩), if_pos hi, anti_snoc]
        by_cases hyj : y = j
        · subst hyj
          rw [if_neg hj, if_pos rfl, if_pos (mem_move.2 (Or.inl rfl)), erase_move_self hj, above_eq hij hj, move,
            above_insert_self, ← above_eq hij fun h => hj (mem_of_mem_erase h), above_erase_self, above_eq hij hj]
          simp
        · rw [if_neg hyj]
          by_cases hyi : y = i
          · subst hyi
            rw [if_pos hi, if_neg (show ¬ (y ∈ S.erase y ∧ j ∉ S.erase y) from fun h => notMem_erase _ _ h.1),
              if_neg (show y ∉ move S y j from fun h => (mem_move.1 h).elim hne fun h => h.1 rfl)]
            simp
          · by_cases hy : y ∈ S
            · rw [if_pos hy, if_pos ⟨mem_erase.2 ⟨Ne.symm hyi, hi⟩, fun h => hj (mem_of_mem_erase h)⟩,
                if_pos (mem_move.2 (Or.inr ⟨hyi, hy⟩)), kap_other _ _ hyi hyj, erase_move hyj,
                above_move hi hj fun _ _ => by
                  have h1 : (y : ℕ) ≠ i := fun h => hyi (Fin.ext h)
                  have h2 : (y : ℕ) ≠ j := fun h => hyj (Fin.ext h)
                  rw [Fin.lt_def, Fin.lt_def]; omega]
              ring
            · rw [if_neg hy, if_neg fun h => (mem_move.1 h).elim hyj fun h => hy h.2]
              simp
    · rw [if_neg (show ¬ (i ∈ S ∧ j ∉ S) from fun h => hi h.1), if_neg hi,
        if_neg (show ¬ (i ∈ S.erase y ∧ j ∉ S.erase y) from fun h => hi (mem_of_mem_erase h.1))]
      simp

/-- `F_i` on the antisymmetric vectors. -/
theorem lowerEnd_anti {q qi : R} (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) : ∀ (n : ℕ) (S : Finset (Fin d)),
    lowerEnd q qi n i j (anti q n S) = if j ∈ S ∧ i ∉ S then anti q n (move S j i) else 0
  | 0, S => by
    rw [lowerEnd, endOf_lowerOp_zero, LinearMap.zero_apply]
    split_ifs with h
    · funext c
      exact (if_neg (insert_ne_empty _ _)).symm
    · rfl
  | n + 1, S => by
    have hne : i ≠ j := fun h => by rw [h] at hij; omega
    have ih := lowerEnd_anti hqi hij n
    funext c
    obtain ⟨⟨a, y⟩, rfl⟩ := (snocE d n).surjective c
    rw [snocE_apply, lowerEnd_snoc']
    have h1 : lowerEnd q qi n i j (fun b => anti q (n + 1) S (Fin.snoc b y)) a =
        if y ∈ S then (-q) ^ above S y *
          (if j ∈ S.erase y ∧ i ∉ S.erase y then anti q n (move (S.erase y) j i) else 0 : Tensor R d n) a else 0 := by
      simp only [anti_snoc]
      by_cases hy : y ∈ S
      · simp only [if_pos hy]
        rw [show (fun b => (-q) ^ above S y * anti q n (S.erase y) b) = (-q) ^ above S y • anti q n (S.erase y) from rfl,
          map_smul, ih]
        rfl
      · simp only [if_neg hy]
        exact congrFun (map_zero (lowerEnd q qi n i j)) a
    rw [h1, anti_snoc]
    by_cases hj : j ∈ S
    · by_cases hi : i ∈ S
      · rw [if_neg (show ¬ (j ∈ S ∧ i ∉ S) from fun h => h.2 hi), if_pos hj]
        by_cases hyi : y = i
        · subst hyi
          rw [if_pos hi, if_pos rfl, kap_left _ _ hne,
            if_pos ⟨mem_erase.2 ⟨hne.symm, hj⟩, notMem_erase _ _⟩, above_erase hij hj]
          have : move (S.erase y) j y = S.erase j := by
            ext z
            simp only [mem_move, mem_erase]
            constructor
            · rintro (h | h)
              · exact ⟨h ▸ hne, h ▸ hi⟩
              · exact ⟨h.1, h.2.2⟩
            · rintro ⟨h2, h3⟩
              by_cases h4 : z = y
              · exact Or.inl h4
              · exact Or.inr ⟨h2, h4, h3⟩
          rw [this]
          simp only [Pi.zero_apply]
          linear_combination (-(-q) ^ above S j * anti q n (S.erase j) a) * hqi
        · rw [if_neg hyi, if_neg (show ¬ (j ∈ S.erase y ∧ i ∉ S.erase y) from fun h =>
            h.2 (mem_erase.2 ⟨Ne.symm hyi, hi⟩))]
          simp
      · rw [if_pos (show j ∈ S ∧ i ∉ S from ⟨hj, hi⟩), if_pos hj, anti_snoc]
        by_cases hyi : y = i
        · subst hyi
          have h2 : above (S.erase j) y = above S j := by
            rw [above_eq hij (notMem_erase _ _), above_erase_self]
          rw [if_neg hi, if_pos rfl, if_pos (mem_move.2 (Or.inl rfl)), erase_move_self hi, move,
            above_insert_self, h2]
          simp
        · rw [if_neg hyi]
          by_cases hyj : y = j
          · subst hyj
            rw [if_pos hj, if_neg (show ¬ (y ∈ S.erase y ∧ i ∉ S.erase y) from fun h => notMem_erase _ _ h.1),
              if_neg (show y ∉ move S y i from fun h => (mem_move.1 h).elim hne.symm fun h => h.1 rfl)]
            simp
          · by_cases hy : y ∈ S
            · rw [if_pos hy, if_pos ⟨mem_erase.2 ⟨Ne.symm hyj, hj⟩, fun h => hi (mem_of_mem_erase h)⟩,
                if_pos (mem_move.2 (Or.inr ⟨hyj, hy⟩)), kap_other _ _ hyi hyj, erase_move hyi,
                above_move hj hi fun _ _ => by
                  have h1 : (y : ℕ) ≠ i := fun h => hyi (Fin.ext h)
                  have h2 : (y : ℕ) ≠ j := fun h => hyj (Fin.ext h)
                  rw [Fin.lt_def, Fin.lt_def]; omega]
              ring
            · rw [if_neg hy, if_neg fun h => (mem_move.1 h).elim hyi fun h => hy h.2]
              simp
    · rw [if_neg (show ¬ (j ∈ S ∧ i ∉ S) from fun h => hj h.1), if_neg hj,
        if_neg (show ¬ (j ∈ S.erase y ∧ i ∉ S.erase y) from fun h => hj (mem_of_mem_erase h.1))]
      simp

/-- The antisymmetric vector of `S` has the weight of `S`. -/
theorem wt_anti (q : R) (h : Fin d → R) : ∀ (n : ℕ) (S : Finset (Fin d)) (c : Fin n → Fin d),
    (∏ k, h (c k)) * anti q n S c = (∏ x ∈ S, h x) * anti q n S c
  | 0, S, c => by
    rw [anti, Fin.prod_univ_zero]
    split_ifs with hS
    · rw [hS, prod_empty]
    · rw [mul_zero, mul_zero]
  | n + 1, S, c => by
    rw [anti_succ, Fin.prod_univ_castSucc]
    split_ifs with hS
    · have ih := wt_anti q h n (S.erase (c (Fin.last n))) (Fin.init c)
      change (∏ k : Fin n, h (Fin.init c k)) * _ * _ = _
      rw [← mul_prod_erase S h hS]
      linear_combination (h (c (Fin.last n)) * (-q) ^ above S (c (Fin.last n))) * ih
    · rw [mul_zero, mul_zero]

/-! ## The scalar products -/

/-- `[n]!` in `q²`. -/
def qfac (q : R) (n : ℕ) : R := ∏ m ∈ range n, ∑ k ∈ range (m + 1), (q ^ 2) ^ k

theorem sum_above (t : R) : ∀ (n : ℕ) (S : Finset (Fin d)), S.card = n → ∑ y ∈ S, t ^ above S y = ∑ k ∈ range n, t ^ k
  | 0, S, hS => by rw [card_eq_zero.1 hS, sum_empty, range_zero, sum_empty]
  | n + 1, S, hS => by
    have hne : S.Nonempty := card_pos.1 (by omega)
    have h0 := min'_mem S hne
    have hc : (S.erase (S.min' hne)).card = n := by rw [card_erase_of_mem h0, hS]; rfl
    rw [← add_sum_erase S _ h0, sum_range_succ, add_comm, ← sum_above t n _ hc]
    congr 1
    · refine sum_congr rfl fun y hy => congrArg _ (above_congr fun z hz => ?_)
      rw [mem_erase]
      exact ⟨fun h => ⟨fun h2 => absurd (min'_le S y (mem_of_mem_erase hy)) (not_le.2 (h2 ▸ hz)), h⟩, fun h => h.2⟩
    · rw [above, show {z ∈ S | S.min' hne < z} = S.erase (S.min' hne) from ext fun z => by
        rw [mem_filter, mem_erase]
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨h2.ne', h1⟩
        · rintro ⟨h1, h2⟩
          exact ⟨h2, lt_of_le_of_ne (min'_le S z h2) (Ne.symm h1)⟩, hc]

/-- The scalar products of the antisymmetric vectors. -/
theorem dot_anti (q : R) : ∀ (n : ℕ) (S T : Finset (Fin d)), S.card = n → T.card = n →
    ∑ c, anti q n S c * anti q n T c = if S = T then qfac q n else 0
  | 0, S, T, hS, hT => by
    rw [card_eq_zero.1 hS, card_eq_zero.1 hT, Fintype.sum_unique, if_pos rfl]
    simp [anti, qfac]
  | n + 1, S, T, hS, hT => by
    have key : ∀ y, ∑ a, anti q (n + 1) S (Fin.snoc a y) * anti q (n + 1) T (Fin.snoc a y) =
        if y ∈ S ∧ S = T then (q ^ 2) ^ above S y * qfac q n else 0 := by
      intro y
      simp only [anti_snoc]
      by_cases h1 : y ∈ S
      · by_cases h2 : y ∈ T
        · have ih := dot_anti q n (S.erase y) (T.erase y) (by rw [card_erase_of_mem h1, hS]; rfl)
            (by rw [card_erase_of_mem h2, hT]; rfl)
          simp only [if_pos h1, if_pos h2]
          rw [show ∑ a, (-q) ^ above S y * anti q n (S.erase y) a * ((-q) ^ above T y * anti q n (T.erase y) a) =
              (-q) ^ above S y * (-q) ^ above T y * ∑ a, anti q n (S.erase y) a * anti q n (T.erase y) a by
            rw [mul_sum]; exact sum_congr rfl fun a _ => by ring, ih]
          by_cases h3 : S = T
          · subst h3
            rw [if_pos rfl, if_pos ⟨h1, rfl⟩, ← mul_pow, neg_mul_neg, ← sq]
          · rw [if_neg fun h => h3 (by rw [← insert_erase h1, h, insert_erase h2]), if_neg fun h => h3 h.2, mul_zero]
        · simp only [if_neg h2, mul_zero, sum_const_zero]
          rw [if_neg (show ¬ (y ∈ S ∧ S = T) from fun h => h2 (h.2 ▸ h.1))]
      · simp only [if_neg h1, zero_mul, sum_const_zero]
        rw [if_neg (show ¬ (y ∈ S ∧ S = T) from fun h => h1 h.1)]
    rw [sum_snoc, sum_comm]
    simp only [key]
    by_cases h3 : S = T
    · simp only [h3, and_true, if_true]
      rw [← sum_filter, filter_mem_eq_inter, univ_inter, ← sum_mul, sum_above _ _ T hT, qfac, qfac, prod_range_succ,
        mul_comm]
    · simp only [h3, and_false, if_false, sum_const_zero]

/-! ## `V* ⊗ det` -/

/-- The weight of `w_x`. -/
def cowt (h : Fin d → R) (x : Fin d) : R := ∏ y ∈ univ.erase x, h y

/-- `V* ⊗ det`. -/
def dletter : URep R d (Fin d) where
  up i j := { toFun := fun v x => if x = i then v j else 0
              map_add' := fun v w => funext fun x => by by_cases h : x = i <;> simp [h]
              map_smul' := fun c v => funext fun x => by by_cases h : x = i <;> simp [h] }
  dn i j := { toFun := fun v x => if x = j then v i else 0
              map_add' := fun v w => funext fun x => by by_cases h : x = j <;> simp [h]
              map_smul' := fun c v => funext fun x => by by_cases h : x = j <;> simp [h] }
  wt := cowt

/-- The antisymmetric vector of the letters other than `x`. -/
def coanti (q : R) (x : Fin d) : Tensor R d (d - 1) := anti q (d - 1) (univ.erase x)

theorem move_erase {i j : Fin d} (hij : i ≠ j) : move (univ.erase j) i j = univ.erase i := by
  ext z
  simp only [mem_move, mem_erase, mem_univ, and_true]
  exact ⟨fun h => h.elim (fun h => h ▸ hij.symm) fun h => h.1, fun h => (em (z = j)).imp id fun h2 => ⟨h, h2⟩⟩

theorem raiseEnd_coanti (q qi : R) {i j : Fin d} (hij : (j : ℕ) = i + 1) (x : Fin d) :
    raiseEnd q qi (d - 1) i j (coanti q x) = if x = j then coanti q i else 0 := by
  have hne : i ≠ j := fun h => by rw [h] at hij; omega
  rw [coanti, raiseEnd_anti q qi hij]
  by_cases h : x = j
  · subst h
    rw [if_pos ⟨mem_erase.2 ⟨hne, mem_univ _⟩, notMem_erase _ _⟩, if_pos rfl, move_erase hne, coanti]
  · rw [if_neg h, if_neg fun h2 => h2.2 (mem_erase.2 ⟨Ne.symm h, mem_univ _⟩)]

theorem lowerEnd_coanti {q qi : R} (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) (x : Fin d) :
    lowerEnd q qi (d - 1) i j (coanti q x) = if x = i then coanti q j else 0 := by
  have hne : j ≠ i := fun h => by rw [h] at hij; omega
  rw [coanti, lowerEnd_anti hqi hij]
  by_cases h : x = i
  · subst h
    rw [if_pos ⟨mem_erase.2 ⟨hne, mem_univ _⟩, notMem_erase _ _⟩, if_pos rfl, move_erase hne, coanti]
  · rw [if_neg h, if_neg fun h2 => h2.2 (mem_erase.2 ⟨Ne.symm h, mem_univ _⟩)]

theorem dot_coanti (q : R) (x y : Fin d) :
    ∑ c, coanti q x c * coanti q y c = if x = y then qfac q (d - 1) else 0 := by
  have hc : ∀ x : Fin d, (univ.erase x).card = d - 1 := fun x => by
    rw [card_erase_of_mem (mem_univ x), card_univ, Fintype.card_fin]
  rw [coanti, coanti, dot_anti q _ _ _ (hc x) (hc y)]
  refine if_congr ⟨fun h => ?_, fun h => h ▸ rfl⟩ rfl rfl
  by_contra hne
  exact notMem_erase x univ (h ▸ mem_erase.2 ⟨hne, mem_univ x⟩)

/-- `w_x ↦ coanti x`. -/
def dinc (q : R) : (Fin d → R) →ₗ[R] Tensor R d (d - 1) where
  toFun v c := ∑ x, v x * coanti q x c
  map_add' v w := funext fun c => by simp only [Pi.add_apply, add_mul, sum_add_distrib]
  map_smul' r v := funext fun c => by simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, mul_sum, RingHom.id_apply]

/-- The transpose of `dinc`, scaled. -/
def dprj (q c : R) : Tensor R d (d - 1) →ₗ[R] (Fin d → R) where
  toFun v x := c * ∑ a, coanti q x a * v a
  map_add' v w := funext fun x => by simp only [Pi.add_apply, mul_add, sum_add_distrib]
  map_smul' r v := funext fun x => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun a _ => by ring

theorem dinc_eq (q : R) (v : Fin d → R) : dinc q v = ∑ x, v x • coanti q x := by
  funext c
  rw [Finset.sum_apply]; rfl

/-- **`V* ⊗ det` is a summand of `V^{⊗(d−1)}`** if `[d−1]!` in `q²` is a unit. -/
noncomputable def dletterSummand {q qi : R} (hqi : q * qi = 1) {c : R} (hc : c * qfac q (d - 1) = 1) :
    Summand (dletter (R := R) (d := d)) (word q qi (d - 1)) where
  inc := dinc q
  prj := dprj q c
  prj_inc v := funext fun x => by
    change c * ∑ a, coanti q x a * ∑ y, v y * coanti q y a = v x
    simp only [mul_sum]
    rw [sum_comm]
    have : ∀ y, ∑ a, c * (coanti q x a * (v y * coanti q y a)) = c * v y * if x = y then qfac q (d - 1) else 0 :=
      fun y => by rw [← dot_coanti, mul_sum]; exact sum_congr rfl fun a _ => by ring
    simp only [this, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
    linear_combination v x * hc
  inc_hom :=
    { up := fun i j hij v => by
        change dinc q (fun x => if x = i then v j else 0) = raiseEnd q qi (d - 1) i j (dinc q v)
        rw [dinc_eq, dinc_eq, map_sum]
        simp only [map_smul, raiseEnd_coanti q qi hij, ite_smul, zero_smul, smul_ite, smul_zero, sum_ite_eq', mem_univ,
          if_true]
      dn := fun i j hij v => by
        change dinc q (fun x => if x = j then v i else 0) = lowerEnd q qi (d - 1) i j (dinc q v)
        rw [dinc_eq, dinc_eq, map_sum]
        simp only [map_smul, lowerEnd_coanti hqi hij, ite_smul, zero_smul, smul_ite, smul_zero, sum_ite_eq', mem_univ,
          if_true]
      wt := fun h v => funext fun a => by
        change ∑ x, cowt h x * v x * coanti q x a = (∏ k, h (a k)) * ∑ x, v x * coanti q x a
        rw [mul_sum]
        refine sum_congr rfl fun x _ => ?_
        have := wt_anti q h (d - 1) (univ.erase x) a
        rw [cowt, coanti]
        linear_combination -v x * this }
  prj_hom :=
    { up := fun i j hij v => funext fun x => by
        change c * ((coanti q x) ⬝ᵥ raiseEnd q qi (d - 1) i j v) = if x = i then c * ((coanti q j) ⬝ᵥ v) else 0
        rw [dot_raiseEnd, lowerEnd_coanti hqi hij]
        split_ifs
        · rfl
        · rw [zero_dotProduct, mul_zero]
      dn := fun i j hij v => funext fun x => by
        change c * ((coanti q x) ⬝ᵥ lowerEnd q qi (d - 1) i j v) = if x = j then c * ((coanti q i) ⬝ᵥ v) else 0
        rw [dot_lowerEnd, raiseEnd_coanti q qi hij]
        split_ifs
        · rfl
        · rw [zero_dotProduct, mul_zero]
      wt := fun h v => funext fun x => by
        change c * ∑ a, coanti q x a * ((∏ k, h (a k)) * v a) = cowt h x * (c * ∑ a, coanti q x a * v a)
        rw [mul_sum, mul_sum, mul_sum]
        refine sum_congr rfl fun a _ => ?_
        have := wt_anti q h (d - 1) (univ.erase x) a
        rw [cowt, coanti]
        linear_combination c * v a * this }

end QOU.SchurWeyl.MixedTensor
