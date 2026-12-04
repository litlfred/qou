/-
  The bond rule beyond three particles: what holds for every chain length,
  and why the three-particle rule cannot extend.

  Setting (thread "Prove the bond rule for any number of particles").  A chain
  of `N` particles carries window words `V_i^{k_i}` and bond words `B_i^{m_i}`
  in the Hecke algebra `H_{3N}`; reading 3 of the confinement ILP asks that
  every two-row block character of the chain word be non-negative.  At three
  particles the feasible bond words are exactly those in which one of every
  adjacent pair `(m_i, m_{i+1})` equals `2` (`ChainLocalDP.bondPair`).

  This file proves the pieces of the three-particle argument that are valid
  for every `N`, and proves that no adjacent-pair rule at all can describe a
  feasible set containing three particular four-particle words.

  1. *Window correction.*  At `q = 1` a window with `k ≡ 0 (mod 3)` is the
     identity and its first `h²`-correction is proportional to
     `χ(c π) - χ(c² π)`, with `c` the window 3-cycle and `π` the bond
     permutation.  For any class function invariant under inversion this
     vanishes whenever `π` is an involution (`window_term_eq_of_involution`),
     so the correction is independent of `k ∈ {3, 6}`.  A product of pairwise
     commuting involutions is an involution (`list_prod_involution`), which
     covers bond words with no two adjacent odd bonds.
  2. *Sign at `q → 1⁺`.*  A polynomial in `x = h²` that vanishes at `0` with
     negative first coefficient is negative on some `(0, ε)`
     (`exists_neg_of_eval_zero_of_deriv_neg`); one that is positive at `0` is
     positive on some `[0, ε)` (`exists_pos_of_eval_pos`).
  3. *No adjacent-pair rule.*  If a set of bond words contains `[1,1,1]` and
     `[2,1,3]` but not `[1,1,3]`, it is not cut out by any site predicate and
     pair predicate (`not_twoLocal_of_witnesses`).  The four-particle feasible
     set at `q₀` has this shape: exact Laurent-polynomial characters give
     `[1,1,1]` positive in all seven two-row blocks of `H_{12}` and `[1,1,3]`
     negative in block `(8,4)`.  Those values are computed data, recorded in
     `/mnt/project-files/bond-rule-general-n-2026-11-29/`; they enter no proof
     here.  The theorem is about finite sets only.

  General mathematics only: no measured number enters any statement.

  Ref: [leitner2026] thread "Prove the bond rule for any number of particles";
  builds on `QOU.Confinement.ChainLocalDP` (thread "Try polytope methods for
  three particles", PR #10243).
-/
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import QOU.Confinement.ChainLocalDP

namespace QOU.Confinement.BondRuleGeneralN

open Polynomial

section WindowCorrection

variable {G R : Type*} [Group G]

/-- In a group, `c ^ 3 = 1` gives `c ^ 2 = c⁻¹`. -/
theorem sq_eq_inv_of_pow_three {c : G} (hc : c ^ 3 = 1) : c ^ 2 = c⁻¹ := by
  apply eq_inv_of_mul_eq_one_left
  rw [← pow_succ, hc]

/-- **Window correction is the same for `c` and `c²` when the bond word is an
involution.**  For a class function `χ` (`χ (a b) = χ (b a)`) with
`χ g⁻¹ = χ g`, a 3-cycle `c` and an involution `π`, `χ (c π) = χ (c² π)`.
This is the vanishing of the `k`-dependent first-order term. -/
theorem window_term_eq_of_involution (χ : G → R)
    (hcls : ∀ a b : G, χ (a * b) = χ (b * a)) (hinv : ∀ g : G, χ g⁻¹ = χ g)
    {c π : G} (hc : c ^ 3 = 1) (hπ : π * π = 1) :
    χ (c * π) = χ (c ^ 2 * π) := by
  have hπi : π⁻¹ = π := inv_eq_of_mul_eq_one_right hπ
  rw [sq_eq_inv_of_pow_three hc, ← hinv (c⁻¹ * π), mul_inv_rev, inv_inv, hπi, hcls]

/-- The `k`-dependent first-order term `χ (c π) - χ (c² π)` vanishes. -/
theorem window_term_sub_eq_zero [AddGroup R] (χ : G → R)
    (hcls : ∀ a b : G, χ (a * b) = χ (b * a)) (hinv : ∀ g : G, χ g⁻¹ = χ g)
    {c π : G} (hc : c ^ 3 = 1) (hπ : π * π = 1) :
    χ (c * π) - χ (c ^ 2 * π) = 0 := by
  rw [window_term_eq_of_involution χ hcls hinv hc hπ, sub_self]

/-- Two commuting involutions multiply to an involution. -/
theorem mul_involution {a b : G} (hab : Commute a b) (ha : a * a = 1) (hb : b * b = 1) :
    (a * b) * (a * b) = 1 := by
  calc (a * b) * (a * b) = a * (b * a) * b := by simp only [mul_assoc]
    _ = a * (a * b) * b := by rw [hab.eq]
    _ = (a * a) * (b * b) := by simp only [mul_assoc]
    _ = 1 := by rw [ha, hb, one_mul]

/-- **A product of pairwise commuting involutions is an involution.**  Bonds `i`
and `j` with `|i - j| ≥ 2` act on disjoint strands, so a bond word with no two
adjacent odd bonds reduces at `q = 1` to such a product. -/
theorem list_prod_involution :
    ∀ l : List G, l.Pairwise Commute → (∀ a ∈ l, a * a = 1) → l.prod * l.prod = 1
  | [], _, _ => by simp
  | a :: l, hp, hi => by
      rw [List.pairwise_cons] at hp
      have hl := list_prod_involution l hp.2 (fun b hb => hi b (List.mem_cons_of_mem a hb))
      have hc : Commute a l.prod := Commute.list_prod_right l a (fun b hb => hp.1 b hb)
      rw [List.prod_cons]
      exact mul_involution hc (hi a List.mem_cons_self) hl

end WindowCorrection

section Sign

/-- **Sign just above `x = 0`, vanishing case.**  A real polynomial with
`p 0 = 0` and `p' 0 < 0` is negative on some interval `(0, ε)`. -/
theorem exists_neg_of_eval_zero_of_deriv_neg (p : ℝ[X]) (h0 : p.eval 0 = 0)
    (h1 : p.derivative.eval 0 < 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 < x → x < ε → p.eval x < 0 := by
  have hdvd : X ∣ p := by
    rw [X_dvd_iff, coeff_zero_eq_eval_zero, h0]
  obtain ⟨r, rfl⟩ := hdvd
  have hr0 : r.eval 0 < 0 := by
    simpa [derivative_mul] using h1
  have hev : ∀ᶠ x in nhds (0 : ℝ), r.eval x < 0 :=
    r.continuous.continuousAt.eventually_lt continuousAt_const hr0
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  refine ⟨ε, hε, fun x hx hxε => ?_⟩
  have hrx : r.eval x < 0 := hball (by rw [Real.dist_eq, sub_zero, abs_of_pos hx]; exact hxε)
  simpa [eval_mul] using mul_neg_of_pos_of_neg hx hrx

/-- **Sign just above `x = 0`, positive case.**  A real polynomial with `p 0 > 0`
is positive on some interval `[0, ε)`. -/
theorem exists_pos_of_eval_pos (p : ℝ[X]) (h0 : 0 < p.eval 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 ≤ x → x < ε → 0 < p.eval x := by
  have hev : ∀ᶠ x in nhds (0 : ℝ), 0 < p.eval x :=
    continuousAt_const.eventually_lt p.continuous.continuousAt h0
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  exact ⟨ε, hε, fun x hx hxε =>
    hball (by rw [Real.dist_eq, sub_zero, abs_of_nonneg hx]; exact hxε)⟩

end Sign

section NoPairRule

open QOU.Confinement.ChainLocalDP

/-- A set of bond words is *2-local* when membership is a site predicate on every
bond together with a pair predicate on every adjacent pair. -/
def TwoLocal (F : Set (List ℕ)) : Prop :=
  ∃ (site : ℕ → Prop) (pair : ℕ → ℕ → Prop),
    ∀ l : List ℕ, l ∈ F ↔ Feasible site pair l

/-- The three-particle rule is 2-local (site predicate `True`, pair predicate
`bondPair`). -/
theorem twoLocal_bondPair :
    TwoLocal {l : List ℕ | List.IsChain bondPair l} :=
  ⟨fun _ => True, bondPair, fun l => by simp [Feasible]⟩

/-- **No adjacent-pair rule fits these witnesses.**  A set of bond words that
contains `[1,1,1]` and `[2,1,3]` but not `[1,1,3]` is not 2-local: the first
forces `pair 1 1` and `site 1`, the second `pair 1 3` and `site 3`, and then
`[1,1,3]` would be feasible. -/
theorem not_twoLocal_of_witnesses (F : Set (List ℕ))
    (h111 : [1, 1, 1] ∈ F) (h213 : [2, 1, 3] ∈ F) (h113 : [1, 1, 3] ∉ F) :
    ¬ TwoLocal F := by
  rintro ⟨site, pair, hF⟩
  obtain ⟨hs1, hc1⟩ := (hF _).mp h111
  obtain ⟨hs2, hc2⟩ := (hF _).mp h213
  apply h113
  refine (hF _).mpr ⟨?_, ?_⟩
  · intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl
    · exact hs1 1 (by simp)
    · exact hs1 1 (by simp)
    · exact hs2 3 (by simp)
  · simp only [List.isChain_cons_cons, List.isChain_singleton, and_true] at hc1 hc2 ⊢
    exact ⟨hc1.1, hc2.2⟩

/-- The three-particle rule rejects `[1,1,1]`.  The four-particle feasible set at
`q₀` contains `[1,1,1]` (computed data, see the module header), so feasibility of a
chain is not inherited from the three-particle rule on its sub-windows. -/
theorem bondPair_rejects_witness : ¬ List.IsChain bondPair [1, 1, 1] := by
  simp [List.isChain_cons_cons, bondPair]

end NoPairRule

end QOU.Confinement.BondRuleGeneralN
