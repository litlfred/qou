import HeckeTemperleyLieb.TLExceptionalGraphs

/-!
# The Temperley–Lieb action on the graph of type `D`

Let `m ≥ 2` be even and `k = 2 m`. The graph `D_{m+2}` has an arm `0 — 1 — ⋯ — m-1` and two more vertices `m`
and `m+1`, both joined to `m-1`. Let `K` be a commutative ring and `δ ∈ K` with `[1], …, [k+1]` and `2` units and
`[k+2] = 0`. Then `[1], …, [m]` on the arm and `[m+1]/2` on the two ends is an eigenvector of units for the
eigenvalue `δ`, so the Temperley–Lieb algebras with loop value `δ` act on the paths of the graph, and every
negligible element acts by zero.

* `sum_nbr`: a sum over the neighbours of a vertex;
* `eigen_D`: the eigenvector;
* `jw_D`: the projector `p_k` acts by zero;
* `rk_end_D`: between the end `0` of the arm and the vertex `c < m` the objects `V_c` and `V_{k-c}` occur, each
  once, and between `0` and each of the two ends `m`, `m+1` only `V_m`, once.

-- Ref: [kirillov-ostrik2002] On a q-analogue of the McKay correspondence and the ADE classification
-- of sl₂ conformal field theories.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLTypeD

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLNegligible IdempotentRankAtStalk
open QOU.HeckeTemperleyLieb.TLExceptional

/-! ### The graph -/

/-- One step away from the end `0` of the arm. -/
def Step (m a b : ℕ) : Prop := (a + 1 = b ∧ b ≤ m) ∨ (a + 1 = m ∧ b = m + 1)

instance (m a b : ℕ) : Decidable (Step m a b) := by unfold Step; infer_instance

/-- The graph `D_{m+2}` on the vertices `0, …, m+1`. -/
def AdjD (m : ℕ) (a b : Fin (m + 2)) : Prop := Step m a b ∨ Step m b a

instance (m : ℕ) : DecidableRel (AdjD m) := fun a b => by unfold AdjD; infer_instance

theorem adjD_symm (m : ℕ) (a b : Fin (m + 2)) (h : AdjD m a b) : AdjD m b a := Or.symm h

theorem adjD_comm (m : ℕ) (a b : Fin (m + 2)) : AdjD m a b ↔ AdjD m b a := Or.comm

/-- **A sum over the neighbours of a vertex.** -/
theorem sum_nbr {M : Type*} [AddCommMonoid M] {m : ℕ} (hm : 2 ≤ m) (f : ℕ → M) (c : Fin (m + 2)) :
    ∑ b ∈ univ.filter (AdjD m c), f b =
      if (c : ℕ) = 0 then f 1 else if (c : ℕ) + 1 < m then f (c - 1) + f (c + 1)
        else if (c : ℕ) + 1 = m then f (m - 2) + (f m + f (m + 1)) else f (m - 1) := by
  obtain ⟨c, hc⟩ := c
  have two : ∀ (a b : ℕ) (ha : a < m + 2) (hb : b < m + 2), a ≠ b →
      (univ.filter (AdjD m ⟨c, hc⟩) = {⟨a, ha⟩, ⟨b, hb⟩}) →
      ∑ x ∈ univ.filter (AdjD m ⟨c, hc⟩), f x = f a + f b := fun a b ha hb hab h => by
    rw [h, sum_pair fun e => hab (Fin.mk.inj_iff.1 e)]
  dsimp only
  split_ifs with h0 h1 h2
  · have : univ.filter (AdjD m ⟨c, hc⟩) = {⟨1, by omega⟩} := by
      ext x; simp only [mem_filter, mem_univ, true_and, mem_singleton, AdjD, Step, Fin.ext_iff]; omega
    rw [this, sum_singleton]
  · refine two (c - 1) (c + 1) (by omega) (by omega) (by omega) ?_
    ext x
    simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton, AdjD, Step, Fin.ext_iff]
    omega
  · have : univ.filter (AdjD m ⟨c, hc⟩) =
        {⟨m - 2, by omega⟩, ⟨m, by omega⟩, ⟨m + 1, by omega⟩} := by
      ext x
      simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton, AdjD, Step, Fin.ext_iff]
      omega
    rw [this, sum_insert, sum_pair]
    · simp [Fin.ext_iff]
    · simp only [mem_insert, mem_singleton, Fin.ext_iff]; omega
  · have : univ.filter (AdjD m ⟨c, hc⟩) = {⟨m - 1, by omega⟩} := by
      ext x; simp only [mem_filter, mem_univ, true_and, mem_singleton, AdjD, Step, Fin.ext_iff]; omega
    rw [this, sum_singleton]

theorem sum_nbr' {M : Type*} [AddCommMonoid M] {m : ℕ} (hm : 2 ≤ m) (f : ℕ → M) (c : Fin (m + 2)) :
    ∑ b ∈ univ.filter (AdjD m · c), f b =
      if (c : ℕ) = 0 then f 1 else if (c : ℕ) + 1 < m then f (c - 1) + f (c + 1)
        else if (c : ℕ) + 1 = m then f (m - 2) + (f m + f (m + 1)) else f (m - 1) := by
  rw [← sum_nbr hm f c]
  exact sum_congr (filter_congr fun b _ => adjD_comm m b c) fun _ _ => rfl

/-! ### The tables -/

/-- The number of the `V_i` between the end `0` of the arm and the vertex `c`. -/
def endD (m c i : ℕ) : ℕ :=
  if c < m then (if i = c ∨ i + c = 2 * m then 1 else 0) else if i = m then 1 else 0

/-- The number of the `V_i` between all vertices together and the vertex `c`. -/
def allD (m c i : ℕ) : ℕ :=
  if 2 * m < i then 0 else if c < m then
    min (min i (2 * m - i)) c + 1 + (if m ≤ i + c ∧ i ≤ m + c ∧ (i + m + c) % 2 = 0 then 1 else 0)
  else (min i (2 * m - i) + 2) / 2

theorem allD_end {m c i : ℕ} (hc : m ≤ c) (hi : i ≤ 2 * m) : allD m c i = (min i (2 * m - i) + 2) / 2 := by
  rw [allD, if_neg (by omega), if_neg (by omega)]

theorem allD_top (m c : ℕ) : allD m c (2 * m + 1) = 0 := if_pos (by omega)

/-- The number of the `V_i` between `V_m` and `V_c`, for `c < m`. -/
def indD (m c i : ℕ) : ℕ := if m ≤ i + c ∧ i ≤ m + c ∧ (i + m + c) % 2 = 0 then 1 else 0

theorem allD_eq {m c i : ℕ} (hc : c < m) (hi : i ≤ 2 * m) :
    allD m c i = min (min i (2 * m - i)) c + 1 + indD m c i := by
  rw [allD, if_neg (by omega), if_pos hc, indD]

theorem indD_spec (m c i : ℕ) : (m ≤ i + c ∧ i ≤ m + c ∧ (i + m + c) % 2 = 0) ∧ indD m c i = 1 ∨
    ¬(m ≤ i + c ∧ i ≤ m + c ∧ (i + m + c) % 2 = 0) ∧ indD m c i = 0 := by
  by_cases h : m ≤ i + c ∧ i ≤ m + c ∧ (i + m + c) % 2 = 0
  · exact Or.inl ⟨h, if_pos h⟩
  · exact Or.inr ⟨h, if_neg h⟩

theorem indD_rec {m n c : ℕ} (h0 : 0 < c ∧ c + 1 < m) :
    indD m c (n + 2) + indD m c n = indD m (c - 1) (n + 1) + indD m (c + 1) (n + 1) := by
  have a := indD_spec m c (n + 2)
  have b := indD_spec m c n
  have d := indD_spec m (c - 1) (n + 1)
  have e := indD_spec m (c + 1) (n + 1)
  omega

theorem min_step {m n c : ℕ} (h0 : 0 < c ∧ c + 1 < m) (hn : n + 1 < 2 * m) :
    min (min (n + 2) (2 * m - (n + 2))) c + min (min n (2 * m - n)) c =
      min (min (n + 1) (2 * m - (n + 1))) (c - 1) + min (min (n + 1) (2 * m - (n + 1))) (c + 1) := by
  rcases Nat.lt_trichotomy (n + 1) m with h | h | h
  · rw [min_eq_left (show n + 2 ≤ 2 * m - (n + 2) by omega), min_eq_left (show n ≤ 2 * m - n by omega),
      min_eq_left (show n + 1 ≤ 2 * m - (n + 1) by omega)]
    omega
  · omega
  · rw [min_eq_right (show 2 * m - (n + 2) ≤ n + 2 by omega), min_eq_right (show 2 * m - n ≤ n by omega),
      min_eq_right (show 2 * m - (n + 1) ≤ n + 1 by omega)]
    omega

theorem allD_rec_fork {m : ℕ} (hm : 2 ≤ m) (he : m % 2 = 0) (n : ℕ) (hn : n + 1 ≤ 2 * m) :
    allD m (m - 1) (n + 2) + allD m (m - 1) n =
      allD m (m - 2) (n + 1) + (allD m m (n + 1) + allD m (m + 1) (n + 1)) := by
  have h4 : ¬ n + 1 < 2 * m → allD m (m - 1) (n + 2) = 0 := fun h => if_pos (by omega)
  rw [allD_eq (c := m - 2) (by omega) (by omega), allD_end le_rfl (by omega),
    allD_end (c := m + 1) (by omega) (by omega), allD_eq (c := m - 1) (i := n) (by omega) (by omega)]
  have a1 := indD_spec m (m - 2) (n + 1)
  have a2 := indD_spec m (m - 1) n
  by_cases h : n + 1 < 2 * m
  · rw [allD_eq (by omega) (by omega)]
    have a3 := indD_spec m (m - 1) (n + 2)
    rcases Nat.lt_trichotomy (n + 1) m with h' | h' | h'
    · rw [min_eq_left (show n + 2 ≤ 2 * m - (n + 2) by omega), min_eq_left (show n ≤ 2 * m - n by omega),
        min_eq_left (show n + 1 ≤ 2 * m - (n + 1) by omega)]
      omega
    · omega
    · rw [min_eq_right (show 2 * m - (n + 2) ≤ n + 2 by omega),
        min_eq_right (show 2 * m - n ≤ n by omega), min_eq_right (show 2 * m - (n + 1) ≤ n + 1 by omega)]
      omega
  · rw [h4 h]
    omega

theorem allD_rec_end {m : ℕ} (hm : 2 ≤ m) (he : m % 2 = 0) (n : ℕ) (hn : n + 1 ≤ 2 * m) {c : ℕ} (hc : m ≤ c) :
    allD m c (n + 2) + allD m c n = allD m (m - 1) (n + 1) := by
  have h4 : ¬ n + 1 < 2 * m → allD m c (n + 2) = 0 := fun h => if_pos (by omega)
  rw [allD_eq (c := m - 1) (by omega) (by omega), allD_end (c := c) (i := n) (by omega) (by omega)]
  have a1 := indD_spec m (m - 1) (n + 1)
  by_cases h : n + 1 < 2 * m
  · rw [allD_end (by omega) (by omega)]
    omega
  · rw [h4 h]
    omega

theorem allD_rec {m : ℕ} (hm : 2 ≤ m) (he : m % 2 = 0) (n : ℕ) (hn : n + 1 ≤ 2 * m) (c : Fin (m + 2)) :
    allD m c (n + 2) + allD m c n = ∑ b ∈ univ.filter (AdjD m · c), allD m b (n + 1) := by
  rw [sum_nbr' hm (fun b => allD m b (n + 1)) c]
  obtain ⟨c, hc⟩ := c
  dsimp only
  have h4 : ¬ n + 1 < 2 * m → allD m c (n + 2) = 0 := fun h => if_pos (by omega)
  split_ifs with h0 h5 h6
  · subst h0
    rw [allD_eq (c := 1) (by omega) (by omega), allD_eq (c := 0) (i := n) (by omega) (by omega)]
    have a1 := indD_spec m 1 (n + 1)
    have a2 := indD_spec m 0 n
    rw [Nat.min_zero]
    by_cases h : n + 1 < 2 * m
    · rw [allD_eq (by omega) (by omega), Nat.min_zero,
        min_eq_right (show 1 ≤ min (n + 1) (2 * m - (n + 1)) by omega)]
      have a3 := indD_spec m 0 (n + 2)
      omega
    · rw [h4 h, show 2 * m - (n + 1) = 0 by omega, Nat.min_zero, Nat.zero_min]
      omega
  · rw [allD_eq (c := c - 1) (by omega) (by omega), allD_eq (c := c + 1) (by omega) (by omega),
      allD_eq (c := c) (i := n) (by omega) (by omega)]
    have hi := indD_rec (m := m) (n := n) (c := c) (by omega)
    by_cases h : n + 1 < 2 * m
    · rw [allD_eq (by omega) (by omega)]
      have h7 := min_step (m := m) (n := n) (c := c) (by omega) h
      omega
    · rw [h4 h]
      have h7 := indD_spec m c (n + 2)
      rw [show 2 * m - (n + 1) = 0 by omega]
      omega
  · obtain rfl : c = m - 1 := by omega
    exact allD_rec_fork hm he n hn
  · exact allD_rec_end hm he n hn (by omega)

theorem endD_arm {m c : ℕ} (hc : c < m) (i : ℕ) :
    (i = c ∨ i + c = 2 * m) ∧ endD m c i = 1 ∨ ¬(i = c ∨ i + c = 2 * m) ∧ endD m c i = 0 := by
  rw [endD, if_pos hc]
  by_cases h : i = c ∨ i + c = 2 * m
  · exact Or.inl ⟨h, if_pos h⟩
  · exact Or.inr ⟨h, if_neg h⟩

theorem endD_end {m c : ℕ} (hc : m ≤ c) (i : ℕ) : i = m ∧ endD m c i = 1 ∨ i ≠ m ∧ endD m c i = 0 := by
  rw [endD, if_neg (by omega)]
  by_cases h : i = m
  · exact Or.inl ⟨h, if_pos h⟩
  · exact Or.inr ⟨h, if_neg h⟩

theorem endD_rec {m : ℕ} (hm : 2 ≤ m) (n : ℕ) (hn : n + 1 ≤ 2 * m) (c : Fin (m + 2)) :
    endD m c (n + 2) + endD m c n = ∑ b ∈ univ.filter (AdjD m · c), endD m b (n + 1) := by
  rw [sum_nbr' hm (fun b => endD m b (n + 1)) c]
  obtain ⟨c, hc⟩ := c
  dsimp only
  split_ifs with h0 h5 h6
  · subst h0
    have a1 := endD_arm (show 1 < m by omega) (n + 1)
    have a2 := endD_arm (show 0 < m by omega) n
    have a3 := endD_arm (show 0 < m by omega) (n + 2)
    omega
  · have a0 := endD_arm (show c - 1 < m by omega) (n + 1)
    have a1 := endD_arm (show c + 1 < m by omega) (n + 1)
    have a2 := endD_arm (show c < m by omega) n
    have a3 := endD_arm (show c < m by omega) (n + 2)
    omega
  · have a0 := endD_arm (show m - 2 < m by omega) (n + 1)
    have a1 := endD_end (le_refl m) (n + 1)
    have a4 := endD_end (show m ≤ m + 1 by omega) (n + 1)
    have a2 := endD_arm (show c < m by omega) n
    have a3 := endD_arm (show c < m by omega) (n + 2)
    omega
  · have a0 := endD_arm (show m - 1 < m by omega) (n + 1)
    have a2 := endD_end (show m ≤ c by omega) n
    have a3 := endD_end (show m ≤ c by omega) (n + 2)
    omega

theorem endD_one {m : ℕ} (hm : 2 ≤ m) (c : ℕ) : endD m c 1 = if c = 1 then 1 else 0 := by
  rcases Nat.lt_or_ge c m with h | h
  · have := endD_arm h 1
    split_ifs <;> omega
  · have := endD_end h 1
    split_ifs <;> omega

theorem endD_c_zero {m : ℕ} (hm : 2 ≤ m) (c : ℕ) : endD m c 0 = if c = 0 then 1 else 0 := by
  rcases Nat.lt_or_ge c m with h | h
  · have := endD_arm h 0
    split_ifs <;> omega
  · have := endD_end h 0
    split_ifs <;> omega

theorem allD_one {m : ℕ} (hm : 2 ≤ m) (c : ℕ) :
    allD m c 1 = if c = 0 then 1 else if c + 1 < m then 2 else if c + 1 = m then 3 else 1 := by
  rcases Nat.lt_or_ge c m with h | h
  · rw [allD_eq h (by omega)]
    have := indD_spec m c 1
    split_ifs <;> omega
  · rw [allD_end h (by omega)]
    split_ifs <;> omega

theorem allD_zero {m : ℕ} (hm : 2 ≤ m) (c : ℕ) : allD m c 0 = 1 := by
  rcases Nat.lt_or_ge c m with h | h
  · rw [allD_eq h (Nat.zero_le _)]
    have := indD_spec m c 0
    omega
  · rw [allD_end h (Nat.zero_le _)]; omega

/-! ### The eigenvector -/

variable {K : Type*} [CommRing K] {δ : K}

/-- `[m] = [m+2]` when `[2m+2] = 0`. -/
theorem qint_middle {m : ℕ} (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h0 : qint δ (2 * m + 2) = 0) :
    qint δ (m + 2) = qint δ m := by
  have h1 := qint_add_succ (δ := δ) (m + 1) m
  rw [show m + 1 + m + 1 = 2 * m + 2 by ring, h0] at h1
  refine sub_eq_zero.1 ((hg m (by omega)).mul_left_eq_zero.1 ?_)
  linear_combination -h1

/-- The eigenvector of `D_{m+2}`: `[1], …, [m]` on the arm and `[m+1]/2` on the two ends. -/
noncomputable def vecD {m : ℕ} (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h2 : IsUnit (2 : K))
    (a : Fin (m + 2)) : Kˣ :=
  if h : (a : ℕ) < m then uq hg a (by omega) else uq hg m (by omega) * h2.unit⁻¹

/-- The values of the eigenvector. -/
noncomputable def valD (δ h : K) (m a : ℕ) : K := if a < m then qint δ (a + 1) else qint δ (m + 1) * h

theorem vecD_val {m : ℕ} (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h2 : IsUnit (2 : K)) (a : Fin (m + 2)) :
    ((vecD hg h2 a : Kˣ) : K) = valD δ ((h2.unit⁻¹ : Kˣ) : K) m a := by
  unfold vecD valD
  split_ifs with h
  · rfl
  · rw [Units.val_mul]; rfl

theorem eigen_D {m : ℕ} (hm : 2 ≤ m) (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h2 : IsUnit (2 : K))
    (h0 : qint δ (2 * m + 2) = 0) (a : Fin (m + 2)) :
    ∑ x ∈ univ.filter (AdjD m a), (vecD hg h2 x : K) = δ * vecD hg h2 a := by
  have hh : (2 : K) * ((h2.unit⁻¹ : Kˣ) : K) = 1 := h2.mul_val_inv
  have hq := qint_middle hg h0
  simp only [vecD_val]
  generalize ((h2.unit⁻¹ : Kˣ) : K) = h at hh ⊢
  rw [sum_nbr hm (valD δ h m) a]
  obtain ⟨a, ha⟩ := a
  dsimp only
  have lt : ∀ {x}, x < m → valD δ h m x = qint δ (x + 1) := fun hx => if_pos hx
  have ge : ∀ {x}, m ≤ x → valD δ h m x = qint δ (m + 1) * h := fun hx => if_neg (by omega)
  split_ifs with h1 h3 h4
  · subst h1
    rw [lt (by omega), lt (by omega), zero_add, qint_one, mul_one]; exact qint_two δ
  · obtain ⟨a, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
    rw [lt (by omega), lt (by omega), lt (by omega), Nat.add_sub_cancel, qint_add_two δ (a + 1)]; ring
  · obtain ⟨b, rfl⟩ : ∃ b, m = b + 2 := ⟨m - 2, by omega⟩
    obtain rfl : a = b + 1 := by omega
    rw [lt (by omega), ge (by omega), ge (by omega), lt (by omega), Nat.add_sub_cancel,
      qint_add_two δ (b + 1)]
    linear_combination (δ * qint δ (b + 1 + 1) - qint δ (b + 1)) * hh
  · rw [lt (by omega), ge (by omega), show m - 1 + 1 = m by omega]
    rw [qint_add_two] at hq
    linear_combination (-qint δ m) * hh - h * hq

/-- The edge weights of `D_{m+2}`. -/
noncomputable abbrev weightD {m : ℕ} (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h2 : IsUnit (2 : K)) :
    Fin (m + 2) → Fin (m + 2) → K := wt (vecD hg h2)

/-- **`p_{2m}` acts by zero on the paths of `D_{m+2}`.** -/
theorem jw_D {m : ℕ} (hm : 2 ≤ m) (he : m % 2 = 0) (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1)))
    (h2 : IsUnit (2 : K)) (h0 : qint δ (2 * m + 2) = 0) :
    wRepE (adjD_symm m) (w := weightD hg h2) (weight_of_eigenvector _ (eigen_D hm hg h2 h0)).1
      (weight_of_eigenvector _ (eigen_D hm hg h2 h0)).2 (2 * m) (jw δ (2 * m)) = 0 := by
  refine wRepE_jw_eq_zero _ _ _ hg (fun n (c : Fin (m + 2)) => allD m c (n + 1)) (fun c => ?_) (fun _ c => ?_)
    (fun n hn c => allD_rec hm he (n + 1) (by omega) c) fun c => if_pos (by omega)
  · have h1 := sum_nbr' hm (fun _ => 1) c
    rw [card_eq_sum_ones]
    exact (allD_one hm c).trans h1.symm
  · have h1 := allD_rec hm he 0 (by omega) c
    rw [allD_zero hm] at h1
    exact h1

/-- **The ranks from the end of the arm.** -/
theorem rk_end_D {m : ℕ} (hm : 2 ≤ m) (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1)))
    (h2 : IsUnit (2 : K)) (h0 : qint δ (2 * m + 2) = 0) (n : ℕ) (hn : n ≤ 2 * m) (c : Fin (m + 2)) :
    rk (cutE (adjD_symm m) (· = 0) c (weight_of_eigenvector _ (eigen_D hm hg h2 h0)).1
      (weight_of_eigenvector _ (eigen_D hm hg h2 h0)).2 n (jw δ n)) = fun _ => endD m c (n + 1) := by
  refine rk_jw _ _ _ _ hg (fun n (c : Fin (m + 2)) => endD m c (n + 1)) (fun c => ?_) (fun _ c => ?_)
    (fun n hn c => endD_rec hm (n + 1) (by omega) c) n hn c
  · have h1 : (univ.filter fun b : Fin (m + 2) => b = 0 ∧ AdjD m b c) = if (c : ℕ) = 1 then {0} else ∅ := by
      ext b
      have h0 : b = 0 ↔ (b : ℕ) = 0 := Fin.ext_iff
      simp only [mem_filter, mem_univ, true_and, h0]
      split_ifs with h
      · rw [mem_singleton, h0]
        unfold AdjD Step
        omega
      · refine iff_of_false ?_ (notMem_empty _)
        unfold AdjD Step
        omega
    rw [h1]
    refine (endD_one hm c).trans ?_
    split_ifs <;> simp
  · have h1 := endD_rec hm 0 (by omega) c
    refine Eq.trans ?_ h1
    refine congrArg (endD m c 2 + ·) (Eq.symm ?_)
    have h2 : c = 0 ↔ (c : ℕ) = 0 := Fin.ext_iff
    simp only [h2]
    exact endD_c_zero hm c

end QOU.HeckeTemperleyLieb.TLTypeD
