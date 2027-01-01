import CompactQuantumMetrics.OqSLDividedPowers

/-!
# Pairs of lattice words as leading terms

* `Dom c c'`: in every beginning, `c'` has at most as many low letters as `c`.
* `LeadAt X c d`: the operator `X` has a unit as entry at `(c, d)`, and its other entries are at pairs dominated by `(c, d)`.
* `hook q M p`: a crossing plus `q⁻¹`. Up to the factor `q + q⁻¹` it is a projection.
* `LeadAt.hook_mul`: multiplication by a hook takes the leading pair `(c, d)` to the one in which two neighbouring letters of `c`
  in falling order are exchanged.
* `Tight.eq`: a lattice word in which no such exchange can be undone within the lattice words is determined by its content.
* `lead_of_tight`: let `P` be a property of operators that is kept by multiplication by hooks and by transposition. If `(c, c)`
  leads in an operator with the property `P` for these words `c`, then so does every pair of lattice words of the same content.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function

variable {n M : ℕ} {R : Type*} [CommRing R]

/-! ### Exchanging two neighbouring letters -/

/-- The word `c` with the letters at `p` and `p + 1` exchanged. -/
def exch (p : Fin M) (c : W n (M + 1)) : W n (M + 1) := c ∘ Equiv.swap p.castSucc p.succ

theorem exch_exch (p : Fin M) (c : W n (M + 1)) : exch p (exch p c) = c := by
  funext x; simp [exch]

theorem exch_left (p : Fin M) (c : W n (M + 1)) : exch p c p.castSucc = c p.succ := by simp [exch]

theorem exch_right (p : Fin M) (c : W n (M + 1)) : exch p c p.succ = c p.castSucc := by simp [exch]

theorem exch_of_ne {p : Fin M} (c : W n (M + 1)) {x : Fin (M + 1)} (h1 : x ≠ p.castSucc) (h2 : x ≠ p.succ) :
    exch p c x = c x := by rw [exch, comp_apply, Equiv.swap_apply_of_ne_of_ne h1 h2]

theorem cnt_of_le (c : W n M) {t : ℕ} (h : M ≤ t) (x : Fin n) : cnt c t x = cnt c M x := by
  rw [cnt, cnt]; congr 1; ext s; have := s.2; simp only [mem_filter, mem_univ, true_and]; constructor <;> rintro ⟨-, h⟩ <;> exact ⟨by omega, h⟩

theorem cnt_mono (c : W n M) {s t : ℕ} (h : s ≤ t) (x : Fin n) : cnt c s x ≤ cnt c t x :=
  card_le_card fun k hk => by simp only [mem_filter, mem_univ, true_and] at hk ⊢; exact ⟨by omega, hk.2⟩

theorem cnt_congr {c d : W n M} {t : ℕ} (h : ∀ s : Fin M, (s : ℕ) < t → c s = d s) (x : Fin n) : cnt c t x = cnt d t x := by
  rw [cnt, cnt]; congr 1; ext s; simp only [mem_filter, mem_univ, true_and]
  exact ⟨fun h' => ⟨h'.1, h s h'.1 ▸ h'.2⟩, fun h' => ⟨h'.1, (h s h'.1).trans h'.2⟩⟩

theorem cnt_exch_of_le (p : Fin M) (c : W n (M + 1)) {t : ℕ} (h : t ≤ p) (x : Fin n) : cnt (exch p c) t x = cnt c t x :=
  cnt_congr (fun s hs => exch_of_ne c (fun e => by rw [e, Fin.val_castSucc] at hs; omega) fun e => by rw [e, Fin.val_succ] at hs; omega) x

theorem cnt_exch_succ (p : Fin M) (c : W n (M + 1)) (x : Fin n) :
    cnt (exch p c) (p + 1) x = cnt c p x + if c p.succ = x then 1 else 0 := by
  have h := cnt_succ (exch p c) p.castSucc x
  rw [Fin.val_castSucc, exch_left, cnt_exch_of_le p c le_rfl] at h
  exact h

theorem cnt_exch_of_ge (p : Fin M) (c : W n (M + 1)) {t : ℕ} (h : p + 2 ≤ t) (x : Fin n) : cnt (exch p c) t x = cnt c t x := by
  have h1 : ∀ s : Fin (M + 1), (Equiv.swap p.castSucc p.succ s : ℕ) < t ↔ (s : ℕ) < t := fun s => by
    by_cases h1 : s = p.castSucc
    · rw [h1, Equiv.swap_apply_left, Fin.val_succ, Fin.val_castSucc]; omega
    · by_cases h2 : s = p.succ
      · rw [h2, Equiv.swap_apply_right, Fin.val_succ, Fin.val_castSucc]; omega
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
  rw [cnt, cnt]
  refine card_equiv (Equiv.swap p.castSucc p.succ) fun s => ?_
  rw [mem_filter, mem_filter, h1]
  simp only [mem_univ, true_and]
  rfl

/-! ### Dominance -/

/-- The number of letters at most `j` among the first `t`. -/
def low (c : W n M) (t j : ℕ) : ℕ := ∑ x : Fin n, if (x : ℕ) ≤ j then cnt c t x else 0

theorem low_succ (c : W n M) (t : Fin M) (j : ℕ) : low c (t + 1) j = low c t j + if (c t : ℕ) ≤ j then 1 else 0 := by
  have h : ∀ x : Fin n, (if (x : ℕ) ≤ j then cnt c (t + 1) x else 0) =
      (if (x : ℕ) ≤ j then cnt c t x else 0) + if x = c t then (if (c t : ℕ) ≤ j then 1 else 0) else 0 := fun x => by
    rw [cnt_succ]
    by_cases h : x = c t
    · subst h; split_ifs <;> simp_all
    · rw [ite_eq_right (Ne.symm h), ite_eq_right h, add_zero, add_zero]
  rw [low, sum_congr rfl fun x _ => h x, sum_add_distrib, sum_ite_eq', ite_eq_left (mem_univ _), low]

/-- `c'` has, in every beginning, at most as many low letters as `c`. -/
def Dom (c c' : W n M) : Prop := ∀ t j, low c' t j ≤ low c t j

theorem Dom.trans {c c' c'' : W n M} (h : Dom c c') (h' : Dom c' c'') : Dom c c'' := fun t j => (h' t j).trans (h t j)

theorem Dom.refl (c : W n M) : Dom c c := fun _ _ => le_rfl

/-- The sum of all numbers of low letters. -/
def height (c : W n M) : ℕ := ∑ t ∈ range (M + 1), ∑ j ∈ range n, low c t j

theorem Dom.height_le {c c' : W n M} (h : Dom c c') : height c' ≤ height c := sum_le_sum fun t _ => sum_le_sum fun j _ => h t j

theorem Dom.eq_of_height {c c' : W n M} (h : Dom c c') (he : height c ≤ height c') : c' = c := by
  have h1 : ∀ t ≤ M, ∀ j < n, low c' t j = low c t j := by
    intro t ht j hj
    have h2 := (sum_eq_sum_iff_of_le fun t _ => sum_le_sum fun j _ => h t j).1 (le_antisymm h.height_le he) t (mem_range.2 (by omega))
    exact (sum_eq_sum_iff_of_le fun j _ => h t j).1 h2 j (mem_range.2 hj)
  funext s
  have h3 : ∀ j < n, ((c' s : ℕ) ≤ j ↔ (c s : ℕ) ≤ j) := fun j hj => by
    have h4 := h1 (s + 1) (by omega) j hj
    rw [low_succ, low_succ, h1 s (by omega) j hj] at h4
    by_cases h5 : (c' s : ℕ) ≤ j <;> by_cases h6 : (c s : ℕ) ≤ j <;> simp only [h5, h6, ite_true, ite_false, iff_self, iff_false, iff_true, not_true] at h4 ⊢ <;> omega
  exact Fin.ext (le_antisymm ((h3 _ (c s).2).2 le_rfl) ((h3 _ (c' s).2).1 le_rfl))

theorem low_exch_of_ne (p : Fin M) (c : W n (M + 1)) {t : ℕ} (h : t ≠ p + 1) (j : ℕ) : low (exch p c) t j = low c t j := by
  rcases Nat.lt_or_gt_of_ne h with h | h
  · simp only [low, cnt_exch_of_le p c (show t ≤ p by omega)]
  · simp only [low, cnt_exch_of_ge p c (show p + 2 ≤ t by omega)]

theorem low_exch (p : Fin M) (c : W n (M + 1)) (j : ℕ) :
    low (exch p c) (p + 1) j = low c p j + if (c p.succ : ℕ) ≤ j then 1 else 0 := by
  have h := low_succ (exch p c) p.castSucc j
  rw [Fin.val_castSucc, exch_left, low_exch_of_ne p c (show (p : ℕ) ≠ p + 1 by omega)] at h
  exact h

theorem low_mid (p : Fin M) (c : W n (M + 1)) (j : ℕ) :
    low c (p + 1) j = low c p j + if (c p.castSucc : ℕ) ≤ j then 1 else 0 := low_succ c p.castSucc j

theorem low_end (p : Fin M) (c : W n (M + 1)) (j : ℕ) :
    low c (p + 2) j = low c (p + 1) j + if (c p.succ : ℕ) ≤ j then 1 else 0 := low_succ c p.succ j

theorem dom_exch {p : Fin M} {c : W n (M + 1)} (h : c p.succ < c p.castSucc) : Dom (exch p c) c := by
  intro t j
  by_cases ht : t = p + 1
  · rw [ht, low_exch, low_mid]
    rw [Fin.lt_def] at h
    split_ifs <;> omega
  · rw [low_exch_of_ne p c ht]

theorem height_lt_exch {p : Fin M} {c : W n (M + 1)} (h : c p.succ < c p.castSucc) : height c < height (exch p c) := by
  refine lt_of_le_of_ne (dom_exch h).height_le fun he => ?_
  have h1 := congrFun ((dom_exch h).eq_of_height he.ge) p.castSucc
  rw [exch_left] at h1
  exact h.ne h1.symm

theorem Dom.exch {p : Fin M} {c c' : W n (M + 1)} (h : c p.succ < c p.castSucc) (hd : Dom c c') : Dom (exch p c) (exch p c') := by
  intro t j
  by_cases ht : t = p + 1
  · have h1 := hd p j
    have h2 := hd (p + 2) j
    rw [low_end, low_end, low_mid, low_mid] at h2
    rw [ht, low_exch, low_exch]
    rw [Fin.lt_def] at h
    split_ifs at h2 ⊢ <;> omega
  · rw [low_exch_of_ne p c ht, low_exch_of_ne p c' ht]; exact hd t j

/-! ### Leading pairs -/

/-- The pair `(c, d)` leads in `X`: the entry at `(c, d)` is a unit, and the others are at pairs dominated by `(c, d)`. -/
def LeadAt (X : Op R n M) (c d : W n M) : Prop := IsUnit (ker X c d) ∧ ∀ c' d', ker X c' d' ≠ 0 → Dom c c' ∧ Dom d d'

variable (q : Rˣ)

/-- The sum of a crossing and the unit `q⁻¹`, a projection up to the factor `q + q⁻¹`. -/
def hook (M p : ℕ) : Op R n (M + 1) := g q M p + ((q⁻¹ : Rˣ) : R) • 1

/-- Rings of operators on words, one for each length, that contain the hooks and are closed under transposition. -/
structure HookRings (S : ∀ M, Subring (Op R n M)) : Prop where
  hook_mem : ∀ {M p : ℕ}, p < M → hook q M p ∈ S (M + 1)
  tr_mem : ∀ {M : ℕ} {X : Op R n M}, X ∈ S M → tr X ∈ S M

variable {q} {S : ∀ M, Subring (Op R n M)}

theorem LeadAt.tr {X : Op R n M} {c d : W n M} (h : LeadAt X c d) : LeadAt (tr X) d c :=
  ⟨by rw [ker_tr]; exact h.1, fun c' d' h3 => (h.2 d' c' (by rwa [ker_tr] at h3)).symm⟩

theorem ker_g_exch (q : Rˣ) (p : Fin M) (d : W n (M + 1)) (hd : d p.castSucc ≠ d p.succ) :
    ∃ r : R, ∀ c, ker (g q M p) c d = r * (if c = d then 1 else 0) - if c = exch p d then 1 else 0 := ker_g q p.2 d hd

theorem ker_g_eq (q : Rˣ) : ∀ {M p : ℕ} (hp : p < M) (d : W n (M + 1)), d ⟨p, by omega⟩ = d ⟨p + 1, by omega⟩ →
    ∀ c, c ≠ d → ker (g q M p) c d = 0
  | M + 1, 0, _, d, hd => by
    revert d
    refine forall_con.2 fun j => forall_con.2 fun l K hd => forall_con.2 fun i => forall_con.2 fun k J hc => ?_
    have hjl : j = l := hd
    subst hjl
    rw [g_zero, tw_con]
    by_cases hJ : J = K
    · have h1 : ¬(i = j ∧ k = j) := fun h => hc (by rw [h.1, h.2, hJ])
      rw [ite_eq_left hJ, ite_eq_right h1, ite_eq_right h1, add_zero, neg_zero]
    · rw [ite_eq_right hJ]
  | M + 1, p + 1, hp, d, hd => by
    revert d
    refine forall_con.2 fun j d hd => forall_con.2 fun i c hc => ?_
    rw [g_succ, up_con]
    split_ifs with h
    · exact ker_g_eq q (Nat.lt_of_succ_lt_succ hp) d hd c fun e => hc (by rw [h, e])
    · rfl

theorem ker_g_support (q : Rˣ) (p : Fin M) (c d : W n (M + 1)) (h : ker (g q M p) c d ≠ 0) : c = d ∨ c = exch p d := by
  by_cases hd : d p.castSucc = d p.succ
  · by_contra hc
    push Not at hc
    exact h (ker_g_eq q p.2 d hd c hc.1)
  · obtain ⟨r, hr⟩ := ker_g_exch q p d hd
    rw [hr] at h
    by_contra hc
    push Not at hc
    exact h (by rw [ite_eq_right hc.1, mul_zero, zero_sub, ite_eq_right hc.2, neg_zero])

theorem ker_hook (p : Fin M) (c d : W n (M + 1)) :
    ker (hook q M p) c d = ker (g q M p) c d + ((q⁻¹ : Rˣ) : R) * if c = d then 1 else 0 := by
  rw [hook, ker_add, ker_smul, ker_one]

theorem ker_hook_support (p : Fin M) (c d : W n (M + 1)) (h : ker (hook q M p) c d ≠ 0) : c = d ∨ c = exch p d := by
  by_contra hc
  refine h ?_
  rw [ker_hook, ite_eq_right fun e => hc (Or.inl e), mul_zero, add_zero]
  by_contra h1
  exact hc (ker_g_support q p c d h1)

theorem LeadAt.hook_mul {p : Fin M} {c d : W n (M + 1)} {X : Op R n (M + 1)} (h : c p.succ < c p.castSucc) (hl : LeadAt X c d) :
    LeadAt (hook q M p * X) (exch p c) d := by
  obtain ⟨h1, h2⟩ := hl
  have hne : exch p c ≠ c := fun e => by
    have := congrFun e p.castSucc
    rw [exch_left] at this
    exact h.ne this
  refine ⟨?_, fun c' d' h3 => ?_⟩
  · have h4 : ∀ e, e ≠ c → ker (hook q M p) (exch p c) e * ker X e d = 0 := fun e he => by
      by_contra h5
      rcases ker_hook_support p _ _ (left_ne_zero_of_mul h5) with h6 | h6
      · have h7 := (h2 _ _ (right_ne_zero_of_mul h5)).1
        rw [← h6] at h7
        exact absurd h7.height_le (not_le_of_gt (height_lt_exch h))
      · exact he (by rw [← exch_exch p e, ← h6, exch_exch])
    rw [ker_mul, sum_eq_single c (fun e _ he => h4 e he) fun h => absurd (mem_univ _) h]
    obtain ⟨r, hr⟩ := ker_g_exch q p c h.ne'
    rw [ker_hook, hr, ite_eq_left (rfl : exch p c = exch p c), ite_eq_right hne, mul_zero, mul_zero, zero_sub, add_zero]
    exact isUnit_one.neg.mul h1
  · rw [ker_mul] at h3
    obtain ⟨e, -, he⟩ := exists_ne_zero_of_sum_ne_zero h3
    have h5 := h2 _ _ (right_ne_zero_of_mul he)
    refine ⟨?_, h5.2⟩
    rcases ker_hook_support p _ _ (left_ne_zero_of_mul he) with h6 | h6
    · rw [h6]; exact (dom_exch h).trans h5.1
    · rw [h6]; exact h5.1.exch h

/-! ### Descending to words made of runs -/

/-- Lattice words over the empty content. -/
def Lat (c : W n M) : Prop := ∀ (t : ℕ) (x y : Fin n), (x : ℕ) + 1 = y → cnt c t y ≤ cnt c t x

/-- No exchange of a smaller letter with the next one leads to a lattice word. -/
def Tight (c : W n (M + 1)) : Prop := ∀ p : Fin M, c p.castSucc < c p.succ → ¬ Lat (exch p c)

theorem cnt_mid (p : Fin M) (c : W n (M + 1)) (x : Fin n) :
    cnt c (p + 1) x = cnt c p x + if c p.castSucc = x then 1 else 0 := cnt_succ c p.castSucc x

theorem cnt_end (p : Fin M) (c : W n (M + 1)) (x : Fin n) :
    cnt c (p + 2) x = cnt c (p + 1) x + if c p.succ = x then 1 else 0 := cnt_succ c p.succ x

theorem Tight.step {c : W n (M + 1)} (hc : Lat c) (ht : Tight c) (p : Fin M) (h : c p.castSucc < c p.succ) :
    (c p.castSucc : ℕ) + 1 = c p.succ ∧ cnt c p (c p.castSucc) = cnt c p (c p.succ) := by
  by_contra hne
  refine ht p h fun t x y hxy => ?_
  by_cases h1 : t = p + 1
  · rw [h1, cnt_exch_succ, cnt_exch_succ]
    have h2 := hc p x y hxy
    by_cases h3 : c p.succ = y
    · subst h3
      have h4 : ¬c p.succ = x := fun e => by rw [e] at hxy; omega
      rw [ite_eq_left rfl, ite_eq_right h4, add_zero]
      have h5 := hc (p + 2) x _ hxy
      rw [cnt_end, cnt_end, cnt_mid, cnt_mid, ite_eq_left rfl, ite_eq_right h4, ite_eq_right h.ne] at h5
      by_cases h6 : c p.castSucc = x
      · subst h6
        have h7 : cnt c p (c p.castSucc) ≠ cnt c p (c p.succ) := fun e => hne ⟨hxy, e⟩
        omega
      · rw [ite_eq_right h6] at h5; omega
    · rw [ite_eq_right h3]; omega
  · have h2 := hc t x y hxy
    rcases Nat.lt_or_gt_of_ne h1 with h3 | h3
    · rwa [cnt_exch_of_le p c (by omega), cnt_exch_of_le p c (by omega)]
    · rwa [cnt_exch_of_ge p c (by omega), cnt_exch_of_ge p c (by omega)]

theorem Lat.first {c : W n (M + 1)} (hc : Lat c) : (c 0 : ℕ) = 0 := by
  by_contra h
  have h1 := hc 1 ⟨c 0 - 1, by omega⟩ (c 0) (by simp only; omega)
  have h2 : ∀ x, cnt c 1 x = if c 0 = x then 1 else 0 := fun x => by
    have := cnt_succ c 0 x; rwa [Fin.val_zero, cnt_zero, zero_add, zero_add] at this
  rw [h2, h2, ite_eq_left rfl, ite_eq_right fun e => by have := congrArg Fin.val e; simp only at this; omega] at h1
  omega

/-- Inside a tight lattice word all letters up to the last one have occurred equally often. -/
theorem Tight.level {c : W n (M + 1)} (hc : Lat c) (ht : Tight c) : ∀ (m : ℕ) (hm : m < M + 1) (z : Fin n), z ≤ c ⟨m, hm⟩ →
    cnt c (m + 1) z = cnt c (m + 1) (c ⟨m, hm⟩)
  | 0, hm, z, hz => by
    have h1 : z = c ⟨0, hm⟩ := Fin.ext (by have := hc.first; rw [Fin.le_def] at hz; change (c ⟨0, hm⟩ : ℕ) = 0 at this; omega)
    rw [← h1]
  | m + 1, hm, z, hz => by
    revert z
    let p : Fin M := ⟨m, by omega⟩
    have ih := Tight.level hc ht m (by omega)
    change ∀ z ≤ c p.castSucc, cnt c (p + 1) z = cnt c (p + 1) (c p.castSucc) at ih
    change ∀ z ≤ c p.succ, cnt c (p + 2) z = cnt c (p + 2) (c p.succ)
    intro z hz
    rcases lt_or_ge (c p.castSucc) (c p.succ) with h | h
    · obtain ⟨h1, h2⟩ := Tight.step hc ht p h
      rcases eq_or_lt_of_le hz with rfl | hz
      · rfl
      · have h3 : z ≤ c p.castSucc := by rw [Fin.lt_def] at hz; rw [Fin.le_def]; omega
        rw [cnt_end, cnt_end, ite_eq_right hz.ne', ite_eq_left rfl, ih z h3, cnt_mid, cnt_mid, ite_eq_left rfl, ite_eq_right h.ne]
        omega
    · by_cases h1 : (c p.succ : ℕ) = 0
      · have : z = c p.succ := Fin.ext (by rw [Fin.le_def] at hz; omega)
        rw [this]
      · exfalso
        have h2 := hc (p + 2) ⟨c p.succ - 1, by omega⟩ (c p.succ) (by simp only; omega)
        have h3 : ¬c p.succ = (⟨c p.succ - 1, by omega⟩ : Fin n) := fun e => by have := congrArg Fin.val e; simp only at this; omega
        rw [cnt_end, cnt_end, ite_eq_left rfl, ite_eq_right h3, ih _ h, ih ⟨c p.succ - 1, by omega⟩ (by
          rw [Fin.le_def] at h ⊢; simp only; omega)] at h2
        omega

theorem Tight.next {c : W n (M + 1)} (hc : Lat c) (ht : Tight c) (p : Fin M) :
    (c p.succ : ℕ) = 0 ∨ (c p.castSucc : ℕ) + 1 = c p.succ := by
  rcases lt_or_ge (c p.castSucc) (c p.succ) with h | h
  · exact Or.inr (Tight.step hc ht p h).1
  · refine Or.inl ?_
    by_contra h1
    have ih := Tight.level hc ht p (by omega)
    change ∀ z ≤ c p.castSucc, cnt c (p + 1) z = cnt c (p + 1) (c p.castSucc) at ih
    have h2 := hc (p + 2) ⟨c p.succ - 1, by omega⟩ (c p.succ) (by simp only; omega)
    have h3 : ¬c p.succ = (⟨c p.succ - 1, by omega⟩ : Fin n) := fun e => by have := congrArg Fin.val e; simp only at this; omega
    rw [cnt_end, cnt_end, ite_eq_left rfl, ite_eq_right h3, ih _ h, ih ⟨c p.succ - 1, by omega⟩ (by
      rw [Fin.le_def] at h ⊢; simp only; omega)] at h2
    omega

theorem Tight.not_split {c d : W n (M + 1)} (hc : Lat c) (hc' : Tight c) (hd : Lat d) (hd' : Tight d)
    (h : ∀ x, cnt c (M + 1) x = cnt d (M + 1) x) (p : Fin M) (hp : ∀ s ≤ p.castSucc, c s = d s) (h0 : (c p.succ : ℕ) = 0)
    (h1 : (d p.castSucc : ℕ) + 1 = d p.succ) : False := by
  have hlt : d p.castSucc < d p.succ := by rw [Fin.lt_def]; omega
  have h2 := (Tight.step hd hd' p hlt).2
  have hpre : ∀ x, cnt c (p + 1) x = cnt d (p + 1) x := cnt_congr fun s hs => hp s (by rw [Fin.le_def, Fin.val_castSucc]; omega)
  have h3 : cnt c (p + 1) (d p.castSucc) = cnt c (p + 1) (d p.succ) + 1 := by
    rw [hpre, hpre, cnt_mid, cnt_mid, ite_eq_left rfl, ite_eq_right hlt.ne, h2]
  have h4 : cnt c (p + 1) (d p.succ) < cnt c (M + 1) (d p.succ) := by
    have h5 := cnt_mono d (show p + 2 ≤ M + 1 by omega) (d p.succ)
    rw [cnt_end, ite_eq_left rfl] at h5
    rw [h, hpre]; omega
  -- between `p + 1` and the next occurrence of the letter nothing changes
  have h5 : ∀ m : ℕ, p + 1 ≤ m → m ≤ M + 1 → cnt c m (d p.succ) = cnt c (p + 1) (d p.succ) := by
    intro m
    induction m with
    | zero => intro h; omega
    | succ m ih =>
      intro h6 h7
      rcases Nat.lt_or_ge (p + 1) (m + 1) with h8 | h8
      swap
      · rw [show m + 1 = (p : ℕ) + 1 by omega]
      have h9 := ih (by omega) (by omega)
      obtain ⟨r, rfl⟩ : ∃ r, m = r + 1 := ⟨m - 1, by omega⟩
      let s : Fin M := ⟨r, by omega⟩
      change cnt c (s + 2) _ = _
      rw [cnt_end, show (s : ℕ) + 1 = r + 1 from rfl, h9]
      by_cases h10 : c s.succ = d p.succ
      · exfalso
        have h11 : ¬(c s.succ : ℕ) = 0 := by rw [h10]; omega
        have h12 := (Tight.next hc hc' s).resolve_left h11
        have h13 := (Tight.step hc hc' s (by rw [Fin.lt_def]; omega)).2
        have h14 : c s.castSucc = d p.castSucc := Fin.ext (by rw [h10] at h12; omega)
        rw [h10, h14] at h13
        by_cases h15 : r = p
        · have : s = p := Fin.ext h15
          rw [this] at h10; rw [h10] at h0; omega
        · have h16 := cnt_mono c (show p + 1 ≤ (s : ℕ) by simp only [s]; omega) (d p.castSucc)
          have h17 := cnt_mono c (show (s : ℕ) ≤ r + 1 by simp only [s]; omega) (d p.succ)
          omega
      · rw [ite_eq_right h10, add_zero]
  have := h5 (M + 1) (by omega) le_rfl
  omega

theorem Tight.eq {c d : W n (M + 1)} (hc : Lat c) (hc' : Tight c) (hd : Lat d) (hd' : Tight d)
    (h : ∀ x, cnt c (M + 1) x = cnt d (M + 1) x) : c = d := by
  have key : ∀ m : ℕ, ∀ s : Fin (M + 1), (s : ℕ) ≤ m → c s = d s := by
    intro m
    induction m with
    | zero =>
      intro s hs
      have : s = 0 := Fin.ext (by simpa using hs)
      rw [this]; exact Fin.ext (hc.first.trans hd.first.symm)
    | succ m ih =>
      intro s hs
      rcases Nat.lt_or_ge (s : ℕ) (m + 1) with h1 | h1
      · exact ih s (by omega)
      · let p : Fin M := ⟨m, by omega⟩
        have h2 : s = p.succ := Fin.ext (by simp only [p, Fin.val_succ]; omega)
        have hp : ∀ s ≤ p.castSucc, c s = d s := fun s hs => ih s hs
        rw [h2]
        have h3 := congrArg Fin.val (hp p.castSucc le_rfl)
        rcases Tight.next hc hc' p with h4 | h4 <;> rcases Tight.next hd hd' p with h5 | h5
        · exact Fin.ext (h4.trans h5.symm)
        · exact (Tight.not_split hc hc' hd hd' h p hp h4 h5).elim
        · exact (Tight.not_split hd hd' hc hc' (fun x => (h x).symm) p (fun s hs => (hp s hs).symm) h5 h4).elim
        · exact Fin.ext (by omega)
  exact funext fun s => key _ s le_rfl

/-- Let `P` be a property of operators that is kept by multiplication by hooks and by transposition. If the tight lattice words of
content `κ` lead in operators with the property `P`, then so does every pair of lattice words of content `κ`. -/
theorem lead_of_tight {P : Op R n (M + 1) → Prop} (hP : ∀ p < M, ∀ X, P X → P (hook q M p * X)) (hP' : ∀ X, P X → P (tr X)) {κ : Fin n → ℕ}
    (h0 : ∀ c : W n (M + 1), Lat c → Tight c → (∀ x, cnt c (M + 1) x = κ x) → ∃ X, P X ∧ LeadAt X c c) : ∀ (m : ℕ) (c d : W n (M + 1)),
    height c + height d ≤ m → Lat c → Lat d → (∀ x, cnt c (M + 1) x = κ x) → (∀ x, cnt d (M + 1) x = κ x) → ∃ X, P X ∧ LeadAt X c d := by
  have step : ∀ (m : ℕ), (∀ c d : W n (M + 1), height c + height d ≤ m → Lat c → Lat d →
      (∀ x, cnt c (M + 1) x = κ x) → (∀ x, cnt d (M + 1) x = κ x) → ∃ X, P X ∧ LeadAt X c d) → ∀ c d : W n (M + 1), height c + height d ≤ m + 1 → Lat d →
      (∀ x, cnt c (M + 1) x = κ x) → (∀ x, cnt d (M + 1) x = κ x) → ¬Tight c → ∃ X, P X ∧ LeadAt X c d := by
    intro m ih c d hm hd h h' ht
    rw [Tight] at ht
    push Not at ht
    obtain ⟨p, h1, h2⟩ := ht
    have h3 : exch p c p.succ < exch p c p.castSucc := by rwa [exch_left, exch_right]
    have h4 := height_lt_exch h3
    rw [exch_exch] at h4
    obtain ⟨X, hX, h5⟩ := ih (exch p c) d (by omega) h2 hd (fun x => by rw [cnt_exch_of_ge p c (by omega), h]) h'
    have h6 := h5.hook_mul (q := q) h3
    rw [exch_exch] at h6
    exact ⟨_, hP p p.2 _ hX, h6⟩
  intro m
  induction m with
  | zero =>
    intro c d hm hc hd h h'
    by_cases h1 : Tight c
    · by_cases h2 : Tight d
      · rw [← Tight.eq hc h1 hd h2 fun x => (h x).trans (h' x).symm]; exact h0 c hc h1 h
      · rw [Tight] at h2; push Not at h2; obtain ⟨p, h3, -⟩ := h2
        have := height_lt_exch (p := p) (c := exch p d) (by rwa [exch_left, exch_right])
        rw [exch_exch] at this; omega
    · rw [Tight] at h1; push Not at h1; obtain ⟨p, h3, -⟩ := h1
      have := height_lt_exch (p := p) (c := exch p c) (by rwa [exch_left, exch_right])
      rw [exch_exch] at this; omega
  | succ m ih =>
    intro c d hm hc hd h h'
    by_cases h1 : Tight c
    · by_cases h2 : Tight d
      · rw [← Tight.eq hc h1 hd h2 fun x => (h x).trans (h' x).symm]; exact h0 c hc h1 h
      · obtain ⟨X, hX, h3⟩ := step m ih d c (by omega) hc h' h h2
        exact ⟨tr X, hP' _ hX, h3.tr⟩
    · exact step m ih c d hm hd h h' h1

end QOU.AlgebraicSubstrate.OqMat.WordTower
