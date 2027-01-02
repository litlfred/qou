/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# Content vectors of one shape: admissible swaps connect them

Pure combinatorics, toward the blocks of the cable cut (`CableJMShapeCut`).

* `IsCont.sw_adm`: swapping neighbouring entries at distance `≥ 2` keeps a content vector.
* `IsCont.alt_up`, `IsCont.alt_dn`: for `a ≥ 0` the entries `a, a + 1` alternate starting with
  `a` (and mirror for `a ≤ 0`), stated by counts (`cnt`); the proof uses only the
  Okounkov–Vershik "between" rule.
* `tail_free_up`, `tail_free_dn`: if `w` ends in `c` and `u` has the same contents, no `c` or
  `c ± 1` follows the last `c` of `u` (compare the alternation counts of `u` and `w`).
* `reach_of_cnt`: **Okounkov–Vershik connectivity**. Two content vectors with the same contents
  are joined by admissible swaps: bubble the last `c` of `u` to the end, then induct on length.

The contents of a content vector form the multiset of contents of a Young diagram, so "same
contents" is "same shape", and the vectors of one shape are its standard tableaux.

-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, Selecta Math. 2 (1996) 581–605, §5–6.
-/
import QOU.MassTheory.MTower.CableContentVectors

namespace QOU.MassTheory.MTower.CableContentVectors

/-- How often `a` occurs among the first `n` entries. -/
def cnt (n : ℕ) (v : ℕ → ℤ) (a : ℤ) : ℕ := ((Finset.range n).filter (fun k => v k = a)).card

theorem cnt_zero (v : ℕ → ℤ) (a : ℤ) : cnt 0 v a = 0 := by simp [cnt]

theorem cnt_succ (n : ℕ) (v : ℕ → ℤ) (a : ℤ) :
    cnt (n + 1) v a = cnt n v a + if v n = a then 1 else 0 := by
  unfold cnt
  rw [Finset.range_add_one, Finset.filter_insert]
  split_ifs with h
  · rw [Finset.card_insert_of_notMem (by simp)]
  · rfl

theorem cnt_congr {n : ℕ} {v w : ℕ → ℤ} (h : ∀ k < n, v k = w k) (a : ℤ) : cnt n v a = cnt n w a := by
  unfold cnt; congr 1
  exact Finset.filter_congr fun k hk => by rw [h k (Finset.mem_range.1 hk)]

theorem cnt_mono (v : ℕ → ℤ) (a : ℤ) {p q : ℕ} (h : p ≤ q) : cnt p v a ≤ cnt q v a := by
  induction q with
  | zero => have : p = 0 := by omega
            subst this; exact le_rfl
  | succ q ih =>
    rcases Nat.lt_or_ge p (q + 1) with h' | h'
    · rw [cnt_succ]; have := ih (by omega); omega
    · have : p = q + 1 := by omega
      subst this; exact le_rfl

/-- No `a` in `[p, q)`: the count does not move. -/
theorem cnt_const (v : ℕ → ℤ) (a : ℤ) {p q : ℕ} (hpq : p ≤ q)
    (h : ∀ k, p ≤ k → k < q → v k ≠ a) : cnt q v a = cnt p v a := by
  induction q with
  | zero => have : p = 0 := by omega
            subst this; rfl
  | succ q ih =>
    rcases Nat.lt_or_ge p (q + 1) with h' | h'
    · rw [cnt_succ, if_neg (h q (by omega) (by omega)), ih (by omega) fun k hk1 hk2 => h k hk1 (by omega)]
      rfl
    · have : p = q + 1 := by omega
      subst this; rfl

theorem exists_of_cnt_pos {n : ℕ} {v : ℕ → ℤ} {a : ℤ} (h : 0 < cnt n v a) : ∃ k < n, v k = a := by
  unfold cnt at h
  obtain ⟨k, hk⟩ := Finset.card_pos.1 h
  rw [Finset.mem_filter, Finset.mem_range] at hk
  exact ⟨k, hk.1, hk.2⟩

/-- The last occurrence of `a` before `p`. -/
theorem exists_last {v : ℕ → ℤ} {a : ℤ} : ∀ {p : ℕ}, (∃ i < p, v i = a) →
    ∃ i < p, v i = a ∧ ∀ j, i < j → j < p → v j ≠ a := by
  intro p
  induction p with
  | zero => rintro ⟨i, hi, -⟩; omega
  | succ p ih =>
    intro hex
    by_cases hp : v p = a
    · exact ⟨p, by omega, hp, fun j hj1 hj2 => by omega⟩
    · obtain ⟨i, hi, hvi⟩ := hex
      have hi' : i < p := by
        rcases Nat.lt_or_ge i p with h | h
        · exact h
        · exact absurd (show v p = a by rw [show p = i by omega]; exact hvi) hp
      obtain ⟨k, hk, hvk, hlast⟩ := ih ⟨i, hi', hvi⟩
      exact ⟨k, by omega, hvk, fun j hj1 hj2 => by
        rcases Nat.lt_or_ge j p with h | h
        · exact hlast j hj1 h
        · rw [show j = p by omega]; exact hp⟩

/-- Negating a content vector gives a content vector. -/
theorem IsCont.neg {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) : IsCont n (fun k => -v k) := by
  refine ⟨by simp [hv.1], fun k hk0 hk => ?_, fun i j hij hj hvij => ?_⟩
  · obtain ⟨i, hi, h⟩ := hv.2.1 k hk0 hk
    exact ⟨i, hi, by rcases h with h | h <;> [right; left] <;> simp only [h] <;> ring⟩
  · obtain ⟨⟨a, ha1, ha2, ha3⟩, ⟨b, hb1, hb2, hb3⟩⟩ := hv.2.2 i j hij hj (neg_inj.1 hvij)
    exact ⟨⟨b, hb1, hb2, by simp only [hb3]; ring⟩, ⟨a, ha1, ha2, by simp only [ha3]; ring⟩⟩

theorem cnt_neg (n : ℕ) (v : ℕ → ℤ) (a : ℤ) : cnt n (fun k => -v k) a = cnt n v (-a) := by
  unfold cnt; congr 1
  exact Finset.filter_congr fun k _ => by constructor <;> intro h <;> linarith

/-- A positive entry `b` has a `b − 1` before it. -/
theorem IsCont.pred_before {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) :
    ∀ p < n, 0 < v p → ∃ i < p, v i = v p - 1 := by
  intro p
  induction p using Nat.strong_induction_on with
  | _ p ih =>
  intro hp hpos
  have hp0 : 0 < p := by
    rcases Nat.eq_zero_or_pos p with h | h
    · subst h; rw [hv.1] at hpos; omega
    · exact h
  obtain ⟨i, hi, h⟩ := hv.2.1 p hp0 hp
  rcases h with h | h
  · obtain ⟨i', hi', hvi'⟩ := ih i hi (by omega) (by omega)
    obtain ⟨-, ⟨k, hk1, hk2, hk3⟩⟩ := hv.2.2 i' p (by omega) hp (by rw [hvi', h]; ring)
    exact ⟨k, hk2, by rw [hk3, hvi', h]; ring⟩
  · exact ⟨i, hi, h⟩

/-- **Alternation.** For `a ≥ 0` the entries `a, a + 1` of a content vector alternate, starting
with `a`: before an `a` they are equally often, before an `a + 1` the `a` leads by one. -/
theorem IsCont.alt_up {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) {a : ℤ} (ha : 0 ≤ a) :
    ∀ p < n, (v p = a → cnt p v a = cnt p v (a + 1)) ∧
      (v p = a + 1 → cnt p v a = cnt p v (a + 1) + 1) := by
  intro p
  induction p using Nat.strong_induction_on with
  | _ p ih =>
  intro hp
  constructor
  · intro hvp
    by_cases hex : ∃ i < p, v i = a
    · obtain ⟨p0, hp0, hv0, hl0⟩ := exists_last hex
      obtain ⟨⟨k, hk1, hk2, hk3⟩, -⟩ := hv.2.2 p0 p hp0 hp (by rw [hv0, hvp])
      obtain ⟨p1, hp1, hv1, hl1⟩ := exists_last (v := v) (a := a + 1) ⟨k, hk2, by rw [hk3, hv0]⟩
      have hkp1 : k ≤ p1 := by
        by_contra h; exact hl1 k (by omega) hk2 (by rw [hk3, hv0])
      have h1 := (ih p1 hp1 (by omega)).2 hv1
      have e1 : cnt p v a = cnt p1 v a := cnt_const v a (by omega) fun j hj1 hj2 => by
        rcases Nat.eq_or_lt_of_le hj1 with h | h
        · subst h; rw [hv1]; omega
        · exact hl0 j (by omega) hj2
      have e2 : cnt p v (a + 1) = cnt (p1 + 1) v (a + 1) :=
        cnt_const v (a + 1) (by omega) fun j hj1 hj2 => hl1 j (by omega) hj2
      rw [cnt_succ, if_pos hv1] at e2
      omega
    · push_neg at hex
      have e1 : cnt p v a = 0 := by
        rw [cnt_const v a (Nat.zero_le p) fun j _ hj => hex j hj, cnt_zero]
      have e2 : cnt p v (a + 1) = 0 := by
        by_contra h
        obtain ⟨i, hi, hvi⟩ := exists_of_cnt_pos (Nat.pos_of_ne_zero h)
        have := (ih i hi (by omega)).2 hvi
        obtain ⟨i', hi', hvi'⟩ := exists_of_cnt_pos (show 0 < cnt i v a by omega)
        exact hex i' (by omega) hvi'
      omega
  · intro hvp
    obtain ⟨i, hi, hvi⟩ := hv.pred_before p hp (by omega)
    rw [hvp, add_sub_cancel_right] at hvi
    obtain ⟨p0, hp0, hv0, hl0⟩ := exists_last ⟨i, hi, hvi⟩
    have hno : ∀ k, p0 < k → k < p → v k ≠ a + 1 := by
      intro k hk1 hk2 hvk
      obtain ⟨-, ⟨j, hj1, hj2, hj3⟩⟩ := hv.2.2 k p hk2 hp (hvk.trans hvp.symm)
      exact hl0 j (by omega) hj2 (by rw [hj3, hvk]; ring)
    have h0 := (ih p0 hp0 (by omega)).1 hv0
    have e1 : cnt p v a = cnt (p0 + 1) v a :=
      cnt_const v a (by omega) fun j hj1 hj2 => hl0 j (by omega) hj2
    have e2 : cnt p v (a + 1) = cnt (p0 + 1) v (a + 1) :=
      cnt_const v (a + 1) (by omega) fun j hj1 hj2 => hno j (by omega) hj2
    rw [cnt_succ, if_pos hv0] at e1
    rw [cnt_succ, if_neg (by rw [hv0]; omega)] at e2
    omega

theorem IsCont.alt_dn {n : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) {a : ℤ} (ha : a ≤ 0) :
    ∀ p < n, (v p = a → cnt p v a = cnt p v (a - 1)) ∧
      (v p = a - 1 → cnt p v a = cnt p v (a - 1) + 1) := by
  intro p hp
  have h := hv.neg.alt_up (a := -a) (by omega) p hp
  simp only [cnt_neg, neg_neg, neg_add, neg_inj, ← sub_eq_add_neg] at h
  refine ⟨h.1, fun hvp => h.2 (by rw [hvp]; ring)⟩

/-- **The tail after the last `c` is free of `c + 1`** when `c` is the last entry of a content
vector with the same contents. -/
theorem tail_free_up {m : ℕ} {u w : ℕ → ℤ} (hu : IsCont (m + 1) u) (hw : IsCont (m + 1) w)
    (hc : ∀ a, cnt (m + 1) u a = cnt (m + 1) w a) {i : ℕ}
    (hi : ∀ j, i < j → j ≤ m → u j ≠ w m) {j : ℕ} (hij : i < j) (hj : j ≤ m) :
    u j ≠ w m + 1 := by
  intro huj
  set c := w m with hcdef
  have eu : cnt (m + 1) u c = cnt j u c :=
    cnt_const u c (by omega) fun k hk1 hk2 => hi k (by omega) (by omega)
  have eu1 : cnt (j + 1) u (c + 1) ≤ cnt (m + 1) u (c + 1) := cnt_mono u _ (by omega)
  rw [cnt_succ, if_pos huj] at eu1
  have ew := cnt_succ m w c
  have ew1 := cnt_succ m w (c + 1)
  rw [if_pos hcdef.symm] at ew
  rw [if_neg (by omega)] at ew1
  have h1 := hc c
  have h2 := hc (c + 1)
  rcases le_or_gt 0 c with h0 | h0
  · have au := (hu.alt_up h0 j (by omega)).2 huj
    have aw := (hw.alt_up h0 m (by omega)).1 hcdef.symm
    omega
  · have au := (hu.alt_dn (a := c + 1) (by omega) j (by omega)).1 huj
    have aw := (hw.alt_dn (a := c + 1) (by omega) m (by omega)).2 (by rw [← hcdef]; ring)
    rw [show c + 1 - 1 = c by ring] at au aw
    omega

theorem tail_free_dn {m : ℕ} {u w : ℕ → ℤ} (hu : IsCont (m + 1) u) (hw : IsCont (m + 1) w)
    (hc : ∀ a, cnt (m + 1) u a = cnt (m + 1) w a) {i : ℕ}
    (hi : ∀ j, i < j → j ≤ m → u j ≠ w m) {j : ℕ} (hij : i < j) (hj : j ≤ m) :
    u j ≠ w m - 1 := by
  intro h
  refine tail_free_up hu.neg hw.neg (fun a => by rw [cnt_neg, cnt_neg, hc])
    (i := i) (fun k hk1 hk2 => by simpa using hi k hk1 hk2) hij hj (by simp only [h]; ring)

/-- The transposition of `k, k + 1`. -/
def tau (k l : ℕ) : ℕ := if l = k then k + 1 else if l = k + 1 then k else l

theorem tau_spec (k l : ℕ) :
    (l = k ∧ tau k l = k + 1) ∨ (l = k + 1 ∧ tau k l = k) ∨ (l ≠ k ∧ l ≠ k + 1 ∧ tau k l = l) := by
  unfold tau; split_ifs <;> omega

theorem sw_eq_tau (k : ℕ) (v : ℕ → ℤ) (l : ℕ) : sw k v l = v (tau k l) := by
  unfold sw tau; split_ifs <;> rfl

theorem tau_tau (k l : ℕ) : tau k (tau k l) = l := by
  rcases tau_spec k l with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩ <;>
    rcases tau_spec k (tau k l) with ⟨h4, h5⟩ | ⟨h4, h5⟩ | ⟨h4, h5, h6⟩ <;> omega

/-- **Admissible swaps keep content vectors.** -/
theorem IsCont.sw_adm {n k : ℕ} {v : ℕ → ℤ} (hv : IsCont n v) (hk : k + 1 < n)
    (hadm : 2 ≤ |v k - v (k + 1)|) : IsCont n (sw k v) := by
  rw [le_abs] at hadm
  have hk0 : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h
      obtain ⟨i, hi, h⟩ := hv.2.1 1 (by omega) hk
      have : i = 0 := by omega
      subst this; simp only [zero_add] at *; rw [hv.1] at h hadm; omega
    · exact h
  refine ⟨by rw [sw_apply_of_lt _ hk0, hv.1], fun l hl0 hl => ?_, fun i j hij hj hvij => ?_⟩
  · have ht : 0 < tau k l := by rcases tau_spec k l with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h⟩ <;> omega
    have htn : tau k l < n := by rcases tau_spec k l with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h⟩ <;> omega
    obtain ⟨i0, hi0, h⟩ := hv.2.1 _ ht htn
    refine ⟨tau k i0, ?_, ?_⟩
    · rcases tau_spec k l with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩ <;>
        rcases tau_spec k i0 with ⟨h4, h5⟩ | ⟨h4, h5⟩ | ⟨h4, h5, h6⟩ <;> try omega
      subst h1 h4; rw [h2] at h; omega
    · rw [sw_eq_tau, sw_eq_tau, tau_tau]; exact h
  · rw [sw_eq_tau, sw_eq_tau] at hvij
    have key : ∀ δ : ℤ, (δ = 1 ∨ δ = -1) →
        (∀ i' j', i' < j' → j' < n → v i' = v j' → ∃ k', i' < k' ∧ k' < j' ∧ v k' = v i' + δ) →
        ∃ k', i < k' ∧ k' < j ∧ sw k v k' = sw k v i + δ := by
      intro δ hδ H
      rcases Nat.lt_or_ge (tau k i) (tau k j) with hlt | hge
      · obtain ⟨k', hk1, hk2, hk3⟩ := H _ _ hlt (by
          rcases tau_spec k j with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h⟩ <;> omega) hvij
        refine ⟨tau k k', ?_, ?_, by rw [sw_eq_tau, sw_eq_tau, tau_tau, hk3]⟩ <;>
        · rcases tau_spec k i with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩ <;>
          rcases tau_spec k j with ⟨h4, h5⟩ | ⟨h4, h5⟩ | ⟨h4, h5, h6⟩ <;>
          rcases tau_spec k k' with ⟨h7, h8⟩ | ⟨h7, h8⟩ | ⟨h7, h8, h9⟩ <;> try omega
          all_goals (subst_vars; first
            | (rw [h2] at hk3; omega) | (rw [h5] at hvij; omega))
      · exfalso
        rcases tau_spec k i with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩ <;>
          rcases tau_spec k j with ⟨h4, h5⟩ | ⟨h4, h5⟩ | ⟨h4, h5, h6⟩ <;> try omega
        subst h1 h4; rw [h2, h5] at hvij; omega
    exact ⟨key 1 (Or.inl rfl) fun i' j' h1 h2 h3 => (hv.2.2 i' j' h1 h2 h3).1,
      key (-1) (Or.inr rfl) fun i' j' h1 h2 h3 => by
        obtain ⟨k', a, b, c⟩ := (hv.2.2 i' j' h1 h2 h3).2
        exact ⟨k', a, b, by rw [c]; ring⟩⟩

/-- Admissible swaps do not change the contents. -/
theorem cnt_sw {n k : ℕ} (hk : k + 1 < n) (v : ℕ → ℤ) (a : ℤ) : cnt n (sw k v) a = cnt n v a := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.lt_or_ge (k + 1) n with h | h
    · rw [cnt_succ, cnt_succ, ih h, sw_apply_of_gt v (by omega)]
    · have hn : n = k + 1 := by omega
      subst hn
      rw [cnt_succ, cnt_succ, cnt_succ, cnt_succ, cnt_congr (w := v) (fun l hl => sw_apply_of_lt v hl),
        sw_apply_left, sw_apply_right]
      split_ifs <;> omega

theorem IsCont.congr {m : ℕ} (hm : 0 < m) {u w : ℕ → ℤ} (hu : IsCont m u)
    (h : ∀ l < m, w l = u l) : IsCont m w := by
  refine ⟨by rw [h 0 hm, hu.1], fun k hk0 hk => ?_, fun i j hij hj hv => ?_⟩
  · obtain ⟨i, hi, hh⟩ := hu.2.1 k hk0 hk
    exact ⟨i, hi, by rw [h i (by omega), h k hk]; exact hh⟩
  · rw [h i (by omega), h j hj] at hv
    obtain ⟨⟨a, a1, a2, a3⟩, ⟨b, b1, b2, b3⟩⟩ := hu.2.2 i j hij hj hv
    exact ⟨⟨a, a1, a2, by rw [h a (by omega), h i (by omega), a3]⟩,
      ⟨b, b1, b2, by rw [h b (by omega), h i (by omega), b3]⟩⟩

/-- **Reachability by admissible swaps** (on the first `m` entries). -/
inductive Reach (m : ℕ) (u : ℕ → ℤ) : (ℕ → ℤ) → Prop
  | refl {w : ℕ → ℤ} : (∀ l < m, w l = u l) → Reach m u w
  | step {w x : ℕ → ℤ} (k : ℕ) (hk : k + 1 < m) (hadm : 2 ≤ |w k - w (k + 1)|)
      (hx : ∀ l < m, x l = sw k w l) : Reach m u w → Reach m u x

namespace Reach
variable {m : ℕ} {u w x : ℕ → ℤ}

theorem isCont (hm : 0 < m) (hu : IsCont m u) (h : Reach m u w) : IsCont m w := by
  induction h with
  | refl h => exact hu.congr hm h
  | step k hk hadm hx _ ih => exact (ih.sw_adm hk hadm).congr hm hx

theorem cnt_eq (h : Reach m u w) (a : ℤ) : cnt m w a = cnt m u a := by
  induction h with
  | refl h => exact cnt_congr h a
  | step k hk _ hx _ ih => rw [cnt_congr hx, cnt_sw hk, ih]

theorem congr_right (h : Reach m u w) (hx : ∀ l < m, x l = w l) : Reach m u x := by
  induction h generalizing x with
  | refl h => exact .refl fun l hl => (hx l hl).trans (h l hl)
  | step k hk hadm hx' hr _ => exact .step k hk hadm (fun l hl => (hx l hl).trans (hx' l hl)) hr

theorem trans (h1 : Reach m u w) (h2 : Reach m w x) : Reach m u x := by
  induction h2 with
  | refl h => exact h1.congr_right h
  | step k hk hadm hx _ ih => exact .step k hk hadm hx ih

/-- Lift a reach on `m` entries to `m + 1`, keeping the last entry. -/
theorem lift {a b : ℕ → ℤ} (h : Reach m a b) :
    ∀ b' : ℕ → ℤ, (∀ l < m, b' l = b l) → b' m = a m → Reach (m + 1) a b' := by
  induction h with
  | refl h =>
    intro b' hb hm
    exact .refl fun l hl => by
      rcases Nat.lt_or_ge l m with h' | h'
      · rw [hb l h', h l h']
      · rw [show l = m by omega, hm]
  | @step w x k hk hadm hx _ ih =>
    intro b' hb hm
    have hw := ih (fun l => if l < m then w l else a m) (fun l hl => by simp [hl]) (by simp)
    refine .step k (by omega) (by simp only [show k < m by omega, hk, if_true]; exact hadm)
      (fun l hl => ?_) hw
    rcases Nat.lt_or_ge l m with h' | h'
    · rw [hb l h', hx l h']; unfold sw; split_ifs <;> simp_all
    · have : l = m := by omega
      subst this
      rw [hm, sw_apply_of_gt _ hk]; simp

end Reach

/-- **Bubbling** an entry `c` to the end past entries at distance `≥ 2` from it. -/
theorem reach_bubble {m : ℕ} {c : ℤ} : ∀ d i (v : ℕ → ℤ), i + d = m → v i = c →
    (∀ j, i < j → j ≤ m → 2 ≤ |v j - c|) →
    ∀ t : ℕ → ℤ, (∀ l < i, t l = v l) → (∀ l, i ≤ l → l < m → t l = v (l + 1)) → t m = c →
      Reach (m + 1) v t := by
  intro d
  induction d with
  | zero =>
    intro i v hi hv _ t h1 _ h3
    exact .refl fun l hl => by
      rcases Nat.lt_or_ge l i with h | h
      · exact h1 l h
      · rw [show l = m by omega, h3, ← hv, show i = m by omega]
  | succ d ih =>
    intro i v hi hv hfar t h1 h2 h3
    have hadm : 2 ≤ |v i - v (i + 1)| := by
      rw [abs_sub_comm, hv]; exact hfar (i + 1) (by omega) (by omega)
    have hstep : Reach (m + 1) v (sw i v) := .step i (by omega) hadm (fun _ _ => rfl) (.refl fun _ _ => rfl)
    refine hstep.trans (ih (i + 1) (sw i v) (by omega) (by rw [sw_apply_right, hv])
      (fun j hj1 hj2 => by rw [sw_apply_of_gt _ (by omega)]; exact hfar j (by omega) hj2) t
      (fun l hl => ?_) (fun l hl1 hl2 => by rw [h2 l (by omega) hl2, sw_apply_of_gt _ (by omega)]) h3)
    rcases Nat.lt_or_ge l i with h | h
    · rw [h1 l h, sw_apply_of_lt _ h]
    · rw [show l = i by omega, h2 i le_rfl (by omega), sw_apply_left]

/-- **Okounkov–Vershik connectivity.** Two content vectors with the same contents are joined by
admissible swaps. -/
theorem reach_of_cnt : ∀ m (u w : ℕ → ℤ), IsCont (m + 1) u → IsCont (m + 1) w →
    (∀ a, cnt (m + 1) u a = cnt (m + 1) w a) → Reach (m + 1) u w := by
  intro m
  induction m with
  | zero =>
    intro u w hu hw _
    exact .refl fun l hl => by rw [show l = 0 by omega, hu.1, hw.1]
  | succ m ih =>
    intro u w hu hw hc
    set c := w (m + 1) with hcdef
    have hpos : 0 < cnt (m + 2) u c := by
      rw [hc, cnt_succ, if_pos hcdef.symm]; omega
    obtain ⟨i, hi, hui, hlast⟩ := exists_last (exists_of_cnt_pos hpos)
    have hfar : ∀ j, i < j → j ≤ m + 1 → 2 ≤ |u j - c| := by
      intro j hj1 hj2
      have h1 := hlast j hj1 (by omega)
      have h2 := tail_free_up hu hw hc (i := i) (fun j' a b => hlast j' a (by omega)) hj1 hj2
      have h3 := tail_free_dn hu hw hc (i := i) (fun j' a b => hlast j' a (by omega)) hj1 hj2
      rw [abs_sub_comm]; exact two_le_abs h1 h2 h3
    let t : ℕ → ℤ := fun l => if l < i then u l else if l < m + 1 then u (l + 1) else c
    have hR : Reach (m + 2) u t := reach_bubble (m := m + 1) (m + 1 - i) i u (by omega) hui hfar t
      (fun l hl => by simp [t, hl]) (fun l hl1 hl2 => by simp [t, show ¬ l < i by omega, hl2]; try (intro h; exfalso; omega))
      (by simp [t]; omega)
    have ht : IsCont (m + 2) t := hR.isCont (by omega) hu
    have htm : t (m + 1) = c := by simp [t]; omega
    have hct : ∀ a, cnt (m + 1) t a = cnt (m + 1) w a := by
      intro a
      have e1 := hR.cnt_eq a
      have e2 := hc a
      rw [cnt_succ (m + 1) t, htm, cnt_succ (m + 1) u] at e1
      rw [cnt_succ (m + 1) u, cnt_succ (m + 1) w, ← hcdef] at e2
      omega
    exact hR.trans ((ih t w (ht.mono (by omega)) (hw.mono (by omega)) hct).lift w (fun _ _ => rfl)
      (by rw [htm]))

end QOU.MassTheory.MTower.CableContentVectors
