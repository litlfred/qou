import MathlibExt.MisraMiwa.RibbonOperator

/-!
# Singular vectors of the Fock space

Let `e ≥ 2`, and let `q = t` lie in the Jacobson radical of a subring `A` of `R`. A partition whose
rows are all divisible by `e` has no good node that can be removed, and these are the only ones
(`exists_low_of_not_dvd`).

`exists_singular`: **for each such partition `l` there is a vector of the lattice that is killed by
all `E i` and is congruent to `l` modulo `t`.**

The proof applies the operators `ribbon k` to the empty partition. Modulo `t`, `ribbon k` adds `e`
nodes to each of `k` rows (`rib_lead`). If `l` has `k` rows and `l'` arises from `l` by removing `e`
nodes from each row, then `ribbon k l'` is `l` plus a sum of partitions with more than `k` rows.

-- Ref: [kashiwara-miwa-stern1995] M. Kashiwara, T. Miwa, E. Stern, Decomposition of q-deformed Fock
--   spaces, Selecta Math. 1 (1995)
-- Ref: [leclerc-thibon1996] B. Leclerc, J.-Y. Thibon, Canonical bases of q-deformed Fock spaces,
--   Int. Math. Res. Not. 1996
-/

set_option autoImplicit false

universe v

namespace MisraMiwa.Rows

open Finset QuantumStrings Flips Ribbon SignSystem

variable {e : ℕ}

/-! ### Moves that do not change the order of the beads -/

theorem bd_eq_one {l : Rows} {x : ℤ} : bd l x = 1 ↔ ∃ j, l.pos j = x := by
  rw [← l.bead_iff]; unfold bd; split_ifs with h <;> simp [h]

theorem bd_eq_zero {l : Rows} {x : ℤ} : bd l x = 0 ↔ ∀ j, l.pos j ≠ x := by
  rw [← l.bead_false_iff]; unfold bd; split_ifs with h <;> simp [h]

theorem bd_ext {l l' : Rows} (h : ∀ x, bd l x = 1 ↔ bd l' x = 1) : l = l' :=
  bd_injective (funext fun x => by
    have h1 := bd_mem l x
    have h2 := bd_mem l' x
    have h3 := h x
    omega)

theorem diff_left (l l' : Rows) : ∃ m : ℤ, ∀ x < m, bd l x - bd l' x = 0 := by
  obtain ⟨m, _, h, _⟩ := exists_window l
  obtain ⟨m', _, h', _⟩ := exists_window l'
  exact ⟨min m m', fun x hx => by rw [h x (by omega), h' x (by omega)]; rfl⟩

theorem cross_window (he : 2 ≤ e) {l l' : Rows} {s : ℤ → ℤ}
    (h : hgt e (fun x => bd l x - bd l' x) = s) (hs : Ok (bd l) s) : ∃ m n : ℤ,
      (∀ x, x < m ∨ n ≤ x → s x = 0) ∧ cross e (bd l) s = cr e s (fun x => bd l x - s x) m n := by
  obtain ⟨m, hm⟩ := diff_left l l'
  obtain ⟨_, n, _, hn⟩ := exists_window l
  have h1 : ∀ x, x < m ∨ n ≤ x → s x = 0 := fun x hx => by
    rcases hx with hx | hx
    · rw [← h]; exact hgt_left he hm hx
    · have := hs x; rw [hn x hx] at this; omega
  exact ⟨m, n, h1, cross_eq h1⟩

theorem cross_nonneg (he : 2 ≤ e) {l l' : Rows} {s : ℤ → ℤ}
    (h : hgt e (fun x => bd l x - bd l' x) = s) (hs : Ok (bd l) s) : 0 ≤ cross e (bd l) s := by
  obtain ⟨m, n, -, h1⟩ := cross_window he h hs
  rw [h1]
  exact sum_nonneg fun x _ => mul_nonneg (hs x).1.1 (sum_nonneg fun d _ => (hs _).2.1)

/-- If no order changes, there is no resting bead between a moving bead and its target. -/
theorem cross_zero (he : 2 ≤ e) {l l' : Rows} {s : ℤ → ℤ}
    (h : hgt e (fun x => bd l x - bd l' x) = s) (hs : Ok (bd l) s) (h0 : cross e (bd l) s = 0)
    {x : ℤ} (hx : s x = 1) {d : ℕ} (h1 : 1 ≤ d) (h2 : d < e) : bd l (x + d) - s (x + d) = 0 := by
  obtain ⟨m, n, h3, h4⟩ := cross_window he h hs
  rw [h4] at h0
  have h5 := (sum_eq_zero_iff_of_nonneg fun x _ =>
    mul_nonneg (hs x).1.1 (sum_nonneg fun d _ => (hs _).2.1)).1 h0 x (mem_Ico.2 (by
      by_contra h6
      have := h3 x (by omega)
      omega))
  rw [hx, one_mul] at h5
  exact (sum_eq_zero_iff_of_nonneg fun d _ => (hs _).2.1).1 h5 d (mem_Ico.2 ⟨h1, h2⟩)

/-- If no order changes, each row grows by `e` or stays. -/
theorem len_of_cross_zero (he : 2 ≤ e) {l l' : Rows} {s : ℤ → ℤ}
    (h : hgt e (fun x => bd l x - bd l' x) = s) (hs : Ok (bd l) s) (h0 : cross e (bd l) s = 0)
    (j : ℕ) : l'.len j = l.len j + e * (s (l.pos j)).toNat := by
  obtain ⟨m, hm⟩ := diff_left l l'
  have hstep : ∀ x, s x - s (x - e) = bd l x - bd l' x := fun x => by
    rw [← h]; exact hgt_step he hm x
  have hbead : ∀ j, bd l (l.pos j) = 1 := fun j => bd_eq_one.2 ⟨j, rfl⟩
  let Q : Rows := ⟨fun j => l.len j + e * (s (l.pos j)).toNat, antitone_nat_of_succ_le fun j => by
      have h1 : l.len (j + 1) ≤ l.len j := l.anti (Nat.le_succ j)
      have h2 := hs (l.pos j)
      have h3 := hs (l.pos (j + 1))
      rcases (by omega : s (l.pos (j + 1)) = 0 ∨ s (l.pos (j + 1)) = 1) with h4 | h4
      · rw [h4, Int.toNat_zero, mul_zero, add_zero]; exact h1.trans (Nat.le_add_right _ _)
      rcases (by omega : s (l.pos j) = 0 ∨ s (l.pos j) = 1) with h5 | h5
      swap
      · rw [h4, h5]; exact Nat.add_le_add_right h1 _
      rw [h4, h5]
      by_contra h6
      simp only [Int.toNat_zero, mul_zero, add_zero, Int.toNat_one, mul_one] at h6
      have h7 : l.pos (j + 1) + ((l.len j - l.len (j + 1) + 1 : ℕ) : ℤ) = l.pos j := by
        unfold pos; push_cast [h1]; ring
      by_cases h8 : l.len j - l.len (j + 1) + 1 < e
      · have h9 := cross_zero he h hs h0 h4 (by omega) h8
        rw [h7, hbead, h5] at h9; omega
      · have h9 := hstep (l.pos j)
        rw [show l.pos j - (e : ℤ) = l.pos (j + 1) by omega, h4, h5, hbead] at h9
        have := bd_mem l' (l.pos j)
        omega,
    by
      obtain ⟨n, hn⟩ := l.fin
      refine ⟨n + (n - m).toNat + 1, ?_⟩
      have h1 := len_of_le l hn (show n ≤ n + (n - m).toNat + 1 by omega)
      have h2 : s (l.pos (n + (n - m).toNat + 1)) = 0 := by
        rw [← h]; exact hgt_left he hm (by unfold pos; omega)
      beta_reduce; rw [h1, h2]; simp⟩
  have hpos : ∀ j, Q.pos j = l.pos j + e * s (l.pos j) := fun j => by
    have h1 := hs (l.pos j)
    show ((l.len j + e * (s (l.pos j)).toNat : ℕ) : ℤ) - j = _
    rw [Nat.cast_add, Nat.cast_mul, Int.toNat_of_nonneg h1.1.1]; unfold pos; ring
  suffices h1 : l' = Q by rw [h1]
  refine bd_ext fun x => ?_
  have h1 := hstep x
  have h2 := hs x
  have h3 := hs (x - e)
  have h4 := bd_mem l' x
  have h5 := bd_mem l (x - e)
  have h6 := bd_mem l x
  rw [bd_eq_one (l := Q)]
  constructor
  · intro h7
    by_cases h8 : s (x - e) = 1
    · obtain ⟨j, hj⟩ := bd_eq_one.1 (show bd l (x - e) = 1 by omega)
      exact ⟨j, by rw [hpos, hj, h8]; ring⟩
    · obtain ⟨j, hj⟩ := bd_eq_one.1 (show bd l x = 1 by omega)
      exact ⟨j, by rw [hpos, hj, show s x = 0 by omega]; ring⟩
  · rintro ⟨j, hj⟩
    rw [hpos] at hj
    have h7 := hs (l.pos j)
    rcases (by omega : s (l.pos j) = 0 ∨ s (l.pos j) = 1) with h8 | h8
    · rw [h8, mul_zero, add_zero] at hj
      subst hj
      rw [hbead] at h1 h2; omega
    · rw [h8, mul_one] at hj
      rw [show x - (e : ℤ) = l.pos j by omega, h8] at h1
      omega

noncomputable section

variable {R : Type v} [CommRing R] {q : Rˣ} {A : Subring R} {t : A}

theorem pw_neg_nat' (c : ℕ) : pw (-q) (c : ℤ) = ((-q : R)) ^ c := by
  rw [pw_nat, Units.val_neg]

/-- **The coefficient modulo `q`**: a coefficient that is not divisible by `q` belongs to a
partition whose rows are those of `l`, some of them with `e` more nodes. -/
theorem rib_lead (he : 2 ≤ e) (ht : (t : R) = q) (l l' : Rows) :
    (∃ a ∈ A, rib q e l l' = (q * a : R)) ∨ (rib q e l l' = (1 : R) ∧
      ∃ f : ℕ → ℕ, (∀ j, f j ≤ 1) ∧ ∀ j, l'.len j = l.len j + e * f j) := by
  set s := hgt e fun x => bd l x - bd l' x with hs
  by_cases hV : Ok (bd l) s
  swap
  · exact .inl ⟨0, A.zero_mem, by rw [rib_neg q hs.symm hV, mul_zero]⟩
  rw [rib_pos q hs.symm hV]
  obtain ⟨c, hc⟩ := Int.eq_ofNat_of_zero_le (cross_nonneg he hs.symm hV)
  rcases c with _ | c
  · refine .inr ⟨by rw [hc]; exact pw_zero _, fun j => (s (l.pos j)).toNat, fun j => ?_,
      len_of_cross_zero he hs.symm hV hc⟩
    have := hV (l.pos j); show (s (l.pos j)).toNat ≤ 1; omega
  · refine .inl ⟨-(-(q : R)) ^ c, A.neg_mem (A.pow_mem (A.neg_mem (ht ▸ t.2)) c), ?_⟩
    rw [hc, pw_neg_nat', pow_succ]; ring

theorem rib_mem (he : 2 ≤ e) (ht : (t : R) = q) (l l' : Rows) : (rib q e l l' : R) ∈ A := by
  rcases rib_lead he ht l l' with ⟨a, ha, h⟩ | ⟨h, -⟩
  · rw [h, ← ht]; exact A.mul_mem t.2 ha
  · rw [h]; exact A.one_mem

theorem smul_single_mem {a : R} (ha : a ∈ A) (l : Rows) :
    a • Finsupp.single l (1 : R) ∈ L Rows A :=
  Submodule.smul_mem _ (⟨a, ha⟩ : A) (single_mem_L l)

/-- The ribbon operators preserve the lattice. -/
theorem ribbon_L (he : 2 ≤ e) (ht : (t : R) = q) (k : ℕ) {x : Rows →₀ R} (hx : x ∈ L Rows A) :
    ribbon q e k x ∈ L Rows A := by
  rw [L] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨l, rfl⟩ := hx
    rw [ribbon_single]
    exact Submodule.sum_mem _ fun l' _ => smul_single_mem (rib_mem he ht l l') l'
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [Subring.smul_def, map_smul]; exact Submodule.smul_mem _ r h1

theorem ribbon_supported (k : ℕ) {K : ℕ} {x : Rows →₀ R}
    (hx : x ∈ Finsupp.supported R R {l | l.nodes = K}) :
    ribbon q e k x ∈ Finsupp.supported R R {l | l.nodes = K + k * e} := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨l, hl, rfl⟩ := hx
    have hl : l.nodes = K := hl
    beta_reduce
    rw [ribbon_single]
    refine Submodule.sum_mem _ fun l' hl' => Submodule.smul_mem _ _
      (Finsupp.single_mem_supported R _ ?_)
    rw [← hl]; exact mem_ofNodes.1 hl'
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

/-- The coefficient of the partition in which the first `K` rows get `e` more nodes. -/
theorem rib_top (he : 2 ≤ e) {l l' : Rows} {K : ℕ} (h1 : ∀ j < K, l'.len j = l.len j + e)
    (h2 : ∀ j, K ≤ j → l'.len j = l.len j) : rib q e l l' = (1 : R) := by
  let s : ℤ → ℤ := fun x => if l.pos K < x then bd l x else 0
  have hp1 : ∀ j < K, l'.pos j = l.pos j + e := fun j hj => by
    unfold pos; rw [h1 j hj]; push_cast; ring
  have hp2 : ∀ j, K ≤ j → l'.pos j = l.pos j := fun j hj => by unfold pos; rw [h2 j hj]
  obtain ⟨m, _, hm, _⟩ := exists_window l
  obtain ⟨m', hm'⟩ := diff_left l l'
  have hh : hgt e (fun x => bd l x - bd l' x) = s := by
    refine hgt_unique he (m := min m' (l.pos K)) (fun x hx => hm' x (by omega)) (fun x => ?_)
      fun x hx => if_neg (by omega)
    have a1 := bd_mem l x
    have a2 := bd_mem l' x
    have a3 := bd_mem l (x - e)
    -- the beads of `l'`
    have a4 : bd l' x = 1 ↔ (x ≤ l.pos K ∧ bd l x = 1) ∨ (l.pos K < x - e ∧ bd l (x - e) = 1) := by
      rw [bd_eq_one, bd_eq_one, bd_eq_one]
      constructor
      · rintro ⟨j, hj⟩
        by_cases hjK : j < K
        · rw [hp1 j hjK] at hj
          have := l.pos_lt hjK
          exact .inr ⟨by omega, j, by omega⟩
        · rw [hp2 j (by omega)] at hj
          refine .inl ⟨?_, j, hj⟩
          rcases (not_lt.1 hjK).eq_or_lt with rfl | h
          · exact hj.ge
          · have := l.pos_lt h; omega
      · rintro (⟨h3, j, hj⟩ | ⟨h3, j, hj⟩)
        · have h4 : K ≤ j := by
            by_contra h4
            have := l.pos_lt (not_le.1 h4); omega
          exact ⟨j, by rw [hp2 j h4, hj]⟩
        · have h4 : j < K := l.pos_lt_iff.1 (by omega)
          exact ⟨j, by rw [hp1 j h4]; omega⟩
    show (if l.pos K < x then bd l x else 0) - (if l.pos K < x - e then bd l (x - e) else 0) = _
    split_ifs <;> omega
  have hs : Ok (bd l) s := fun x => by
    have := bd_mem l x
    show (0 ≤ (if l.pos K < x then bd l x else 0) ∧ (if l.pos K < x then bd l x else 0) ≤ 1) ∧
      0 ≤ bd l x - (if l.pos K < x then bd l x else 0) ∧
        bd l x - (if l.pos K < x then bd l x else 0) ≤ 1
    split_ifs <;> omega
  have hc : cross e (bd l) s = 0 := by
    refine finsum_eq_zero_of_forall_eq_zero fun x => ?_
    by_cases hx : l.pos K < x
    · rw [sum_eq_zero, mul_zero]
      intro d _
      show bd l (x + d) - (if l.pos K < x + d then bd l (x + d) else 0) = 0
      rw [if_pos (by omega), sub_self]
    · show (if l.pos K < x then bd l x else 0) * _ = 0
      rw [if_neg hx, zero_mul]
  rw [rib_pos q hh hs, hc]; exact pw_zero _

/-! ### The number of rows -/

/-- The number of rows. -/
def rows (l : Rows) : ℕ := Nat.find l.fin

theorem len_rows (l : Rows) : l.len l.rows = 0 := Nat.find_spec l.fin

theorem lt_rows {l : Rows} {j : ℕ} : j < l.rows ↔ l.len j ≠ 0 := by
  constructor
  · exact fun h => Nat.find_min l.fin h
  · intro h
    by_contra h1
    exact h (len_of_le l l.len_rows (not_lt.1 h1))

instance : DecidableEq Rows := fun l l' =>
  decidable_of_iff (∀ j < l.rows + l'.rows, l.len j = l'.len j) ⟨fun h => ext fun j => by
    by_cases hj : j < l.rows + l'.rows
    · exact h j hj
    · rw [len_of_le l l.len_rows (by omega), len_of_le l' l'.len_rows (by omega)],
    fun h j _ => by rw [h]⟩

theorem rows_le (l : Rows) : l.rows ≤ l.nodes := by
  have h1 : ∑ _j ∈ range l.rows, 1 ≤ ∑ j ∈ range l.rows, l.len j := sum_le_sum fun j hj => by
    have := lt_rows.1 (mem_range.1 hj); omega
  rw [sum_const, card_range, smul_eq_mul, mul_one] at h1
  exact h1

/-! ### Partitions without a good node that can be removed -/

omit [CommRing R] in
/-- The signs between two consecutive beads. -/
theorem part_gap (l : Rows) (i : ZMod e) (k : ℕ) :
    part (Maya.sig l.maya i) (l.pos (k + 1)) (l.pos k) =
      (if ((l.pos (k + 1) : ℤ) : ZMod e) = i then 1 else 0) -
        if ((l.pos k - 1 : ℤ) : ZMod e) = i then 1 else 0 := by
  have h1 : l.pos (k + 1) < l.pos k := l.pos_lt (Nat.lt_succ_self k)
  have h2 : ∀ x, l.pos (k + 1) < x → x < l.pos k → bd l x = 0 := fun x h3 h4 =>
    bd_eq_zero.2 fun j hj => by
      have h5 : j < k + 1 := l.pos_lt_iff.1 (by omega)
      have h6 : k < j := l.pos_lt_iff.1 (by omega)
      omega
  have h3 : ∀ x, Maya.sig l.maya i x = (if (x : ZMod e) = i then bd l x else 0) -
      if (x : ZMod e) = i then bd l (x + 1) else 0 := fun x => by
    rw [sig_eq_sg, sg]; split_ifs <;> simp
  rw [part, sum_congr rfl fun x _ => h3 x, sum_sub_distrib,
    sum_eq_single_of_mem (l.pos (k + 1)) (mem_Ico.2 ⟨le_rfl, h1⟩),
    sum_eq_single_of_mem (l.pos k - 1) (mem_Ico.2 ⟨by omega, by omega⟩), sub_add_cancel,
    bd_eq_one.2 ⟨k + 1, rfl⟩, bd_eq_one.2 ⟨k, rfl⟩]
  · intro x hx hne
    rw [mem_Ico] at hx
    rw [h2 _ (by omega) (by omega), ite_self]
  · intro x hx hne
    rw [mem_Ico] at hx
    rw [h2 _ (by omega) (by omega), ite_self]

omit [CommRing R] in
/-- A partition with a row that is not divisible by `e` has a good node that can be removed. -/
theorem exists_low_of_not_dvd (he : e ≠ 1) {l : Rows} (h : ¬ ∀ j, e ∣ l.len j) :
    ∃ (i : ZMod e) (l' : Rows), Low l' i l := by
  obtain ⟨j₀, h0⟩ := not_forall.1 h
  -- the last row that is not divisible by `e`
  obtain ⟨j, hj, hmax⟩ : ∃ j, ¬ e ∣ l.len j ∧ ∀ k, j < k → e ∣ l.len k := by
    have hne : ((range (l.rows + 1)).filter fun j => ¬ e ∣ l.len j).Nonempty :=
      ⟨j₀, mem_filter.2 ⟨mem_range.2 (by
        by_contra h1
        exact h0 (by rw [len_of_le l l.len_rows (by omega)]; exact dvd_zero e)), h0⟩⟩
    refine ⟨_, (mem_filter.1 (max'_mem _ hne)).2, fun k hk => ?_⟩
    by_contra h1
    have h2 : k ∈ (range (l.rows + 1)).filter fun j => ¬ e ∣ l.len j :=
      mem_filter.2 ⟨mem_range.2 (by
        by_contra h3
        exact h1 (by rw [len_of_le l l.len_rows (by omega)]; exact dvd_zero e)), h1⟩
    exact absurd (le_max' _ _ h2) (not_le.2 hk)
  set i : ZMod e := ((l.pos j - 1 : ℤ) : ZMod e) with hi
  have h1 : ∀ k, j < k → part (Maya.sig l.maya i) (l.pos (k + 1)) (l.pos k) = 0 := fun k hk => by
    obtain ⟨a, ha⟩ := hmax k hk
    obtain ⟨b, hb⟩ := hmax (k + 1) (by omega)
    have h2 : ((l.pos (k + 1) : ℤ) : ZMod e) = ((l.pos k - 1 : ℤ) : ZMod e) := by
      unfold pos; rw [ha, hb]; push_cast; simp; ring
    rw [part_gap, h2, sub_self]
  have h2 : part (Maya.sig l.maya i) (l.pos (j + 1)) (l.pos j) = -1 := by
    rw [part_gap, if_pos hi.symm, if_neg]
    · rfl
    · intro h3
      obtain ⟨a, ha⟩ := hmax (j + 1) (by omega)
      rw [hi, ZMod.intCast_eq_intCast_iff_dvd_sub] at h3
      refine hj (Int.natCast_dvd_natCast.1 ?_)
      have h4 : (l.len j : ℤ) = (l.pos j - 1 - l.pos (j + 1)) + e * a := by
        unfold pos; rw [ha]; push_cast; ring
      rw [h4]; exact dvd_add h3 (Dvd.intro _ rfl)
  have h3 : ∀ d, part (Maya.sig l.maya i) (l.pos (j + 1 + d)) (l.pos j) = -1 := fun d => by
    induction d with
    | zero => exact h2
    | succ d ih =>
      rw [← part_add _ (l.pos_lt (show j + 1 + d < j + 1 + (d + 1) by omega)).le
        (l.pos_lt (show j < j + 1 + d by omega)).le, ih, show j + 1 + (d + 1) =
            j + 1 + d + 1 by ring,
        h1 _ (by omega)]; rfl
  obtain ⟨m, n, hs⟩ := exists_supp (e := e) l
  set d := l.rows + m.natAbs with hd
  have h4 : l.pos (j + 1 + d) ≤ m := by
    unfold pos; rw [len_of_le l l.len_rows (by omega)]; push_cast; omega
  exact ⟨i, (exists_low_iff' he l i).2 (exists_isHigh (fun x => Maya.le_sig _ _ x)
    (fun x hx => (hs i).left x (by omega)) (fun x hx => (hs i).right x hx)
    (l.pos_lt (show j < j + 1 + d by omega)).le (by rw [h3]; decide))⟩

/-! ### The singular vectors -/

theorem nodes_empty : empty.nodes = 0 := by
  rw [nodes_eq empty (n := 0) rfl]; rfl

/-- The empty partition is killed by all `E i`. -/
theorem raise_empty (he : e ≠ 1) (i : ZMod e) :
    (signs he).E q (fun _ => 1) i (Finsupp.single empty (1 : R)) = 0 := by
  obtain ⟨m, n, h, -⟩ := (signs he).supp i empty
  rw [SignSystem.E, opE_eq _ _ (Finsupp.single_mem_supported R (1 : R) h), raise_single]
  refine sum_eq_zero fun p _ => ?_
  rw [if_neg, zero_smul]
  intro h1
  have := nodes_turn' (l := empty) (i := i) (p := p) h1
  rw [nodes_empty] at this; omega

/-- **Singular vectors.** For each partition `l` with rows divisible by `e` there is a vector of the
lattice that is killed by all `E i` and is congruent to `l` modulo `t`. -/
theorem exists_singular (he : 2 ≤ e) (he' : e ≠ 1) (ht : (t : R) = q) {l : Rows}
    (hl : ∀ j, e ∣ l.len j) : ∃ x ∈ L Rows A, x ∈ Finsupp.supported R R {l' | l'.nodes = l.nodes} ∧
      (∀ i, (signs he').E q (fun _ => 1) i x = 0) ∧
        x - Finsupp.single l 1 ∈ tL t (L Rows A) := by
  induction hN : l.nodes using Nat.strong_induction_on generalizing l with
  | _ N ih =>
  induction hK : N - l.rows using Nat.strong_induction_on generalizing l with
  | _ D ih' =>
  by_cases h0 : l.rows = 0
  · have h1 : l = empty := ext fun j => len_of_le l l.len_rows (by omega)
    subst h1
    exact ⟨_, single_mem_L _, Finsupp.single_mem_supported R _ hN, raise_empty he',
      by rw [sub_self]; exact Submodule.zero_mem _⟩
  -- remove `e` nodes from each row
  have h1 : ∀ j < l.rows, e ≤ l.len j := fun j hj =>
    Nat.le_of_dvd (Nat.pos_of_ne_zero (lt_rows.1 hj)) (hl j)
  let l₀ : Rows := ⟨fun j => l.len j - e, fun a b h => Nat.sub_le_sub_right (l.anti h) e,
    l.rows, by beta_reduce; rw [l.len_rows, Nat.zero_sub]⟩
  have h2 : ∀ j < l.rows, l.len j = l₀.len j + e := fun j hj => (Nat.sub_add_cancel (h1 j hj)).symm
  have h3 : ∀ j, l.rows ≤ j → l.len j = l₀.len j := fun j hj => by
    show l.len j = l.len j - e
    rw [len_of_le l l.len_rows hj, Nat.zero_sub]
  have h4 : l₀.len l.rows = 0 := by rw [← h3 _ le_rfl, l.len_rows]
  have h5 : l.nodes = l₀.nodes + l.rows * e := by
    rw [nodes_eq l l.len_rows, nodes_eq l₀ h4, size, size,
      sum_congr rfl fun j hj => h2 j (mem_range.1 hj), sum_add_distrib, sum_const, card_range,
      smul_eq_mul]
  have h6 : 0 < l.rows * e := Nat.mul_pos (by omega) (by omega)
  obtain ⟨x, hx1, hx2, hx3, hx4⟩ := ih l₀.nodes (by omega) (l := l₀)
    (fun j => Nat.dvd_sub (hl j) dvd_rfl) rfl
  set y := ribbon q e l.rows x with hy
  have hy1 : y ∈ L Rows A := ribbon_L he ht _ hx1
  have hy2 : y ∈ Finsupp.supported R R {l' | l'.nodes = N} := by
    have := ribbon_supported (q := q) (e := e) l.rows hx2
    rwa [← h5, hN] at this
  have hy3 : ∀ i, (signs he').E q (fun _ => 1) i y = 0 := fun i => by
    rw [hy, ribbon_E q he, hx3, map_zero]
  -- the leading terms of `y`
  have hy4 : y - ∑ l' ∈ ofNodes N, rib q e l₀ l' • Finsupp.single l' (1 : R) ∈ tL t (L Rows A) := by
    have h7 := map_tL ht (T := ribbon q e l.rows) (fun _ => ribbon_L he ht _) hx4
    rwa [map_sub, ribbon_single, ← h5, hN] at h7
  have hlN : l ∈ ofNodes N := mem_ofNodes.2 hN
  -- the partitions other than `l`
  have hz : ∀ l' ∈ ofNodes N, ∃ z ∈ L Rows A, z ∈ Finsupp.supported R R {l' | l'.nodes = N} ∧
      (∀ i, (signs he').E q (fun _ => 1) i z = 0) ∧ (l' ≠ l →
        z - rib q e l₀ l' • Finsupp.single l' (1 : R) ∈ tL t (L Rows A)) := by
    intro l' hl'
    have hl' := mem_ofNodes.1 hl'
    by_cases hne : l' = l
    · exact ⟨0, Submodule.zero_mem _, Submodule.zero_mem _, fun i => map_zero _,
        fun h => absurd hne h⟩
    rcases rib_lead he ht l₀ l' with ⟨a, ha, h7⟩ | ⟨h7, f, hf, h8⟩
    · refine ⟨0, Submodule.zero_mem _, Submodule.zero_mem _, fun i => map_zero _, fun _ => ?_⟩
      rw [zero_sub, h7, ← ht, mul_smul]
      exact Submodule.neg_mem _ ⟨_, smul_single_mem ha l', rfl⟩
    · -- `l'` has more rows than `l`
      have h9 : l.rows < l'.rows := by
        by_contra h9
        have g1 : l'.len l.rows = 0 := len_of_le l' l'.len_rows (not_lt.1 h9)
        have g2 : l'.nodes = l₀.nodes + e * ∑ j ∈ range l.rows, f j := by
          rw [nodes_eq l' g1, nodes_eq l₀ h4, size, size, mul_sum, ← sum_add_distrib]
          exact sum_congr rfl fun j _ => h8 j
        have g3 : ∑ j ∈ range l.rows, f j = l.rows := by
          have : e * ∑ j ∈ range l.rows, f j = e * l.rows := by rw [mul_comm e l.rows]; omega
          exact Nat.eq_of_mul_eq_mul_left (by omega) this
        have g4 : ∀ j ∈ range l.rows, f j = 1 := by
          refine (sum_eq_sum_iff_of_le fun j _ => hf j).1 ?_
          rw [g3, sum_const, card_range, smul_eq_mul, mul_one]
        refine hne (ext fun j => ?_)
        by_cases hj : j < l.rows
        · rw [h8, g4 j (mem_range.2 hj), mul_one, h2 j hj]
        · rw [len_of_le l' g1 (not_lt.1 hj), len_of_le l l.len_rows (not_lt.1 hj)]
      have h10 := rows_le l'
      obtain ⟨z, hz1, hz2, hz3, hz4⟩ := ih' (N - l'.rows) (by omega) (l := l')
        (fun j => by rw [h8]; exact (Nat.dvd_sub (hl j) dvd_rfl).add (Dvd.intro _ rfl)) hl' rfl
      exact ⟨z, hz1, hz2, hz3, fun _ => by rwa [h7, one_smul]⟩
  choose! z hz1 hz2 hz3 hz4 using hz
  have hsub := erase_subset l (ofNodes N)
  refine ⟨y - ∑ l' ∈ (ofNodes N).erase l, z l', Submodule.sub_mem _ hy1
    (Submodule.sum_mem _ fun l' h => hz1 l' (hsub h)), Submodule.sub_mem _ hy2
    (Submodule.sum_mem _ fun l' h => hz2 l' (hsub h)), fun i => ?_, ?_⟩
  · rw [map_sub, map_sum, hy3, sum_eq_zero fun l' h => hz3 l' (hsub h) i, sub_zero]
  · have h7 := Submodule.sum_mem (tL t (L Rows A)) fun l' (h : l' ∈ (ofNodes N).erase l) =>
      hz4 l' (hsub h) (mem_erase.1 h).1
    rw [sum_sub_distrib] at h7
    rw [← add_sum_erase _ _ hlN, rib_top he h2 h3, one_smul] at hy4
    have h8 := Submodule.sub_mem _ hy4 h7
    convert h8 using 1
    abel

end

end MisraMiwa.Rows
