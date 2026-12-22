import Mathlib.Tactic
import QOU.BraidsAndKnots.FibreRankGrowth

/-!
# N46 on the vacuum ring: the quadratic algebra cut out by the cup

Transcription sends the duality data of the fundamental object `V` to an invertible
matrix `E = τ(coev) ∈ τ(V) ⊗ τ(V) ≅ Rⁿ ⊗ Rⁿ`, with `τ(ev) = E⁻¹`. The snake identities hold for
every invertible `E` and every `n ≥ 2` (Bichon, `bichon2003`), so duality alone does not fix `n`.

The **vacuum ring** is the quadratic algebra with one relation, the cup:
`A_E = R⟨x₁, …, xₙ⟩ / (Σ E_ij x_i x_j)`.
For invertible `E` it is Koszul and Artin–Schelter regular of global dimension two
(Zhang, *Non-Noetherian regular rings of dimension 2*, Proc. AMS 126 (1998) 1645–1653;
Dubois-Violette–Launer), so its Hilbert series is `1/(1 − n t + t²)`. The Hilbert-series identity is the named hypothesis `CupHilbert`; an instance is
`QOU.BraidsAndKnots.CupAlgebraHilbertInstance.cupHilbert`, for a cup with an off-diagonal unit
leading term `x_a x_b` (`a ≠ b`) under some admissible order.

Given it, the graded ranks of the vacuum ring obey the same Chebyshev recurrence as the fibre
ranks `rank τ(V_k)` (`cupHilbert_eq_fibreRanks`), so finite Gelfand–Kirillov dimension of the
vacuum ring is equivalent to `n = 2` (`gkFinite_iff_eq_two`), hence to N46.

At `n = 2` the hypothesis has an instance: the quantum plane has the PBW basis `vᵇ uᵃ`, so its
degree-`k` piece is free of rank `k + 1` (`QOU.BraidsAndKnots.QuantumPlaneCupHilbert.cupHilbert`,
with the basis in `MathlibExt.QuantumPlanePBW`).
Zhang's direction, that the cup algebra is not Noetherian for `n ≥ 3`, is proved in
`MathlibExt.CupAlgebraNotNoetherianAll` (left and right, for every `E` over every nontrivial
commutative ring), from the module-witness criterion in `MathlibExt.CupAlgebraNotNoetherian`. That `n = 2` algebras are
Noetherian is cited, not formalised.

Ring-first: everything is over `ℤ` and `ℕ`; no `q`, no field, no real numbers.
-/

namespace QOU.BraidsAndKnots.VacuumRingCupHilbert

open QOU.BraidsAndKnots.FibreRankGrowth Finset

/-- **Named hypothesis (Koszulity of the cup algebra).** The graded ranks `a k` of the vacuum
ring `R⟨τ(V)⟩/(τ(coev))` satisfy `(Σ a_k t^k)(1 − n t + t²) = 1`, coefficientwise. -/
structure CupHilbert (n : ℤ) (a : ℕ → ℤ) : Prop where
  zero : a 0 = 1
  one : a 1 = n
  step : ∀ k, a (k + 2) = n * a (k + 1) - a k

/-- The cup algebra's Hilbert identity is the fibre-rank recurrence. -/
theorem CupHilbert.toFibreRanks {n : ℤ} {a : ℕ → ℤ} (h : CupHilbert n a) : FibreRanks n a :=
  ⟨h.zero, h.one, h.step⟩

/-- The graded ranks of the vacuum ring equal the fibre ranks `rank τ(V_k)`. -/
theorem cupHilbert_eq_fibreRanks {n : ℤ} {a d : ℕ → ℤ} (ha : CupHilbert n a)
    (hd : FibreRanks n d) (k : ℕ) : a k = d k := by
  have key : ∀ k, a k = d k ∧ a (k + 1) = d (k + 1) := by
    intro k
    induction k with
    | zero => exact ⟨by rw [ha.zero, hd.zero], by rw [ha.one, hd.one]⟩
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      rw [ha.step, hd.step, ih.1, ih.2]
  exact (key k).1

/-- Finite Gelfand–Kirillov dimension: the cumulative ranks `Σ_{j ≤ k} a j` grow polynomially. -/
def GKFinite (a : ℕ → ℤ) : Prop :=
  ∃ C m : ℕ, ∀ k, ∑ j ∈ range (k + 1), a j ≤ (C : ℤ) * ((k : ℤ) + 1) ^ m

/-- For non-negative ranks, finite GK dimension is polynomial growth of the ranks. -/
theorem gkFinite_iff_polyBounded {a : ℕ → ℤ} (ha : ∀ k, 0 ≤ a k) :
    GKFinite a ↔ PolyBounded a := by
  constructor
  · rintro ⟨C, m, h⟩
    refine ⟨C, m, fun k => le_trans ?_ (h k)⟩
    rw [sum_range_succ]
    have : 0 ≤ ∑ j ∈ range k, a j := sum_nonneg (fun j _ => ha j)
    linarith
  · rintro ⟨C, m, h⟩
    refine ⟨C, m + 1, fun k => ?_⟩
    have hk : (0 : ℤ) ≤ (k : ℤ) + 1 := by positivity
    have hb : ∀ j ∈ range (k + 1), a j ≤ (C : ℤ) * ((k : ℤ) + 1) ^ m := by
      intro j hj
      have hj' : (j : ℤ) + 1 ≤ (k : ℤ) + 1 := by
        have := mem_range.mp hj; omega
      have hj0 : (0 : ℤ) ≤ (j : ℤ) + 1 := by positivity
      calc a j ≤ (C : ℤ) * ((j : ℤ) + 1) ^ m := h j
        _ ≤ (C : ℤ) * ((k : ℤ) + 1) ^ m := by
          apply mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hj0 hj' m) (by positivity)
    calc ∑ j ∈ range (k + 1), a j ≤ ∑ _j ∈ range (k + 1), (C : ℤ) * ((k : ℤ) + 1) ^ m :=
          sum_le_sum hb
      _ = (C : ℤ) * ((k : ℤ) + 1) ^ (m + 1) := by
          rw [sum_const, card_range, nsmul_eq_mul]; push_cast; ring

/-- **N46 on the vacuum ring.** Given the cup algebra's Hilbert identity and non-negative ranks,
the vacuum ring has finite GK dimension exactly when `n = 2`. -/
theorem gkFinite_iff_eq_two {n : ℤ} {a : ℕ → ℤ} (h : CupHilbert n a) (ha : ∀ k, 0 ≤ a k) :
    GKFinite a ↔ n = 2 := by
  rw [gkFinite_iff_polyBounded ha, polyBounded_iff_eq_two h.toFibreRanks ha]

/-- At `n = 2` the vacuum ring is the quantum plane: degree `k` has rank `k + 1`. -/
theorem rank_quantum_plane {a : ℕ → ℤ} (h : CupHilbert 2 a) (k : ℕ) : a k = (k : ℤ) + 1 :=
  eq_succ_of_two h.toFibreRanks k

end QOU.BraidsAndKnots.VacuumRingCupHilbert
