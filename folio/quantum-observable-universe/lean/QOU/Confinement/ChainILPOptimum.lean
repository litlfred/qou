/-
  The optimum of the reading-3 chain ILP, for any number of particles.

  A chain state on `N` particles is a list of window exponents `ks`
  (length `N`) and a list of bond exponents `ms` (length `N - 1`), with cost
  `2 · Σ k + 4 · Σ m`.  Every state of the ILP has `k ∈ {3, 6}` and
  `m ∈ {1, 2, 3}`, so `k ≥ 3` and `m ≥ 1`.

  1. *Floor.*  Every such state costs at least `6N + 4(N - 1)`
     (`floor_le_cost`), with equality exactly at the all-minimal state
     `k ≡ 3`, `m ≡ 1` (`cost_eq_floor_iff`).  So whenever the all-minimal state
     is feasible, the ILP optimum is `10N - 4` and it is the unique optimum
     (`isLeast_of_minimal_feasible`).  One feasibility test replaces the whole
     search.
  2. *Adjacent-pair rule.*  If a bond word has a `2` in every adjacent pair
     (`ChainLocalDP.bondPair`) and every bond is at least `1`, then
     `Σ m ≥ L + ⌊L/2⌋` for its length `L` (`length_add_half_le_sum`).  The
     alternating word `1,2,1,2,…` attains it (`alt_isChain`, `alt_sum`).  So
     under the three-particle rule the optimum is
     `6N + 4((N - 1) + ⌊(N - 1)/2⌋)` (`isLeast_of_bondPair_rule`).
  3. *Instances.*  At `N = 3`, under the three-particle rule, this gives `30`
     (`optimum_three_of_rule`).  At `N = 4` the all-minimal state
     `(3,3,3,3; 1,1,1)` is feasible at `q₀`, which gives `36`
     (`optimum_four_of_minimal_feasible`).  The feasibility facts are computed
     data (exact Laurent-polynomial characters, thread "Prove the bond rule for
     any number of particles") and appear here only as hypotheses.

  4. *One level up.*  With `k ∈ {3, 6}`, a state that is not all-minimal costs at
     least the floor plus `4` (`floor_add_four_le_cost`).  So if the all-minimal
     state is infeasible and some state of cost floor `+ 4` (all `k = 3`, one
     `m = 2`) is feasible, the optimum is `10N` (`isLeast_of_next_level`).  At
     `N = 5` and `N = 6` the computed feasible sets at `q₀` have this shape,
     giving `50` and `60` (`optimum_five_of_next_level`,
     `optimum_six_of_next_level`; computed facts as hypotheses).

  General mathematics only: no measured number enters any statement.

  Ref: [leitner2026] thread "Prove the bond rule for any number of particles";
  builds on `QOU.Confinement.ChainLocalDP`.
-/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Order.Bounds.Basic
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Ring.List
import QOU.Confinement.ChainLocalDP

namespace QOU.Confinement.ChainILPOptimum

open QOU.Confinement.ChainLocalDP

/-- Cost of a chain state: `2 · Σ k + 4 · Σ m`. -/
def cost (ks ms : List ℕ) : ℕ := 2 * ks.sum + 4 * ms.sum

/-- A list whose entries are all at least `b` sums to at least `b · length`. -/
theorem mul_length_le_sum (b : ℕ) :
    ∀ l : List ℕ, (∀ x ∈ l, b ≤ x) → b * l.length ≤ l.sum
  | [], _ => by simp
  | a :: l, h => by
      have ha := h a List.mem_cons_self
      have hl := mul_length_le_sum b l (fun x hx => h x (List.mem_cons_of_mem a hx))
      simp only [List.length_cons, List.sum_cons, Nat.mul_succ]
      omega

/-- If every entry is at least `b` and the sum is exactly `b · length`, every
entry equals `b`. -/
theorem eq_of_sum_eq (b : ℕ) :
    ∀ l : List ℕ, (∀ x ∈ l, b ≤ x) → l.sum = b * l.length → ∀ x ∈ l, x = b
  | [], _, _ => by simp
  | a :: l, h, hs => by
      have ha := h a List.mem_cons_self
      have hlb := mul_length_le_sum b l (fun x hx => h x (List.mem_cons_of_mem a hx))
      simp only [List.length_cons, List.sum_cons, Nat.mul_succ] at hs
      have hal : a = b := by omega
      have hl : l.sum = b * l.length := by omega
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hal
      · exact eq_of_sum_eq b l (fun y hy => h y (List.mem_cons_of_mem a hy)) hl x hx

/-- **Floor.**  A state with every `k ≥ 3` and every `m ≥ 1` costs at least
`6 · |ks| + 4 · |ms|`. -/
theorem floor_le_cost (ks ms : List ℕ) (hk : ∀ k ∈ ks, 3 ≤ k) (hm : ∀ m ∈ ms, 1 ≤ m) :
    6 * ks.length + 4 * ms.length ≤ cost ks ms := by
  have h1 := mul_length_le_sum 3 ks hk
  have h2 := mul_length_le_sum 1 ms hm
  unfold cost
  omega

/-- The floor is attained exactly at the all-minimal state. -/
theorem cost_eq_floor_iff (ks ms : List ℕ) (hk : ∀ k ∈ ks, 3 ≤ k) (hm : ∀ m ∈ ms, 1 ≤ m) :
    cost ks ms = 6 * ks.length + 4 * ms.length ↔ (∀ k ∈ ks, k = 3) ∧ (∀ m ∈ ms, m = 1) := by
  have h1 := mul_length_le_sum 3 ks hk
  have h2 := mul_length_le_sum 1 ms hm
  constructor
  · intro h
    unfold cost at h
    exact ⟨eq_of_sum_eq 3 ks hk (by omega), eq_of_sum_eq 1 ms hm (by omega)⟩
  · rintro ⟨hk3, hm1⟩
    rw [List.eq_replicate_iff.mpr ⟨rfl, hk3⟩, List.eq_replicate_iff.mpr ⟨rfl, hm1⟩]
    simp [cost, List.sum_replicate]
    omega

/-- The set of costs of feasible states on `N` particles. -/
def feasibleCosts (Feas : List ℕ → List ℕ → Prop) (N : ℕ) : Set ℕ :=
  {c | ∃ ks ms, ks.length = N ∧ ms.length = N - 1 ∧ Feas ks ms ∧ c = cost ks ms}

/-- **The optimum when the all-minimal state is feasible.**  If every feasible
state has `k ≥ 3` and `m ≥ 1`, and `(3,…,3; 1,…,1)` is feasible, the ILP optimum
on `N` particles is `6N + 4(N - 1)`. -/
theorem isLeast_of_minimal_feasible (Feas : List ℕ → List ℕ → Prop) (N : ℕ)
    (hrange : ∀ ks ms, Feas ks ms → (∀ k ∈ ks, 3 ≤ k) ∧ (∀ m ∈ ms, 1 ≤ m))
    (hmin : Feas (List.replicate N 3) (List.replicate (N - 1) 1)) :
    IsLeast (feasibleCosts Feas N) (6 * N + 4 * (N - 1)) := by
  refine ⟨⟨_, _, List.length_replicate, List.length_replicate, hmin, ?_⟩, ?_⟩
  · simp [cost, List.sum_replicate]; omega
  · rintro c ⟨ks, ms, hks, hms, hF, rfl⟩
    obtain ⟨hk, hm⟩ := hrange ks ms hF
    simpa [hks, hms] using floor_le_cost ks ms hk hm

/-- The all-minimal state is the only optimum when it is feasible. -/
theorem minimal_unique_optimum (Feas : List ℕ → List ℕ → Prop) (N : ℕ)
    (hrange : ∀ ks ms, Feas ks ms → (∀ k ∈ ks, 3 ≤ k) ∧ (∀ m ∈ ms, 1 ≤ m))
    (ks ms : List ℕ) (hks : ks.length = N) (hms : ms.length = N - 1) (hF : Feas ks ms)
    (hc : cost ks ms = 6 * N + 4 * (N - 1)) :
    ks = List.replicate N 3 ∧ ms = List.replicate (N - 1) 1 := by
  obtain ⟨hk, hm⟩ := hrange ks ms hF
  obtain ⟨hk3, hm1⟩ := (cost_eq_floor_iff ks ms hk hm).mp (by rw [hks, hms]; exact hc)
  exact ⟨List.eq_replicate_iff.mpr ⟨hks, hk3⟩, List.eq_replicate_iff.mpr ⟨hms, hm1⟩⟩

section AdjacentPairRule

/-- **Bond floor under the adjacent-pair rule.**  A bond word with a `2` in every
adjacent pair and every bond at least `1` has `Σ m ≥ L + ⌊L/2⌋`. -/
theorem length_add_half_le_sum :
    ∀ l : List ℕ, List.IsChain bondPair l → (∀ m ∈ l, 1 ≤ m) →
      l.length + l.length / 2 ≤ l.sum
  | [], _, _ => by simp
  | [a], _, h => by simpa using h a (by simp)
  | a :: b :: t, hc, h => by
      rw [List.isChain_cons_cons] at hc
      obtain ⟨hab, hbt⟩ := hc
      have ha := h a (by simp)
      have hb := h b (by simp)
      have ih1 := length_add_half_le_sum (b :: t) hbt
        (fun m hm => h m (List.mem_cons_of_mem a hm))
      have ht : List.IsChain bondPair t := hbt.tail
      have ih2 := length_add_half_le_sum t ht
        (fun m hm => h m (List.mem_cons_of_mem a (List.mem_cons_of_mem b hm)))
      simp only [List.length_cons, List.sum_cons] at ih1 ⊢
      unfold bondPair at hab
      rcases hab with rfl | rfl <;> omega

/-- The alternating bond word `1, 2, 1, 2, …` of length `L`. -/
def alt : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | L + 2 => 1 :: 2 :: alt L

theorem alt_length : ∀ L, (alt L).length = L
  | 0 => rfl
  | 1 => rfl
  | L + 2 => by simp [alt, alt_length L]

theorem alt_sum : ∀ L, (alt L).sum = L + L / 2
  | 0 => rfl
  | 1 => rfl
  | L + 2 => by simp only [alt, List.sum_cons, alt_sum L]; omega

theorem alt_mem : ∀ L, ∀ m ∈ alt L, m = 1 ∨ m = 2
  | 0 => by simp [alt]
  | 1 => by simp [alt]
  | L + 2 => by
      intro m hm
      simp only [alt, List.mem_cons] at hm
      rcases hm with rfl | rfl | hm
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact alt_mem L m hm

theorem alt_isChain : ∀ L, List.IsChain bondPair (alt L)
  | 0 => by simp [alt]
  | 1 => by simp [alt]
  | 2 => by simp [alt, bondPair]
  | 3 => by simp [alt, List.isChain_cons_cons, bondPair]
  | L + 4 => by
      have ih := alt_isChain (L + 2)
      show List.IsChain bondPair (1 :: 2 :: alt (L + 2))
      rw [List.isChain_cons_cons, List.isChain_cons']
      refine ⟨Or.inr rfl, ?_, ih⟩
      intro y hy
      left; rfl

/-- **The optimum under the adjacent-pair rule.**  If feasibility is exactly
`k ∈ {3,6}`, `m ∈ {1,2,3}` and a `2` in every adjacent bond pair, the ILP optimum
on `N` particles is `6N + 4((N - 1) + ⌊(N - 1)/2⌋)`. -/
theorem isLeast_of_bondPair_rule (Feas : List ℕ → List ℕ → Prop) (N : ℕ)
    (hrule : ∀ ks ms, Feas ks ms ↔
      (∀ k ∈ ks, k = 3 ∨ k = 6) ∧ (∀ m ∈ ms, 1 ≤ m ∧ m ≤ 3) ∧ List.IsChain bondPair ms) :
    IsLeast (feasibleCosts Feas N) (6 * N + 4 * ((N - 1) + (N - 1) / 2)) := by
  refine ⟨⟨List.replicate N 3, alt (N - 1), List.length_replicate, alt_length _, ?_, ?_⟩, ?_⟩
  · refine (hrule _ _).mpr ⟨?_, ?_, alt_isChain _⟩
    · intro k hk; exact Or.inl (List.eq_of_mem_replicate hk)
    · intro m hm; rcases alt_mem _ m hm with rfl | rfl <;> omega
  · simp [cost, List.sum_replicate, alt_sum]; omega
  · rintro c ⟨ks, ms, hks, hms, hF, rfl⟩
    obtain ⟨hk, hm, hc⟩ := (hrule ks ms).mp hF
    have h1 := mul_length_le_sum 3 ks (fun k h => by rcases hk k h with rfl | rfl <;> omega)
    have h2 := length_add_half_le_sum ms hc (fun m h => (hm m h).1)
    unfold cost
    rw [hks] at h1
    rw [hms] at h2
    omega

end AdjacentPairRule

section Instances

/-- **Three particles.**  Under the three-particle bond rule (a computed fact,
taken here as the hypothesis `hrule`), the optimum is `30`. -/
theorem optimum_three_of_rule (Feas : List ℕ → List ℕ → Prop)
    (hrule : ∀ ks ms, Feas ks ms ↔
      (∀ k ∈ ks, k = 3 ∨ k = 6) ∧ (∀ m ∈ ms, 1 ≤ m ∧ m ≤ 3) ∧ List.IsChain bondPair ms) :
    IsLeast (feasibleCosts Feas 3) 30 :=
  isLeast_of_bondPair_rule Feas 3 hrule

/-- **Four particles.**  If every feasible state has `k ≥ 3`, `m ≥ 1` and the
all-minimal state `(3,3,3,3; 1,1,1)` is feasible (a computed fact at `q₀`, taken
here as the hypothesis `hmin`), the optimum is `36`, attained only there. -/
theorem optimum_four_of_minimal_feasible (Feas : List ℕ → List ℕ → Prop)
    (hrange : ∀ ks ms, Feas ks ms → (∀ k ∈ ks, 3 ≤ k) ∧ (∀ m ∈ ms, 1 ≤ m))
    (hmin : Feas [3, 3, 3, 3] [1, 1, 1]) :
    IsLeast (feasibleCosts Feas 4) 36 :=
  isLeast_of_minimal_feasible Feas 4 hrange hmin

end Instances

section NextLevel

/-- **Gap above the floor.**  With every `k ∈ {3, 6}` and every `m ≥ 1`, a state
that is not all-minimal costs at least `6 · |ks| + 4 · |ms| + 4`. -/
theorem floor_add_four_le_cost (ks ms : List ℕ) (hk : ∀ k ∈ ks, k = 3 ∨ k = 6)
    (hm : ∀ m ∈ ms, 1 ≤ m) (hnot : ¬ ((∀ k ∈ ks, k = 3) ∧ (∀ m ∈ ms, m = 1))) :
    6 * ks.length + 4 * ms.length + 4 ≤ cost ks ms := by
  have hk3 : ∀ k ∈ ks, 3 ≤ k := fun k h => by rcases hk k h with rfl | rfl <;> omega
  have h1 := mul_length_le_sum 3 ks hk3
  have h2 := mul_length_le_sum 1 ms hm
  have hdvd : 3 ∣ ks.sum :=
    List.dvd_sum (fun k h => by rcases hk k h with rfl | rfl <;> norm_num)
  have hne : cost ks ms ≠ 6 * ks.length + 4 * ms.length := fun h =>
    hnot ((cost_eq_floor_iff ks ms hk3 hm).mp h)
  unfold cost at hne ⊢
  omega

/-- **The optimum one level above the floor.**  If every feasible state has
`k ∈ {3, 6}` and `m ≥ 1`, the all-minimal state is infeasible, and some state of
cost `6N + 4(N - 1) + 4` is feasible, then the optimum is `6N + 4(N - 1) + 4`,
that is `10N` for `N ≥ 1`. -/
theorem isLeast_of_next_level (Feas : List ℕ → List ℕ → Prop) (N : ℕ)
    (hrange : ∀ ks ms, Feas ks ms → (∀ k ∈ ks, k = 3 ∨ k = 6) ∧ (∀ m ∈ ms, 1 ≤ m))
    (hnotmin : ¬ Feas (List.replicate N 3) (List.replicate (N - 1) 1))
    (ks₀ ms₀ : List ℕ) (hks₀ : ks₀.length = N) (hms₀ : ms₀.length = N - 1)
    (hF₀ : Feas ks₀ ms₀) (hc₀ : cost ks₀ ms₀ = 6 * N + 4 * (N - 1) + 4) :
    IsLeast (feasibleCosts Feas N) (6 * N + 4 * (N - 1) + 4) := by
  refine ⟨⟨ks₀, ms₀, hks₀, hms₀, hF₀, hc₀.symm⟩, ?_⟩
  rintro c ⟨ks, ms, hks, hms, hF, rfl⟩
  obtain ⟨hk, hm⟩ := hrange ks ms hF
  have hnot : ¬ ((∀ k ∈ ks, k = 3) ∧ (∀ m ∈ ms, m = 1)) := by
    rintro ⟨hk3, hm1⟩
    apply hnotmin
    rw [List.eq_replicate_iff.mpr ⟨hks, hk3⟩, List.eq_replicate_iff.mpr ⟨hms, hm1⟩] at hF
    exact hF
  simpa [hks, hms] using floor_add_four_le_cost ks ms hk hm hnot

/-- **Five particles.**  Given the computed facts (as hypotheses) that the
all-minimal state is infeasible at `q₀` and `(3,3,3,3,3; 2,1,1,1)` is feasible,
the optimum is `50`. -/
theorem optimum_five_of_next_level (Feas : List ℕ → List ℕ → Prop)
    (hrange : ∀ ks ms, Feas ks ms → (∀ k ∈ ks, k = 3 ∨ k = 6) ∧ (∀ m ∈ ms, 1 ≤ m))
    (hnotmin : ¬ Feas [3, 3, 3, 3, 3] [1, 1, 1, 1])
    (hF : Feas [3, 3, 3, 3, 3] [2, 1, 1, 1]) :
    IsLeast (feasibleCosts Feas 5) 50 :=
  isLeast_of_next_level Feas 5 hrange hnotmin _ _ rfl rfl hF (by decide)

/-- **Six particles.**  Given the computed facts (as hypotheses) that the
all-minimal state is infeasible at `q₀` and `(3,…,3; 2,1,1,1,1)` is feasible,
the optimum is `60`. -/
theorem optimum_six_of_next_level (Feas : List ℕ → List ℕ → Prop)
    (hrange : ∀ ks ms, Feas ks ms → (∀ k ∈ ks, k = 3 ∨ k = 6) ∧ (∀ m ∈ ms, 1 ≤ m))
    (hnotmin : ¬ Feas [3, 3, 3, 3, 3, 3] [1, 1, 1, 1, 1])
    (hF : Feas [3, 3, 3, 3, 3, 3] [2, 1, 1, 1, 1]) :
    IsLeast (feasibleCosts Feas 6) 60 :=
  isLeast_of_next_level Feas 6 hrange hnotmin _ _ rfl rfl hF (by decide)

end NextLevel

end QOU.Confinement.ChainILPOptimum
