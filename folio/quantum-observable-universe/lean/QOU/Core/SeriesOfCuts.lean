import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic
import QOU.Core.LawvereCut

/-!
# QOU.Core.SeriesOfCuts — a series whose terms are cuts is a located cut

Shared interface of the level-cut family (Clausen at a rational angle `rπ` has the terms
`sin((k+1) rπ)/(k+1)²`, each a cut, not a rational).  Statement: terms are located cuts `c k`
bounded by rationals `b k`, with a rational majorant `T` that dominates the steps
(`b n ≤ T n − T (n+1)`) and tends to `0`.  Then the lower probe `Σ_{k<n} l k − T n` and the upper
probe `Σ_{k<n} u k + T n` define a located cut.

Pure ordered-field algebra over `ℚ`: no limit, no analysis, no transcendental, no empirical input.
-/

set_option autoImplicit false

namespace QOU.Core.SeriesOfCuts

open QOU.Core.LawvereCut Finset

/-- Hypotheses of the series of cuts. -/
structure Data where
  c : ℕ → Cut ℚ
  b : ℕ → ℚ
  T : ℕ → ℚ
  located : ∀ k, (c k).Located
  hlow : ∀ k q, (c k).lower q → q ≤ b k
  hup : ∀ k r, (c k).upper r → -b k ≤ r
  hT : ∀ n, 0 ≤ T n
  hstep : ∀ n, b n ≤ T n - T (n + 1)
  hTlim : ∀ ε : ℚ, 0 < ε → ∃ n, T n ≤ ε

namespace Data

variable (D : Data)

theorem sum_b_le (n m : ℕ) (h : n ≤ m) : ∑ k ∈ Ico n m, D.b k ≤ D.T n - D.T m := by
  induction m, h using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    rw [Finset.sum_Ico_succ_top hm]
    linarith [D.hstep m]

/-- The sum cut. -/
def cut : Cut ℚ where
  lower a := ∃ (n : ℕ) (l : ℕ → ℚ), (∀ k < n, (D.c k).lower (l k)) ∧
    a ≤ ∑ k ∈ range n, l k - D.T n
  upper a := ∃ (n : ℕ) (u : ℕ → ℚ), (∀ k < n, (D.c k).upper (u k)) ∧
    ∑ k ∈ range n, u k + D.T n ≤ a
  lower_down _ _ h := fun ⟨n, l, hl, ha⟩ => ⟨n, l, hl, h.trans ha⟩
  upper_up _ _ h := fun ⟨n, u, hu, ha⟩ => ⟨n, u, hu, ha.trans h⟩
  ev a a' := by
    rintro ⟨n, l, hl, ha⟩ ⟨m, u, hu, hb⟩
    have key : ∀ n m (l u : ℕ → ℚ), n ≤ m → (∀ k < n, (D.c k).lower (l k)) →
        (∀ k < m, (D.c k).upper (u k)) →
        ∑ k ∈ range n, l k - D.T n ≤ ∑ k ∈ range m, u k + D.T m := by
      intro n m l u hnm hl hu
      have h1 : ∑ k ∈ range n, l k ≤ ∑ k ∈ range n, u k :=
        Finset.sum_le_sum fun k hk =>
          (D.c k).ev _ _ (hl k (Finset.mem_range.mp hk)) (hu k (lt_of_lt_of_le (Finset.mem_range.mp hk) hnm))
      have h2 : -(∑ k ∈ Ico n m, D.b k) ≤ ∑ k ∈ Ico n m, u k := by
        rw [← Finset.sum_neg_distrib]
        exact Finset.sum_le_sum fun k hk =>
          D.hup k _ (hu k (Finset.mem_Ico.mp hk).2)
      have h3 := D.sum_b_le n m hnm
      rw [← Finset.sum_range_add_sum_Ico _ hnm]
      linarith [D.hT m]
    have key' : ∀ n m (l u : ℕ → ℚ), m ≤ n → (∀ k < n, (D.c k).lower (l k)) →
        (∀ k < m, (D.c k).upper (u k)) →
        ∑ k ∈ range n, l k - D.T n ≤ ∑ k ∈ range m, u k + D.T m := by
      intro n m l u hmn hl hu
      have h1 : ∑ k ∈ range m, l k ≤ ∑ k ∈ range m, u k :=
        Finset.sum_le_sum fun k hk =>
          (D.c k).ev _ _ (hl k (lt_of_lt_of_le (Finset.mem_range.mp hk) hmn)) (hu k (Finset.mem_range.mp hk))
      have h2 : ∑ k ∈ Ico m n, l k ≤ ∑ k ∈ Ico m n, D.b k :=
        Finset.sum_le_sum fun k hk => D.hlow k _ (hl k (Finset.mem_Ico.mp hk).2)
      have h3 := D.sum_b_le m n hmn
      rw [← Finset.sum_range_add_sum_Ico _ hmn]
      linarith [D.hT n]
    have := (le_total n m).elim (fun h => key n m l u h hl hu) (fun h => key' n m l u h hl hu)
    linarith

/-- Finite sums of located cuts have probes of small total width. -/
theorem finite_probes (n : ℕ) : ∀ ε : ℚ, 0 < ε → ∃ l u : ℕ → ℚ,
    (∀ k < n, (D.c k).lower (l k)) ∧ (∀ k < n, (D.c k).upper (u k)) ∧
    ∑ k ∈ range n, (u k - l k) ≤ ε := by
  induction n with
  | zero => intro ε hε; exact ⟨fun _ => 0, fun _ => 0, by simp, by simp, by simp; exact hε.le⟩
  | succ n ih =>
    intro ε hε
    obtain ⟨l, u, hl, hu, hs⟩ := ih (ε / 2) (half_pos hε)
    obtain ⟨a, b, ha, hb, hab⟩ := D.located n (ε / 2) (half_pos hε)
    refine ⟨fun k => if k < n then l k else a, fun k => if k < n then u k else b, ?_, ?_, ?_⟩
    · intro k hk
      by_cases h : k < n
      · simpa [h] using hl k h
      · have : k = n := by omega
        subst this; simpa using ha
    · intro k hk
      by_cases h : k < n
      · simpa [h] using hu k h
      · have : k = n := by omega
        subst this; simpa using hb
    · rw [Finset.sum_range_succ]
      have : ∑ k ∈ range n, ((if k < n then u k else b) - (if k < n then l k else a))
          = ∑ k ∈ range n, (u k - l k) :=
        Finset.sum_congr rfl fun k hk => by simp [Finset.mem_range.mp hk]
      rw [this]; simp; rw [Finset.sum_sub_distrib] at hs; linarith

theorem cut_located : D.cut.Located := by
  intro ε hε
  obtain ⟨n, hn⟩ := D.hTlim (ε / 4) (by positivity)
  obtain ⟨l, u, hl, hu, hs⟩ := D.finite_probes n (ε / 2) (half_pos hε)
  refine ⟨∑ k ∈ range n, l k - D.T n, ∑ k ∈ range n, u k + D.T n,
    ⟨n, l, hl, le_rfl⟩, ⟨n, u, hu, le_rfl⟩, ?_⟩
  rw [Finset.sum_sub_distrib] at hs
  linarith [D.hT n]

end Data

end QOU.Core.SeriesOfCuts
