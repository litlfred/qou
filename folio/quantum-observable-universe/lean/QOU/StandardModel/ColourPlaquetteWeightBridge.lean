import HeckeTemperleyLieb.QIntPolyBasic
import Mathlib.Algebra.Polynomial.Monic
import QOU.StandardModel.ColourCharacterExpansionOrder

set_option autoImplicit false

/-!
# Twist weight against the paper's block-energy weight (S6, epic `qou-f2xg`)

The string-tension theorems in `ColourCharacterExpansionOrder` weight a plaquette in the SU(3)
channel `(a, b)` by the ribbon twist `s^{twistExp3 a b}`. The paper's own energy of a Wedderburn
block (`def:knot-operator-energy`) is `E(λ, q) = |u_λ(q)|`, with
`[k]_q! · u_λ(q) = d_λ(q) − 1` and `d_λ(q)` the quantum dimension. This file compares the two
without any measured scale.

## What is derived

* `character_expansion_order_of`, `leading_terms_flat_of`: the order theorem for **any** exponent
  function `κ` on channels that is at least `m` off the singlet. If `κ = m` exactly at the
  fundamental and antifundamental, the leading surfaces are the flat disc in those channels.
* `qdimDeg a b = 2 (a + b)` is the `q`-degree of the SU(3) quantum dimension
  `[a+1][b+1][a+b+2] / [2]` (`natDegree_qdim`, written without division as
  `[2] · D = [a+1][b+1][a+b+2]`). It satisfies the same hypotheses with `m = 2`
  (`two_le_qdimDeg`, `qdimDeg_eq_two_iff`).
* So **both weights pick the same leading terms**: the flat disc, every plaquette fundamental or
  antifundamental. The tension is `8` per plaquette in twist units and `2` per plaquette in
  dimension-degree units. The leading-order conclusion does not depend on the choice.

## What is not equivalent

* The two orderings of channels differ beyond leading order. The adjoint `(1,1)` and the sextet
  `(2,0)` tie in dimension degree but not in twist (`adj_sextet_tie`), and `(5,5)` lies below
  `(9,0)` in twist but above it in dimension degree (`twist_qdim_order_reverse`).
  No strictly monotone map turns one exponent into the other.
* Matching the paper's weight beyond leading order therefore needs extra identifications, listed in
  `docs/audits/2026-12-25-confinement-remaining-gaps.md`: (I1) rank-three Schur–Weyl, sending
  `λ ⊢ k` with at most three rows to `(λ₁ − λ₂, λ₂ − λ₃)`; (I2) a rule for the `[k]_q!` factor,
  which depends on `k = |λ|` and not only on the channel; (I3) a rule turning `u_λ` into a plaquette
  weight.
-/

namespace QOU.StandardModel.ColourPlaquetteWeightBridge

open QOU.Mass.QHookDimensionBalanced (qIntPoly)

open Polynomial Finset
open QOU.StandardModel.ColourWilsonLoopAreaLaw (twistExp3)
open QOU.StandardModel.ColourCharacterExpansionOrder
open QOU.StandardModel.CubicalMinimalSurface

/-! ### The order theorem for any channel exponent -/

/-- The `s`-exponent of a coloured surface for a channel exponent `κ`. -/
def expOf {α : Type*} (κ : ℕ × ℕ → ℕ) (supp : Finset α) (col : α → ℕ × ℕ) : ℕ :=
  ∑ p ∈ supp, κ (col p)

theorem mul_card_le_expOf {α : Type*} (κ : ℕ × ℕ → ℕ) (m : ℕ)
    (hκ : ∀ c, c ≠ (0, 0) → m ≤ κ c) (supp : Finset α) (col : α → ℕ × ℕ)
    (hns : ∀ p ∈ supp, col p ≠ (0, 0)) : m * supp.card ≤ expOf κ supp col := by
  rw [expOf, mul_comm, ← smul_eq_mul, ← Finset.sum_const]
  exact Finset.sum_le_sum fun p hp => hκ _ (hns p hp)

variable {T D R : Type*} [AddCommGroup T] [DecidableEq T] [DecidableEq D] [CommRing R]
  [Nontrivial R] (ε : D → T)

omit [DecidableEq T] [DecidableEq D] in
/-- **Order theorem for any channel exponent** `κ ≥ m` off the singlet. -/
theorem character_expansion_order_of {K ι : Type*} [CommRing K] (κ : ℕ × ℕ → ℕ) (m : ℕ)
    (hκ : ∀ c, c ≠ (0, 0) → m ≤ κ c) {Rt Rx : ℕ} (F : Finset ι)
    (S : ι → Plaq T D →₀ R) (col : ι → Plaq T D → ℕ × ℕ) (w : ι → K)
    (hspan : ∀ i ∈ F, Spans ε Rt Rx (S i))
    (hns : ∀ i ∈ F, ∀ p ∈ (S i).support, col i p ≠ (0, 0))
    (hlead : ∑ i ∈ F.filter (fun i => expOf κ (S i).support (col i) = m * (Rt * Rx)), w i ≠ 0) :
    (∑ i ∈ F, C (w i) * X ^ expOf κ (S i).support (col i)).natTrailingDegree = m * (Rt * Rx) := by
  refine natTrailingDegree_weighted_sum F w _ _ (fun i hi => ?_) hlead
  exact (Nat.mul_le_mul_left m (flat_le_card ε (hspan i hi)).2).trans
    (mul_card_le_expOf κ m hκ _ _ (hns i hi))

/-- **Leading surfaces for any channel exponent** whose minimum off the singlet is attained exactly
at the fundamental and antifundamental. -/
theorem leading_terms_flat_of (κ : ℕ × ℕ → ℕ) (m : ℕ) (hm : 0 < m) (hκ : ∀ c, c ≠ (0, 0) → m ≤ κ c)
    (hmin_iff : ∀ c, c ≠ (0, 0) → (κ c = m ↔ c = (1, 0) ∨ c = (0, 1)))
    {Rt Rx : ℕ} (S : Plaq T D →₀ R) (col : Plaq T D → ℕ × ℕ) (hspan : Spans ε Rt Rx S)
    (hns : ∀ p ∈ S.support, col p ≠ (0, 0))
    (hmin : expOf κ S.support col = m * (Rt * Rx)) :
    S = flatSurface Rt Rx ∧ ∀ p ∈ S.support, col p = (1, 0) ∨ col p = (0, 1) := by
  have hcard := (flat_le_card ε hspan).2
  have hlow := mul_card_le_expOf κ m hκ S.support col hns
  have hall : ∀ q ∈ S.support, κ (col q) = m := by
    by_contra hne
    push_neg at hne
    obtain ⟨q, hq, hqm⟩ := hne
    have hlt : m * S.support.card < expOf κ S.support col := by
      rw [expOf, mul_comm, ← smul_eq_mul, ← Finset.sum_const]
      exact Finset.sum_lt_sum (fun r hr => hκ _ (hns r hr))
        ⟨q, hq, lt_of_le_of_ne (hκ _ (hns q hq)) (Ne.symm hqm)⟩
    have h2 := Nat.mul_le_mul_left m hcard
    omega
  have hc : S.support.card = Rt * Rx := by
    have h1 : m * S.support.card ≤ m * (Rt * Rx) := by omega
    exact le_antisymm (Nat.le_of_mul_le_mul_left h1 hm) hcard
  exact ⟨eq_flat_of_card ε hspan hc, fun p hp => (hmin_iff _ (hns p hp)).mp (hall p hp)⟩

/-! ### The quantum dimension of an SU(3) channel and its degree -/

theorem natDegree_qIntPoly_X (n : ℕ) :
    (qIntPoly (X : ℤ[X]) (n + 1)).natDegree = n ∧ (qIntPoly (X : ℤ[X]) (n + 1)).Monic := by
  induction n with
  | zero => simp [qIntPoly]
  | succ n ih =>
    have hs : qIntPoly (X : ℤ[X]) (n + 2) = qIntPoly (X : ℤ[X]) (n + 1) + X ^ (n + 1) := by
      simp [qIntPoly, Finset.sum_range_succ]
    have hlt : (qIntPoly (X : ℤ[X]) (n + 1)).natDegree < (X ^ (n + 1) : ℤ[X]).natDegree := by
      rw [ih.1, natDegree_X_pow]; omega
    refine ⟨?_, ?_⟩
    · rw [hs, natDegree_add_eq_right_of_natDegree_lt hlt, natDegree_X_pow]
    · rw [hs]; exact Polynomial.Monic.add_of_right (monic_X_pow (n + 1)) (by
        rw [degree_X_pow]; exact (degree_le_natDegree.trans_lt (by
          rw [ih.1]; exact_mod_cast (by omega : n < n + 1))))

/-- **Degree of the SU(3) quantum dimension.** If `[2] · D = [a+1][b+1][a+b+2]` (the quantum
dimension written without division, in the variable `t = q²` up to a unit), then
`natDegree D = 2 (a + b)`. -/
theorem natDegree_qdim (a b : ℕ) (D : ℤ[X])
    (hD : qIntPoly (X : ℤ[X]) 2 * D =
      qIntPoly (X : ℤ[X]) (a + 1) * qIntPoly (X : ℤ[X]) (b + 1) * qIntPoly (X : ℤ[X]) (a + b + 2)) :
    D.natDegree = 2 * (a + b) := by
  have m1 := (natDegree_qIntPoly_X a).2
  have m2 := (natDegree_qIntPoly_X b).2
  have m3 := (natDegree_qIntPoly_X (a + b + 1)).2
  have n1 := m1.ne_zero
  have n2 := m2.ne_zero
  have n3 := m3.ne_zero
  have hP :
      (qIntPoly (X : ℤ[X]) (a + 1) * qIntPoly (X : ℤ[X]) (b + 1) *
        qIntPoly (X : ℤ[X]) (a + b + 2)).natDegree = 2 * (a + b) + 1 := by
    rw [Polynomial.Monic.natDegree_mul (m1.mul m2) m3, Polynomial.Monic.natDegree_mul m1 m2,
      (natDegree_qIntPoly_X a).1,
      (natDegree_qIntPoly_X b).1, (natDegree_qIntPoly_X (a + b + 1)).1]; ring
  have hD0 : D ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hD
    exact mul_ne_zero (mul_ne_zero n1 n2) n3 hD.symm
  have h2 := natDegree_qIntPoly_X 1
  have := congrArg natDegree hD
  rw [Polynomial.Monic.natDegree_mul' h2.2 hD0, h2.1, hP] at this
  omega

/-- The `q`-degree of the quantum dimension of the channel `(a, b)`. -/
def qdimDeg (c : ℕ × ℕ) : ℕ := 2 * (c.1 + c.2)

theorem two_le_qdimDeg (c : ℕ × ℕ) (h : c ≠ (0, 0)) : 2 ≤ qdimDeg c := by
  obtain ⟨a, b⟩ := c
  unfold qdimDeg
  by_contra hlt
  have ha : a = 0 := by omega
  have hb : b = 0 := by omega
  exact h (by rw [ha, hb])

theorem qdimDeg_eq_two_iff (c : ℕ × ℕ) (h : c ≠ (0, 0)) :
    qdimDeg c = 2 ↔ c = (1, 0) ∨ c = (0, 1) := by
  obtain ⟨a, b⟩ := c
  unfold qdimDeg
  constructor
  · intro h2
    have : a + b = 1 := by omega
    rcases Nat.eq_zero_or_pos a with ha | ha
    · exact Or.inr (by rw [ha]; congr 1; omega)
    · exact Or.inl (by congr 1 <;> omega)
  · rintro (h1 | h1) <;> simp_all

/-- The twist exponent satisfies the same hypotheses with `m = 8`. -/
theorem twist_hyps : (∀ c : ℕ × ℕ, c ≠ (0, 0) → 8 ≤ twistExp3 c.1 c.2) ∧
    (∀ c : ℕ × ℕ, c ≠ (0, 0) → (twistExp3 c.1 c.2 = 8 ↔ c = (1, 0) ∨ c = (0, 1))) := by
  refine ⟨fun c h => ?_, fun c _ => ?_⟩
  · exact QOU.StandardModel.ColourScreeningTriality.eight_le_twistExp3 _ _
      fun h' => h (Prod.ext h'.1 h'.2)
  · obtain ⟨a, b⟩ := c
    rw [twistExp3_eq_eight_iff]
    simp [Prod.ext_iff]

/-- **Both weights pick the same leading surfaces.** A minimal-order coloured spanning surface for
the twist weight and one for the dimension-degree weight are both the flat disc with every plaquette
fundamental or antifundamental. -/
theorem same_leading_terms {Rt Rx : ℕ} (S : Plaq T D →₀ R) (col : Plaq T D → ℕ × ℕ)
    (hspan : Spans ε Rt Rx S) (hns : ∀ p ∈ S.support, col p ≠ (0, 0)) :
    (expOf (fun c => twistExp3 c.1 c.2) S.support col = 8 * (Rt * Rx) ↔
      expOf qdimDeg S.support col = 2 * (Rt * Rx)) := by
  have fwd : ∀ (κ₁ κ₂ : ℕ × ℕ → ℕ) (m₁ m₂ : ℕ), 0 < m₁ → (∀ c, c ≠ (0, 0) → m₁ ≤ κ₁ c) →
      (∀ c, c ≠ (0, 0) → (κ₁ c = m₁ ↔ c = (1, 0) ∨ c = (0, 1))) →
      (∀ c, c = (1, 0) ∨ c = (0, 1) → κ₂ c = m₂) →
      expOf κ₁ S.support col = m₁ * (Rt * Rx) → expOf κ₂ S.support col = m₂ * (Rt * Rx) := by
    intro κ₁ κ₂ m₁ m₂ hm₁ h1 h2 h3 hmin
    obtain ⟨hS, hcol⟩ := leading_terms_flat_of ε κ₁ m₁ hm₁ h1 h2 S col hspan hns hmin
    have hc : S.support.card = Rt * Rx := by
      rw [hS]; exact card_support_flatSurface ε Rt Rx
    rw [expOf, Finset.sum_congr rfl fun p hp => h3 _ (hcol p hp), Finset.sum_const, hc,
      smul_eq_mul, mul_comm]
  constructor
  · exact fwd _ _ 8 2 (by norm_num) twist_hyps.1 twist_hyps.2
      (fun c hc => (qdimDeg_eq_two_iff c (by rcases hc with rfl | rfl <;> decide)).mpr hc)
  · exact fwd _ _ 2 8 (by norm_num) two_le_qdimDeg qdimDeg_eq_two_iff
      (fun c hc => (twist_hyps.2 c (by rcases hc with rfl | rfl <;> decide)).mpr hc)

/-! ### Beyond leading order the two weights disagree -/

/-- Adjoint and sextet tie in dimension degree but not in twist. -/
theorem adj_sextet_tie : qdimDeg (1, 1) = qdimDeg (2, 0) ∧ twistExp3 1 1 < twistExp3 2 0 := by
  refine ⟨rfl, ?_⟩; decide

/-- The two orderings reverse on `(5,5)` and `(9,0)`, so no strictly monotone map turns one
exponent into the other. -/
theorem twist_qdim_order_reverse :
    twistExp3 5 5 < twistExp3 9 0 ∧ qdimDeg (9, 0) < qdimDeg (5, 5) := by
  refine ⟨?_, ?_⟩ <;> decide

end QOU.StandardModel.ColourPlaquetteWeightBridge
