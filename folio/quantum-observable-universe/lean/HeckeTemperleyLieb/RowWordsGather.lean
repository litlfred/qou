import HeckeTemperleyLieb.RowWordsZeta

/-!
# Gathering the ends of the rows

Products of Hecke operators are written as lists of positions (`act`). `blL p m k` moves `k` letters
to the left across a block of `m` letters that starts at position `p`. `gL p l` moves, in a word with
rows of lengths `l = [l₁ ≥ l₂ ≥ …]`, the last `l_{j+1}` letters of each row `j` to the right, so that
they form rows of lengths `l₂, l₃, …` after a front of `l₁` letters.

The class `Half i` consists of the functions `v + T_i v`. Such a function is symmetric in the letters
at the positions `i, i + 1` and `0` when they are equal (`half_symm`, `half_same`), over every
commutative ring. The braid relation carries `Half` through the gathering (`rows_gather`).

**`gather_eval`.** On words whose part after the front is `[l₂ − 1, …, 0], [l₃ − 1, …, 0], …`, the
gathered `ζ_l` is a unit times the function `front l`, which is `1` when the front consists of a
rearrangement of `{l₂, …, l₁ − 1}`, then one of `{l₃, …, l₂ − 1}`, and so on.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, §4
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RowWords

variable {K : Type*} [CommRing K] (Q : K)

/-! ### Products of Hecke operators -/

/-- The product of the Hecke operators at the positions in the list. -/
def act : List ℕ → (List ℕ → K) → List ℕ → K
  | [], u => u
  | i :: L, u => T Q i (act L u)

theorem act_append (L M : List ℕ) (u : List ℕ → K) : act Q (L ++ M) u = act Q L (act Q M u) := by
  induction L with
  | nil => rfl
  | cons i L ih => simp only [List.cons_append, act, ih]

theorem T_shift (q : List ℕ) (i : ℕ) (u : List ℕ → K) (w : List ℕ) :
    T Q (i + q.length) u (q ++ w) = T Q i (fun w' => u (q ++ w')) w := by
  induction q generalizing u with
  | nil => rfl
  | cons a q ih => exact ih fun w' => u (a :: w')

theorem act_shift (q : List ℕ) (L : List ℕ) (u : List ℕ → K) (w : List ℕ) :
    act Q (L.map (· + q.length)) u (q ++ w) = act Q L (fun w' => u (q ++ w')) w := by
  induction L generalizing w with
  | nil => rfl
  | cons i L ih =>
    simp only [List.map_cons, act]
    rw [T_shift]
    exact T_congr Q i _ _ w fun w' _ => ih w'

theorem T_add_fun (i : ℕ) (u v : List ℕ → K) :
    T Q i (fun w => u w + v w) = fun w => T Q i u w + T Q i v w := funext (T_add Q i u v)

theorem act_add (L : List ℕ) (u v : List ℕ → K) :
    act Q L (fun w => u w + v w) = fun w => act Q L u w + act Q L v w := by
  induction L with
  | nil => rfl
  | cons i L ih => simp only [act, ih, T_add_fun]

theorem act_smul (L : List ℕ) (c : K) (u : List ℕ → K) :
    act Q L (fun w => c * u w) = fun w => c * act Q L u w := by
  induction L with
  | nil => rfl
  | cons i L ih => simp only [act, ih]; exact funext (T_smul Q i c _)

theorem act_congr (L : List ℕ) : ∀ (u v : List ℕ → K) (l : List ℕ),
    (∀ l', l'.Perm l → u l' = v l') → act Q L u l = act Q L v l := by
  induction L with
  | nil => exact fun u v l h => h l (List.Perm.refl _)
  | cons i L ih =>
    exact fun u v l h => T_congr Q i _ _ l fun l' hl' => ih u v l' fun m hm => h m (hm.trans hl')

theorem pair_act (d n : ℕ) (L : List ℕ) : ∀ u v : List ℕ → K,
    pair Q d n (act Q L u) v = pair Q d n u (act Q L.reverse v) := by
  induction L with
  | nil => exact fun _ _ => rfl
  | cons i L ih =>
    intro u v
    rw [act, pair_T, ih, List.reverse_cons, act_append]; rfl

theorem T_comm' {i j : ℕ} (h : i + 2 ≤ j) (u : List ℕ → K) :
    T Q i (T Q j u) = T Q j (T Q i u) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [show i + 2 + k = i + k + 2 by omega]
  exact funext (T_comm Q i k u)

theorem act_comm_right {j : ℕ} (L : List ℕ) (h : ∀ i ∈ L, i + 2 ≤ j) (u : List ℕ → K) :
    act Q L (T Q j u) = T Q j (act Q L u) := by
  induction L with
  | nil => rfl
  | cons i L ih =>
    rw [act, ih fun x hx => h x (by simp [hx]), T_comm' Q (h i (by simp)), act]

theorem act_comm_left {j : ℕ} (L : List ℕ) (h : ∀ i ∈ L, j + 2 ≤ i) (u : List ℕ → K) :
    act Q L (T Q j u) = T Q j (act Q L u) := by
  induction L with
  | nil => rfl
  | cons i L ih =>
    rw [act, ih fun x hx => h x (by simp [hx]), ← T_comm' Q (h i (by simp)), act]

/-! ### Moving letters across a block -/

theorem T_act_range' (m : ℕ) : ∀ (p i : ℕ) (u : List ℕ → K), i + 1 < m →
    act Q (List.range' p m) (T Q (p + i) u) = T Q (p + i + 1) (act Q (List.range' p m) u) := by
  induction m with
  | zero => intro p i u h; omega
  | succ m ih =>
    intro p i u h
    rw [List.range'_succ]
    match i with
    | 0 =>
      obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
      rw [List.range'_succ]
      simp only [act, Nat.add_zero]
      rw [act_comm_left Q _ (fun x hx => by have := List.mem_range'_1.1 hx; omega)]
      exact funext (T_braid Q p _)
    | i + 1 =>
      simp only [act]
      rw [show p + (i + 1) = p + 1 + i by omega, ih (p + 1) i u (by omega),
        T_comm' Q (show p + 2 ≤ p + 1 + i + 1 by omega)]

/-- Move `k` letters to the left across a block of `m` letters that starts at position `p`. -/
def blL (p m : ℕ) : ℕ → List ℕ
  | 0 => []
  | k + 1 => (blL p m k).map (· + 1) ++ List.range' p m

theorem blL_lt (p m : ℕ) : ∀ k, ∀ i ∈ blL p m k, i + 1 < p + m + k
  | 0, i, h => by simp [blL] at h
  | k + 1, i, h => by
    rcases List.mem_append.1 h with h | h
    · obtain ⟨x, hx, rfl⟩ := List.mem_map.1 h
      have := blL_lt p m k x hx; omega
    · have := List.mem_range'_1.1 h; omega

theorem range'_map_add (p m n : ℕ) : (List.range' p m).map (· + n) = List.range' (p + n) m := by
  rw [Nat.add_comm p n, ← List.map_add_range']
  exact List.map_congr_left fun _ _ => Nat.add_comm _ _

theorem blL_map (p m n : ℕ) : ∀ k, (blL p m k).map (· + n) = blL (p + n) m k
  | 0 => rfl
  | k + 1 => by
    rw [blL, blL, List.map_append, range'_map_add, ← blL_map p m n k, List.map_map, List.map_map]
    congr 1
    exact List.map_congr_left fun x _ => by simp; omega

theorem T_act_blL (m : ℕ) : ∀ (k p i : ℕ) (u : List ℕ → K), i + 1 < m →
    act Q (blL p m k) (T Q (p + i) u) = T Q (p + k + i) (act Q (blL p m k) u)
  | 0, _, _, _, _ => rfl
  | k + 1, p, i, u, h => by
    rw [blL, blL_map, act_append, act_append, T_act_range' Q m p i u h,
      show p + i + 1 = p + 1 + i by omega, T_act_blL m k (p + 1) i _ h,
      show p + 1 + k + i = p + (k + 1) + i by omega]

/-- Gather the last `l_{j+1}` letters of each row `j` to the right of a front of `l₁` letters. -/
def gL (p : ℕ) : List ℕ → List ℕ
  | a :: b :: l => blL (p + (a - b)) b b ++ gL (p + a) (b :: l)
  | _ => []

theorem gL_ge : ∀ (l : List ℕ) (a p c : ℕ), (a :: l).Pairwise (· ≥ ·) → (∀ y ∈ l, y ≤ c) →
    ∀ i ∈ gL p (a :: l), p + a ≤ i + c
  | [], _, _, _, _, _, i, h => by simp [gL] at h
  | b :: l, a, p, c, hl, hc, i, h => by
    have hab : b ≤ a := (List.pairwise_cons.1 hl).1 b (by simp)
    have hbc : b ≤ c := hc b (by simp)
    have hge : ∀ k, ∀ x ∈ blL (p + (a - b)) b k, p + (a - b) ≤ x := by
      intro k
      induction k with
      | zero => intro x hx; simp [blL] at hx
      | succ k ih =>
        intro x hx
        rcases List.mem_append.1 hx with hx | hx
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
          have := ih y hy; omega
        · exact (List.mem_range'_1.1 hx).1
    rcases List.mem_append.1 h with h | h
    · have := hge b i h; omega
    · have h1 := gL_ge l b (p + a) c (List.pairwise_cons.1 hl).2 (fun y hy => hc y (by simp [hy])) i h
      omega

theorem gL_map (n : ℕ) : ∀ (l : List ℕ) (p : ℕ), (gL p l).map (· + n) = gL (p + n) l
  | [], _ => rfl
  | [_], _ => rfl
  | a :: b :: l, p => by
    rw [gL, gL, List.map_append, blL_map, gL_map n (b :: l),
      show p + (a - b) + n = p + n + (a - b) by omega, show p + a + n = p + n + a by omega]

/-! ### Functions of the form `v + T_i v` -/

/-- `u = v + T_i v` for some `v`. -/
def Half (i : ℕ) (u : List ℕ → K) : Prop := ∃ v : List ℕ → K, u = fun w => v w + T Q i v w

variable {Q}

theorem Half.act {i j : ℕ} {L : List ℕ} {u : List ℕ → K} (h : Half Q i u)
    (hL : ∀ v, act Q L (T Q i v) = T Q j (act Q L v)) : Half Q j (act Q L u) := by
  obtain ⟨v, rfl⟩ := h
  exact ⟨RowWords.act Q L v, by rw [act_add, hL]⟩

theorem Half.shift {q : List ℕ} {i : ℕ} {u : List ℕ → K} (h : Half Q (i + q.length) u) :
    Half Q i fun w => u (q ++ w) := by
  obtain ⟨v, rfl⟩ := h
  exact ⟨fun w => v (q ++ w), funext fun w => by beta_reduce; rw [T_shift]⟩

theorem half_symm {i : ℕ} {u : List ℕ → K} (h : Half Q i u) (q w : List ℕ) (a b : ℕ)
    (hq : q.length = i) : u (q ++ a :: b :: w) = u (q ++ b :: a :: w) := by
  subst hq
  obtain ⟨v, hv⟩ := Half.shift (i := 0) (q := q) (by simpa using h)
  have h1 := congrFun hv (a :: b :: w)
  have h2 := congrFun hv (b :: a :: w)
  beta_reduce at h1 h2
  rw [h1, h2]
  rcases lt_trichotomy a b with h | rfl | h
  · simp only [T, tau, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false]; ring
  · rfl
  · simp only [T, tau, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false]; ring

theorem half_same {i : ℕ} {u : List ℕ → K} (h : Half Q i u) (q w : List ℕ) (a : ℕ)
    (hq : q.length = i) : u (q ++ a :: a :: w) = 0 := by
  subst hq
  obtain ⟨v, hv⟩ := Half.shift (i := 0) (q := q) (by simpa using h)
  have h1 := congrFun hv (a :: a :: w)
  beta_reduce at h1
  rw [h1]; simp [T, tau]

/-- Keep the values at the words with a descent at `i`. -/
def desc : ℕ → (List ℕ → K) → List ℕ → K
  | 0, u => fun w => match w with
    | a :: b :: l => if b < a then u (a :: b :: l) else 0
    | w => u w
  | i + 1, u => fun w => match w with
    | a :: l => desc i (fun l' => u (a :: l')) l
    | [] => u []

/-- A function that is symmetric at `i, i + 1`, and `0` when the letters agree, is `v + T_i v`. -/
theorem half_of_symm (i : ℕ) : ∀ (u : List ℕ → K),
    (∀ (q w : List ℕ) (a b : ℕ), q.length = i → u (q ++ a :: b :: w) = u (q ++ b :: a :: w)) →
    (∀ (q w : List ℕ) (a : ℕ), q.length = i → u (q ++ a :: a :: w) = 0) →
    ∀ w, u w = desc i u w + T Q i (desc i u) w := by
  induction i with
  | zero =>
    intro u h1 h2 w
    match w with
    | [] => simp [desc, T, tau]
    | [a] => simp [desc, T, tau]
    | a :: b :: w =>
      have h := h1 [] w a b rfl
      simp only [List.nil_append] at h
      rcases lt_trichotomy a b with hab | rfl | hab
      · simp only [desc, T, tau, hab.ne, hab, not_lt_of_gt hab, if_true, if_false, h]; ring
      · have h0 := h2 [] w a rfl
        simp only [List.nil_append] at h0
        simp [desc, T, tau, h0]
      · simp only [desc, T, tau, hab.ne', hab, not_lt_of_gt hab, if_true, if_false]; ring
  | succ i ih =>
    intro u h1 h2 w
    match w with
    | [] => simp [desc, T, sh]
    | a :: w =>
      exact ih (fun l => u (a :: l)) (fun q w x y hq => h1 (a :: q) w x y (by simp [hq]))
        (fun q w x hq => h2 (a :: q) w x (by simp [hq])) w

variable (Q)

/-- `u` is `v + T_i v` for each pair of neighbours in the row of `m` letters at position `p`. -/
def Row (p m : ℕ) (u : List ℕ → K) : Prop := ∀ i, i + 1 < m → Half Q (p + i) u

variable {Q}

theorem Row.shift {q : List ℕ} {p m : ℕ} {u : List ℕ → K} (h : Row Q (p + q.length) m u) :
    Row Q p m fun w => u (q ++ w) := fun i hi =>
  Half.shift (by rw [show p + i + q.length = p + q.length + i by omega]; exact h i hi)

theorem Row.tail {p m : ℕ} {u : List ℕ → K} (h : Row Q p (m + 1) u) : Row Q (p + 1) m u :=
  fun i hi => by rw [show p + 1 + i = p + (i + 1) by omega]; exact h (i + 1) (by omega)

/-- A row is symmetric. -/
theorem Row.perm {l l' : List ℕ} (hl : l.Perm l') : ∀ {u : List ℕ → K},
    Row Q 0 l.length u → ∀ r, u (l ++ r) = u (l' ++ r) := by
  induction hl with
  | nil => intro _ _ _; rfl
  | cons a _ ih =>
    intro u h r
    exact ih (u := fun w => u (a :: w)) (Row.shift (q := [a]) (by simpa using h.tail)) r
  | swap a b l =>
    intro u h r
    exact half_symm (h 0 (by simp)) [] (l ++ r) b a rfl
  | trans h1 _ ih1 ih2 =>
    intro u h r
    exact (ih1 h r).trans (ih2 (by rwa [← h1.length_eq]) r)

/-- A row is `0` on words with a repeated letter. -/
theorem Row.eq_zero {l : List ℕ} (hl : ¬ l.Nodup) {u : List ℕ → K} (h : Row Q 0 l.length u)
    (r : List ℕ) : u (l ++ r) = 0 := by
  obtain ⟨a, ha⟩ : ∃ a, 2 ≤ l.count a := by
    by_contra hc
    refine hl (List.nodup_iff_count_le_one.2 fun a => ?_)
    by_contra h2; exact hc ⟨a, by omega⟩
  have h1 : l.Perm (a :: l.erase a) :=
    List.perm_cons_erase (List.count_pos_iff.1 (by omega))
  have h2 : (l.erase a).Perm (a :: (l.erase a).erase a) :=
    List.perm_cons_erase (List.count_pos_iff.1 (by rw [List.count_erase_self]; omega))
  have h3 := h1.trans (h2.cons a)
  rw [Row.perm h3 h r]
  refine half_same (h 0 ?_) [] _ a rfl
  rw [h3.length_eq]; simp

/-! ### The values on descending blocks -/

/-- `[m − 1, …, 1, 0]`. -/
def dn : ℕ → List ℕ
  | 0 => []
  | m + 1 => m :: dn m

theorem dn_length : ∀ m, (dn m).length = m
  | 0 => rfl
  | m + 1 => by simp [dn, dn_length m]

theorem mem_dn {m x : ℕ} : x ∈ dn m ↔ x < m := by
  induction m with
  | zero => simp [dn]
  | succ m ih => simp [dn, ih]; omega

theorem coe_dn (m : ℕ) : (dn m : Multiset ℕ) = Multiset.range m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [dn, ← Multiset.cons_coe, ih, Multiset.range_succ]

theorem dn_nodup (m : ℕ) : (dn m).Nodup := by
  rw [← Multiset.coe_nodup, coe_dn]; exact Multiset.nodup_range m

/-- One letter `j` crosses a block of smaller letters. -/
theorem act_range'_of_gt (j : ℕ) (r : List ℕ) : ∀ (w : List ℕ) (u : List ℕ → K), (∀ i ∈ w, i < j) →
    act Q (List.range' 0 w.length) u (j :: (w ++ r)) = Q ^ w.length * u (w ++ j :: r)
  | [], u, _ => by simp [act]
  | i :: w, u, h => by
    have hi : i < j := h i (by simp)
    have h1 : ∀ x y, act Q (List.range' (0 + 1) w.length) u (x :: y)
        = act Q (List.range' 0 w.length) (fun l => u (x :: l)) y := fun x y => by
      rw [← range'_map_add]; exact act_shift Q [x] _ u y
    rw [List.length_cons, List.range'_succ, act, List.cons_append]
    simp only [T, tau, hi.ne', not_lt_of_gt hi, if_false]
    rw [h1, act_range'_of_gt j r w _ fun x hx => h x (by simp [hx]), pow_succ]
    simp only [List.cons_append]; ring

/-- One letter `j < m` crosses the block `m − 1, …, 0`. -/
theorem act_range'_dn (j : ℕ) (r : List ℕ) : ∀ (m : ℕ) (u : List ℕ → K), j < m →
    (∀ l r : List ℕ, l.length = m → ¬ l.Nodup → u (l ++ r) = 0) →
    act Q (List.range' 0 m) u (j :: (dn m ++ r)) = -(Q ^ j * u (dn m ++ j :: r))
  | 0, _, h, _ => by omega
  | m + 1, u, h, h0 => by
    have h1 : ∀ x y, act Q (List.range' (0 + 1) m) u (x :: y)
        = act Q (List.range' 0 m) (fun l => u (x :: l)) y := fun x y => by
      rw [← range'_map_add]; exact act_shift Q [x] _ u y
    rw [List.range'_succ, act, dn, List.cons_append]
    have h2 := fun x => act_range'_of_gt (Q := Q) m r (dn m) (fun l => u (x :: l))
      fun i hi => mem_dn.1 hi
    simp only [dn_length] at h2
    rcases Nat.lt_succ_iff_lt_or_eq.1 h with hj | rfl
    · simp only [T, tau, hj.ne, hj, if_true, if_false]
      rw [h1, h1, h2, act_range'_dn j r m _ hj fun l r hl hn => h0 (m :: l) r (by simp [hl])
        fun hc => hn (List.nodup_cons.1 hc).2]
      have h3 : u (j :: (dn m ++ m :: r)) = 0 := by
        rw [show j :: (dn m ++ m :: r) = (j :: dn m) ++ m :: r from rfl]
        exact h0 _ _ (by simp [dn_length]) fun hc => (List.nodup_cons.1 hc).1 (mem_dn.2 hj)
      rw [h3]; simp
    · simp only [T, tau, if_true]
      rw [h1, h2]; rfl

/-- The factor of a letter that crosses the block `m − 1, …, 0`. -/
def eps (Q : K) (m x : ℕ) : K := if x < m then -Q ^ x else Q ^ m

theorem Row.vanish {m : ℕ} {u : List ℕ → K} (h : Row Q 0 m u) (l r : List ℕ) (hl : l.length = m)
    (hn : ¬ l.Nodup) : u (l ++ r) = 0 := Row.eq_zero hn (by rwa [hl]) r

theorem act_blL_dn (m : ℕ) (r : List ℕ) : ∀ (x : List ℕ) (u : List ℕ → K), Row Q 0 m u →
    act Q (blL 0 m x.length) u (x ++ (dn m ++ r)) = (x.map (eps Q m)).prod * u (dn m ++ (x ++ r))
  | [], u, _ => by simp [blL, act]
  | j :: x, u, h => by
    have h1 : Row Q 0 m fun w => act Q (List.range' 0 m) u (j :: w) := by
      refine Row.shift (q := [j]) fun i hi => ?_
      have := (h i hi).act (L := List.range' 0 m) (j := 0 + i + 1) fun v => T_act_range' Q m 0 i v hi
      simpa [Nat.add_comm, Nat.add_left_comm] using this
    have h2 : act Q (blL 0 m (x.length + 1)) u (j :: (x ++ (dn m ++ r)))
        = act Q (blL 0 m x.length) (fun w => act Q (List.range' 0 m) u (j :: w))
            (x ++ (dn m ++ r)) := by
      rw [blL, act_append]; exact act_shift Q [j] _ _ _
    rw [List.length_cons, List.cons_append, h2, act_blL_dn m r x _ h1, List.map_cons,
      List.prod_cons]
    have h3 : ∀ s, act Q (List.range' 0 m) u (j :: (dn m ++ s)) = eps Q m j * u (dn m ++ j :: s) := by
      intro s
      unfold eps
      split_ifs with hj
      · rw [act_range'_dn j s m u hj h.vanish]; ring
      · have := act_range'_of_gt (Q := Q) j s (dn m) u fun i hi => by have := mem_dn.1 hi; omega
        rwa [dn_length] at this
    rw [h3, List.cons_append]; ring

/-! ### The gathered `ζ_l` -/

variable (Q)

/-- A row condition for each of the rows of lengths `l`, starting at position `p`. -/
def Rows (p : ℕ) : List ℕ → (List ℕ → K) → Prop
  | [], _ => True
  | a :: l, u => Row Q p a u ∧ Rows (p + a) l u

theorem zeta_row (a : ℕ) (l : List ℕ) : Row Q 0 a (zeta (K := K) (a :: l)) := by
  intro i hi
  rw [Nat.zero_add]
  refine ⟨_, funext (half_of_symm (Q := Q) i _ ?_ ?_)⟩
  · intro q w x y hq
    obtain ⟨k, rfl⟩ : ∃ k, a = i + (k + 2) := ⟨a - i - 2, by omega⟩
    subst hq
    simp only [zeta, List.take_length_add_append,
      List.drop_length_add_append, List.take_succ_cons, List.drop_succ_cons]
    rw [chi_perm (Multiset.range _) ((List.Perm.swap y x (w.take k)).append_left q)]
  · intro q w x hq
    obtain ⟨k, rfl⟩ : ∃ k, a = i + (k + 2) := ⟨a - i - 2, by omega⟩
    subst hq
    simp only [zeta, List.take_length_add_append, List.take_succ_cons]
    rw [chi, if_neg, zero_mul]
    intro e
    have h1 := Multiset.nodup_range (q.length + (k + 2))
    rw [← e, Multiset.coe_nodup, List.nodup_append] at h1
    simp at h1

/-- A row condition after a prefix. -/
theorem Half.of_prefix {a : ℕ} {i : ℕ} {u v : List ℕ → K} (c : List ℕ → K) (hv : Half Q i v)
    (h : ∀ q w : List ℕ, q.length = a → u (q ++ w) = c q * v w) : Half Q (a + i) u := by
  refine ⟨_, funext (half_of_symm (Q := Q) (a + i) _ ?_ ?_)⟩
  · intro q w x y hq
    have e : q = q.take a ++ q.drop a := (List.take_append_drop a q).symm
    rw [e, List.append_assoc, List.append_assoc, h _ _ (by simp; omega), h _ _ (by simp; omega),
      half_symm hv _ _ _ _ (by simp; omega)]
  · intro q w x hq
    have e : q = q.take a ++ q.drop a := (List.take_append_drop a q).symm
    rw [e, List.append_assoc, h _ _ (by simp; omega), half_same hv _ _ _ (by simp; omega), mul_zero]

theorem zeta_rows_aux (a : ℕ) (l : List ℕ) : ∀ (m : List ℕ) (p : ℕ), Rows Q p m (zeta (K := K) l) →
    Rows Q (a + p) m (zeta (K := K) (a :: l))
  | [], _, _ => trivial
  | b :: m, p, h => by
    refine ⟨fun i hi => ?_, ?_⟩
    · rw [Nat.add_assoc]
      exact Half.of_prefix Q (chi (Multiset.range a)) (h.1 i hi)
        fun q w hq => zeta_append a l q w hq
    · rw [Nat.add_assoc]; exact zeta_rows_aux a l m (p + b) h.2

theorem zeta_rows : ∀ l : List ℕ, Rows Q 0 l (zeta (K := K) l)
  | [] => trivial
  | a :: l => ⟨zeta_row Q a l, by
      rw [Nat.zero_add]; exact zeta_rows_aux Q a l l 0 (zeta_rows l)⟩

variable {Q}

theorem Rows.act {L : List ℕ} : ∀ {l : List ℕ} {p : ℕ} {u : List ℕ → K},
    (∀ i ∈ L, i + 2 ≤ p) → Rows Q p l u → Rows Q p l (RowWords.act Q L u)
  | [], _, _, _, _ => trivial
  | _ :: _, _, _, hL, h =>
    ⟨fun i hi => (h.1 i hi).act fun v => act_comm_right Q L (fun x hx => by have := hL x hx; omega) v,
      Rows.act (fun x hx => by have := hL x hx; omega) h.2⟩

theorem Rows.shift : ∀ {l : List ℕ} {q : List ℕ} {p : ℕ} {u : List ℕ → K},
    Rows Q (p + q.length) l u → Rows Q p l fun w => u (q ++ w)
  | [], _, _, _, _ => trivial
  | a :: _, q, p, _, h => ⟨h.1.shift, Rows.shift (by
      rw [show p + a + q.length = p + q.length + a by omega]; exact h.2)⟩

/-- After the gathering the rows of lengths `l₂, l₃, …` start at position `p + l₁`. -/
theorem rows_gather : ∀ (l : List ℕ) (a p : ℕ) (u : List ℕ → K), (a :: l).Pairwise (· ≥ ·) →
    Rows Q p (a :: l) u → Rows Q (p + a) l (act Q (gL p (a :: l)) u)
  | [], _, _, _, _, _ => trivial
  | b :: l, a, p, u, hl, h => by
    have hab : b ≤ a := (List.pairwise_cons.1 hl).1 b (by simp)
    have hl' := (List.pairwise_cons.1 hl).2
    rw [gL, act_append]
    have hge := gL_ge l b (p + a) b hl' fun y hy => (List.pairwise_cons.1 hl').1 y hy
    constructor
    · -- the end of the first row
      intro i hi
      have h1 : Half Q (p + (a - b) + i) (act Q (gL (p + a) (b :: l)) u) := by
        refine Half.act (i := p + (a - b) + i) ?_ fun v => act_comm_left Q _ (fun x hx => ?_) v
        · rw [Nat.add_assoc]; exact h.1 _ (by omega)
        · have := hge x hx; omega
      have h2 := h1.act (L := blL (p + (a - b)) b b) (j := p + (a - b) + b + i)
        fun v => T_act_blL Q b b _ i v hi
      rwa [show p + (a - b) + b + i = p + a + i by omega] at h2
    · -- the other rows
      refine Rows.act (fun x hx => ?_) (rows_gather l b (p + a) u hl' h.2)
      have := blL_lt _ _ _ x hx; omega

/-- The function that the gathering leaves on the front. -/
def front : List ℕ → List ℕ → K
  | [], w => if w = [] then 1 else 0
  | [a], w => chi (Multiset.range a) w
  | a :: b :: l, w => chi (Multiset.Ico b a) (w.take (a - b)) * front (b :: l) (w.drop (a - b))

/-- `[l₁ − 1, …, 0], [l₂ − 1, …, 0], …` -/
def wd (l : List ℕ) : List ℕ := (l.map dn).flatten

theorem range_add_Ico {a b : ℕ} (hab : b ≤ a) :
    Multiset.range b + Multiset.Ico b a = Multiset.range a := by
  have h : ∀ n, Multiset.range n = Multiset.Ico 0 n := fun n => by
    rw [← Finset.range_val, Finset.range_eq_Ico]; rfl
  rw [h, h, Multiset.Ico_add_Ico_eq_Ico (Nat.zero_le _) hab]

theorem front_support : ∀ (l : List ℕ) (a : ℕ) (w : List ℕ), (a :: l).Pairwise (· ≥ ·) →
    w.length = a → front (K := K) (a :: l) w ≠ 0 → (w : Multiset ℕ) = Multiset.range a
  | [], a, w, _, _, h => by
    by_contra hc; exact h (if_neg hc)
  | b :: l, a, w, hl, hw, h => by
    have hab : b ≤ a := (List.pairwise_cons.1 hl).1 b (by simp)
    have h1 : (w.take (a - b) : Multiset ℕ) = Multiset.Ico b a := by
      by_contra hc; exact h (by rw [front, chi, if_neg hc, zero_mul])
    have h2 := front_support l b (w.drop (a - b)) (List.pairwise_cons.1 hl).2 (by simp; omega)
      fun hc => h (by rw [front, hc, mul_zero])
    rw [← List.take_append_drop (a - b) w, ← Multiset.coe_add, h1, h2, add_comm, range_add_Ico hab]

theorem chi_range_dn {a b : ℕ} (hab : b ≤ a) (p : List ℕ) :
    chi (K := K) (Multiset.range a) (p ++ dn b) = chi (Multiset.Ico b a) p := by
  unfold chi
  refine if_congr ?_ rfl rfl
  rw [← Multiset.coe_add, coe_dn, ← range_add_Ico hab, add_comm (Multiset.range b)]
  exact add_left_inj _

/-- **The gathered `ζ_l`** on words that end in `wd (l₂, l₃, …)`. -/
theorem gather_eval (hQ : IsUnit Q) : ∀ (l : List ℕ) (a : ℕ), (a :: l).Pairwise (· ≥ ·) →
    ∃ c : K, IsUnit c ∧ ∀ w : List ℕ, w.length = a →
      act Q (gL 0 (a :: l)) (zeta (a :: l)) (w ++ wd l) = c * front (a :: l) w
  | [], a, _ => ⟨1, isUnit_one, fun w hw => by
      simp [gL, act, wd, zeta, front, ← hw]⟩
  | b :: l, a, hl => by
    have hab : b ≤ a := (List.pairwise_cons.1 hl).1 b (by simp)
    have hl' := (List.pairwise_cons.1 hl).2
    obtain ⟨c, hc, ih⟩ := gather_eval hQ l b hl'
    refine ⟨((dn b).map (eps Q b)).prod * c, IsUnit.mul ?_ hc, fun w hw => ?_⟩
    · rw [List.prod_isUnit_iff]
      intro x hx
      obtain ⟨y, _, rfl⟩ := List.mem_map.1 hx
      unfold eps
      split_ifs
      · exact (hQ.pow _).neg
      · exact hQ.pow _
    · obtain ⟨p, x, rfl, hp, hx⟩ : ∃ p x, w = p ++ x ∧ p.length = a - b ∧ x.length = b :=
        ⟨w.take (a - b), w.drop (a - b), (List.take_append_drop _ w).symm, by simp; omega,
          by simp; omega⟩
      set Y := act Q (gL a (b :: l)) (zeta (K := K) (a :: b :: l)) with hY
      have hrow : Row Q 0 b fun w' => Y (p ++ w') := by
        refine Row.shift fun i hi => ?_
        rw [hp, Nat.zero_add]
        refine Half.act (i := a - b + i) ?_ fun v => act_comm_left Q _ (fun x hx => ?_) v
        · have := zeta_row Q a (b :: l) (a - b + i) (by omega)
          rwa [Nat.zero_add] at this
        · have := gL_ge l b a b hl' (fun y hy => (List.pairwise_cons.1 hl').1 y hy) x hx
          omega
      have e1 : act Q (gL 0 (a :: b :: l)) (zeta (a :: b :: l)) (p ++ x ++ wd (b :: l))
          = act Q (blL 0 b b) (fun w' => Y (p ++ w')) (x ++ (dn b ++ wd l)) := by
        rw [gL, act_append, Nat.zero_add, Nat.zero_add, ← hY,
          show blL (a - b) b b = (blL 0 b b).map (· + p.length) by rw [blL_map, hp, Nat.zero_add],
          List.append_assoc, act_shift]
        simp [wd]
      have e2 : Y (p ++ (dn b ++ (x ++ wd l)))
          = chi (Multiset.range a) (p ++ dn b)
            * act Q (gL 0 (b :: l)) (zeta (b :: l)) (x ++ wd l) := by
        have hlen : (p ++ dn b).length = a := by simp [dn_length, hp]; omega
        rw [hY, ← List.append_assoc,
          show gL a (b :: l) = (gL 0 (b :: l)).map (· + (p ++ dn b).length) by
            rw [gL_map, hlen, Nat.zero_add], act_shift,
          show (fun w' => zeta (K := K) (a :: b :: l) (p ++ dn b ++ w'))
            = fun w' => chi (Multiset.range a) (p ++ dn b) * zeta (b :: l) w' from
          funext fun w' => zeta_append a _ _ w' hlen, act_smul]
      have e3 := act_blL_dn (Q := Q) b (wd l) x _ hrow
      rw [hx] at e3
      rw [e1, e3, e2, ih x hx, chi_range_dn hab, front, List.take_append_of_le_length (by omega),
        List.take_of_length_le (by omega), List.drop_append_of_le_length (by omega),
        List.drop_of_length_le (by omega), List.nil_append]
      by_cases hf : front (K := K) (b :: l) x = 0
      · rw [hf]; ring
      · have hperm : x.Perm (dn b) :=
          Multiset.coe_eq_coe.1 ((front_support l b x hl' hx hf).trans (coe_dn b).symm)
        rw [(hperm.map (eps Q b)).prod_eq]; ring

end QOU.BraidKnot.RowWords
