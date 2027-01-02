/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.PolarPlacementNeedsBound

/-!
# No distance bound of the polar placement is singled out

`PolarPlacementNeedsBound` shows that the polar rule needs a distance bound. Here the bound is a
variable. For every bound `D` there is a larger bound `D'` for which the rule also works and gives
another placement: after finitely many steps it takes a site outside the ball of `D`. So the rule
and the core do not fix the bound.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PolarBoundFree

open QOU.Nuclear.PolarPlacementNeedsBound

/-- The polar rule with distance bound `D`, carried out for `N` steps from the core `C`. -/
structure IsPolarWithin (D : ℤ) (C : Finset Site) (s : ℕ → Site) (N : ℕ) : Prop where
  fcc : ∀ n < N, IsFcc (s n)
  free : ∀ n < N, s n ∉ occupied C s n
  touch : ∀ n < N, ∃ p ∈ occupied C s n, Bonded p (s n)
  within : ∀ n < N, dist4 (s n) ≤ D
  least : ∀ n < N, ∀ q, IsFcc q → q ∉ occupied C s n → (∃ p ∈ occupied C s n, Bonded p q) →
    dist4 q ≤ D → key (s n) ≤ key q

/-- A bonded site is at most this much further out. -/
theorem dist4_le_of_bonded {p q : Site} (h : Bonded p q) : dist4 q ≤ 2 * dist4 p + 16 := by
  unfold Bonded at h
  simp only [dist4]
  nlinarith [sq_nonneg (2 * p.1 - 1 + 2 * (p.1 - q.1)), sq_nonneg (2 * p.2.1 - 1 + 2 * (p.2.1 - q.2.1)),
    sq_nonneg (2 * p.2.2 - 1 + 2 * (p.2.2 - q.2.2))]

/-- A radius that holds everything the rule can reach in `n` steps from a core of radius `B`. -/
def reach (B : ℤ) : ℕ → ℤ
  | 0 => B
  | n + 1 => 2 * reach B n + 16

theorem reach_mono {B : ℤ} (hB : 0 ≤ B) : Monotone (reach B) := by
  have h0 : ∀ n, 0 ≤ reach B n := fun n => by
    induction n with
    | zero => exact hB
    | succ n ih => simp only [reach]; linarith
  exact monotone_nat_of_le_succ fun n => by simp only [reach]; linarith [h0 n]

theorem dist4_le_reach {B : ℤ} (hB : 0 ≤ B) {C : Finset Site} {s : ℕ → Site} {N : ℕ}
    (hC : ∀ p ∈ C, dist4 p ≤ B) (ht : ∀ n < N, ∃ p ∈ occupied C s n, Bonded p (s n)) :
    ∀ n ≤ N, ∀ p ∈ occupied C s n, dist4 p ≤ reach B n := by
  intro n
  induction n with
  | zero => intro _ p hp; exact hC p (by simpa [occupied] using hp)
  | succ n ih =>
    intro hn p hp
    have hle := reach_mono hB (Nat.le_succ n)
    rcases Finset.mem_union.mp hp with h | h
    · exact (ih (by omega) p (Finset.mem_union_left _ h)).trans hle
    · obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp h
      rcases Nat.lt_succ_iff_lt_or_eq.mp (Finset.mem_range.mp hk) with hk | rfl
      · exact (ih (by omega) (s k) (Finset.mem_union_right _
          (Finset.mem_image_of_mem s (Finset.mem_range.mpr hk)))).trans hle
      · obtain ⟨p, hp, hb⟩ := ht k (by omega)
        have h1 := dist4_le_of_bonded hb
        have h2 := ih (by omega) p hp
        simp only [reach]; linarith

/-- As long as the bound is not felt, each new site has a smaller key than every occupied one. -/
theorem key_lt_of_reach_le {B D : ℤ} (hB : 0 ≤ B) {C : Finset Site} {s : ℕ → Site} {N : ℕ}
    (hC : ∀ p ∈ C, dist4 p ≤ B) (hCf : ∀ p ∈ C, IsFcc p) (h : IsPolarWithin D C s N)
    (hD : reach B N ≤ D) {n : ℕ} (hn : n < N) {p : Site} (hp : p ∈ occupied C s n) :
    key (s n) < key p := by
  obtain ⟨m, hm, hmin⟩ := (occupied C s n).exists_min_image key ⟨p, hp⟩
  have hmf : IsFcc m := by
    rcases Finset.mem_union.mp hm with h1 | h1
    · exact hCf m h1
    · obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp h1
      exact h.fcc k ((Finset.mem_range.mp hk).trans hn)
  obtain ⟨q, hqf, hmq, hlt⟩ := exists_lower m hmf
  have hq : q ∉ occupied C s n := fun hq => absurd (hmin q hq) (not_le.mpr hlt)
  have hqD : dist4 q ≤ D := by
    have h1 := dist4_le_of_bonded hmq
    have h2 := dist4_le_reach hB hC h.touch n hn.le m hm
    have h3 := reach_mono hB (Nat.succ_le_of_lt hn)
    simp only [reach] at h3
    linarith
  exact ((h.least n hn q hqf hq ⟨m, hm, hmq⟩ hqD).trans_lt hlt).trans_le (hmin p hp)

/-- **No bound is singled out.** For every bound `D` there are a larger bound `D'` and a step `N`
such that the rule with bound `D'` can be carried out through step `N`, and however that is done
its site `N` lies outside the ball of `D`, where the rule with bound `D` never goes. -/
theorem exists_bound_with_other_placement (C : Finset Site) (hC : C.Nonempty)
    (hCf : ∀ p ∈ C, IsFcc p) (D : ℤ) :
    ∃ D' : ℤ, ∃ N : ℕ, D < D' ∧ (∃ s, IsPolarWithin D' C s (N + 1)) ∧
      (∀ s, IsPolarWithin D' C s (N + 1) → D < dist4 (s N)) ∧
      ∀ s, IsPolarWithin D C s (N + 1) → dist4 (s N) ≤ D := by
  obtain ⟨c, hc⟩ := hC
  obtain ⟨b, hb, hbmax⟩ := C.exists_max_image dist4 ⟨c, hc⟩
  have hB : 0 ≤ dist4 b := by simp only [dist4]; positivity
  let N : ℕ := (key c + 2 * |D| + 1).toNat
  let D' : ℤ := reach (dist4 b) (N + 1)
  have far : ∀ s, IsPolarWithin D' C s (N + 1) → D < dist4 (s N) := by
    intro s h
    have hk : ∀ n < N + 1, key (s n) ≤ key c - n - 1 := by
      intro n
      induction n with
      | zero =>
        intro h0
        have := key_lt_of_reach_le hB hbmax hCf h le_rfl h0 (Finset.mem_union_left _ hc)
        push_cast; linarith
      | succ n ih =>
        intro h1
        have h2 := key_lt_of_reach_le hB hbmax hCf h le_rfl h1
          (Finset.mem_union_right _ (Finset.mem_image_of_mem s (Finset.self_mem_range_succ n)))
        have h3 := ih (by omega)
        push_cast; linarith
    have h1 := hk N (Nat.lt_succ_self N)
    have h2 : key c + 2 * |D| + 1 ≤ N := Int.toNat_le.mp le_rfl
    have h3 : -2 * dist4 (s N) ≤ key (s N) := by
      simp only [dist4, key]
      nlinarith [sq_nonneg (2 * (s N).1 - 1), sq_nonneg (2 * (s N).2.1 - 1)]
    linarith [le_abs_self D]
  obtain ⟨s, hs⟩ := exists_isPolarPlacement C ⟨c, hc⟩ hCf
  have hs' : IsPolarWithin D' C s (N + 1) :=
    { fcc := fun n _ => hs.fcc n
      free := fun n _ => hs.free n
      touch := fun n _ => hs.touch n
      within := fun n hn => (dist4_le_reach hB hbmax (fun k _ => hs.touch k) (n + 1) hn (s n)
        (Finset.mem_union_right _ (Finset.mem_image_of_mem s (Finset.self_mem_range_succ n)))).trans
        (reach_mono hB hn)
      least := fun n _ q h1 h2 h3 _ => hs.least n q h1 h2 h3 }
  exact ⟨D', N, (far s hs').trans_le (hs'.within N (Nat.lt_succ_self N)), ⟨s, hs'⟩, far,
    fun s h => h.within N (Nat.lt_succ_self N)⟩

end QOU.Nuclear.PolarBoundFree
