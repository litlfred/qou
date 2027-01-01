import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Multiset.Sort
import HeckeTemperleyLieb.QIntegerCanonical

set_option autoImplicit false

/-!
# Level-2 SU(2) Verlinde witness at a primitive 8th root of unity

Three algebraic facts that together identify the categorical witness
of the universal `Φ_8(u) = u^4 + 1` factor in atomic-step Habiro
elements:

1. The q-Pochhammer `(ζ; ζ)_7 = 8` evaluates to an integer at a
   primitive 8th root of unity.
2. The Hecke generator `σ_i` has order 8 in `H_n(q)` at `q = ζ`
   (`hecke_generator_orderOf`): the Hecke relation and `ζ⁴ = −1` give
   `σ_i⁴ = −1`, and the trivial representation `σ_i ↦ ζ` shows that no
   smaller power is `1`.
3. The quantum integer `[4]_q = 0` at `q = ζ` — the first vanishing
   quantum integer.

These three identities, together with the WZW correspondence
`q = e^(iπ/(k+2)) ⇒ k = 2`, witness the level-2 SU(2) Verlinde
truncation that produces the universal `Φ_8²` factor via
Wenzl-annihilator-forced Δa_m interference. The truncation keeps Wenzl's
`(2, ℓ)`-diagrams with `ℓ = 4` (`IsTwoEllRows`, `wenzlAnnihilatorHolds`).

**Base ring (§7c).** None of the three facts is analytic: each is a
purely algebraic property of a *primitive 8th root of unity*. The
witness is therefore stated over a generic field `R` with a parameter
`ζ : R` and the hypothesis `IsPrimitiveRoot ζ 8`, rather than pinning
the analytic model `ζ_8 = e^(iπ/4) ∈ ℂ`. Any field carrying a
primitive 8th root (in particular the cyclotomic/Hecke settings where
the witness is consumed) instantiates it.

## References

-- Ref: [wenzl1988] Hans Wenzl, "Hecke algebras of type A_n and subfactors",
--      Invent. Math. 92 (1988), 349-383. Def. 2.4 ((k, ℓ)-diagrams).
-- Ref: [washington1997] Lawrence Washington, "Introduction to
--      Cyclotomic Fields", Springer GTM 83, 1997. Chapter 2.
-- Ref: [jones1987] Vaughan Jones, "Hecke algebra representations of
--      braid groups and link polynomials", Annals of Math. 126 (1987),
--      335-388.
-- Ref: [witten1989] Edward Witten, "Quantum field theory and the Jones
--      polynomial", Comm. Math. Phys. 121 (1989), 351-399.
-/

namespace QOU.BraidKnot.Zeta8Witness

variable {R : Type*} [Field R] {ζ : R}

/-- The q-Pochhammer symbol `(q; q)_m = Π_{k=1..m} (1 − q^k)`. -/
def qPoch (q : R) : ℕ → R
  | 0 => 1
  | (m + 1) => qPoch q m * (1 - q ^ (m + 1))

/-- **Identity (1): `(ζ; ζ)_7 = 8`**.

    The q-Pochhammer at a primitive 8th root of unity, truncated at
    `m = 7 = ord(ζ) − 1`, evaluates to the integer `8 = ord(ζ)`.

    Algebraic derivation: from `X^8 − 1 = ∏_{k=0}^{7}(X − ζ^k)`,
    dividing by `(X − 1)` gives `X^7 + ⋯ + 1 = ∏_{k=1}^{7}(X − ζ^k)`.
    Evaluating at `X = 1`: LHS = `8`, RHS = `∏_{k=1}^{7}(1 − ζ^k) = (ζ; ζ)_7`. -/
theorem qPoch_seven_eq_eight (hζ : IsPrimitiveRoot ζ 8) : qPoch ζ 7 = (8 : R) := by
  -- Ref: [washington1997] §2.1, Theorem 2.1 (cyclotomic evaluations at
  -- roots of unity): ∏_{k=1}^{n−1}(1 − ζ^k) = n for ζ a primitive
  -- n-th root. The hypothesis `hζ` pins `n = 8`.
  -- Concrete n = 8 route: `ζ^4 = -1` (primitive 2nd root) collapses the
  -- seven-factor product to `8`. The `linear_combination` coefficient is
  -- the exact quotient `(∏_{k=1}^{7}(1 - X^k) - 8) / (X^4 + 1)`.
  have h8 : ζ ^ 8 = 1 := hζ.pow_eq_one
  have hne : ζ ^ 4 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)
  have h4 : ζ ^ 4 = -1 := by
    have hsq : (ζ ^ 4 - 1) * (ζ ^ 4 + 1) = 0 := by
      have h2 : (ζ ^ 4) ^ 2 = 1 := by rw [← pow_mul]; norm_num; exact h8
      linear_combination h2
    rcases mul_eq_zero.mp hsq with h | h
    · exact absurd (by linear_combination h) hne
    · linear_combination h
  have expand : qPoch ζ 7
      = (1-ζ^1)*(1-ζ^2)*(1-ζ^3)*(1-ζ^4)*(1-ζ^5)*(1-ζ^6)*(1-ζ^7) := by
    simp only [qPoch]; ring
  rw [expand]
  linear_combination (-ζ^24 + ζ^23 + ζ^22 + ζ^20 - 2*ζ^19 - ζ^18 - ζ^17 - 2*ζ^16
    + 2*ζ^15 + 2*ζ^14 + 2*ζ^13 + 4*ζ^12 - 2*ζ^11 - 2*ζ^10 - 2*ζ^9 - 6*ζ^8
    + ζ^7 + ζ^6 + 2*ζ^5 + 7*ζ^4 - ζ^2 - ζ - 7) * h4

/-- **Identity (2): `σ_i` has order 8 at `q = ζ`**.

    Direct consequence of primitivity: `ζ^k ≠ 1` for `0 < k < 8`. The
    Hecke eigenvalues `ζ` and `−ζ⁻¹ = ζ³` both have order 8, so
    `ord(σ_i) = lcm(8, 8) = 8`, matching the empirical
    `M_first_Φ_8 = 7 = ord − 1` boundary. -/
theorem zeta_pow_ne_one (hζ : IsPrimitiveRoot ζ 8) (k : ℕ) (hk_pos : 0 < k)
    (hk_lt : k < 8) : ζ ^ k ≠ 1 :=
  hζ.pow_ne_one_of_pos_of_lt hk_pos.ne' hk_lt

/-- The Hecke quadratic relation eigenvalue split over a field (an
    integral domain): if `(σ − ζ)(σ + ζ⁻¹) = 0` then `σ = ζ` or
    `σ = −ζ⁻¹`. -/
theorem hecke_eigenvalues (σ : R) (h : (σ - ζ) * (σ + ζ⁻¹) = 0) :
    σ = ζ ∨ σ = -ζ⁻¹ := by
  rcases mul_eq_zero.mp h with h1 | h2
  · left; linear_combination h1
  · right; linear_combination h2

/-- The quantum integer `[n]_q = (q^n − q^(−n)) / (q − q^(−1))`. -/
def qInt [DecidableEq R] (q : R) (n : ℕ) : R :=
  if q = q⁻¹ then (n : R) else (q ^ n - q ^ (-(n : ℤ))) / (q - q⁻¹)

/-- **Bridge to the canonical singular-locus-guarded bracket.**

The guard here is written `q = q⁻¹`, which is the same locus as
`q − q⁻¹ = 0` (`sub_eq_zero`) — so this is the two-sided `qIntBalClSing`, not
the one-sided `qIntBalCl`.  That matters in this file specifically: the roots of
unity it works with sit exactly where the balanced denominator degenerates, so
which guard is in force is not a formality here. -/
theorem qInt_eq_canonical [DecidableEq R] (q : R) (n : ℕ) :
    qInt q n = QOU.QInteger.qIntBalClSing q n := by
  unfold qInt QOU.QInteger.qIntBalClSing
  by_cases h : q = q⁻¹
  · have hsub : q - q⁻¹ = 0 := sub_eq_zero.mpr h
    rw [ite_cond_eq_true _ _ (eq_true h), ite_cond_eq_true _ _ (eq_true hsub)]
  · have hsub : q - q⁻¹ ≠ 0 := mt sub_eq_zero.mp h
    rw [ite_cond_eq_false _ _ (eq_false h), ite_cond_eq_false _ _ (eq_false hsub)]
    simp [QOU.QInteger.qIntBal, QOU.Mass.QHookDimensionBalanced.qIntBal, zpow_neg, zpow_natCast,
      inv_pow, div_eq_mul_inv]

/-- **Identity (3): `[4]_q = 0` at `q = ζ`** (first vanishing quantum
    integer).

    Since `ζ^4` is a primitive 2nd root of unity, `ζ^4 = −1 = ζ^(−4)`,
    consequently the numerator `q^4 - q^(-4)` vanishes while the denominator is
    nonzero. The vanishing `[4]_q = 0` is the Wenzl projector boundary
    for the level-`k = 2` SU(2) Verlinde truncation. -/
theorem qInt_four_eq_zero [DecidableEq R] (hζ : IsPrimitiveRoot ζ 8) : qInt ζ 4 = 0 := by
  -- Ref: [wenzl1988] §2 (quantum dimensions at roots of unity).
  -- Ref: [witten1989] §4 (level-k SU(2) Verlinde truncation).
  -- Key algebraic step: ζ^4 = -1 (primitive 2nd root), numerator vanishes.
  have h8 : ζ ^ 8 = 1 := hζ.pow_eq_one
  have hne4 : ζ ^ 4 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)
  have h4 : ζ ^ 4 = -1 := by
    have hsq : (ζ ^ 4 - 1) * (ζ ^ 4 + 1) = 0 := by
      have h2 : (ζ ^ 4) ^ 2 = 1 := by rw [← pow_mul]; norm_num [h8]
      linear_combination h2
    rcases mul_eq_zero.mp hsq with h | h
    · exact absurd (by linear_combination h) hne4
    · linear_combination h
  -- ζ ≠ ζ⁻¹ (else ζ² = 1, contradicting order 8)
  have hne2 : ζ ^ 2 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by norm_num)
  have hnei : ζ ≠ ζ⁻¹ := by
    intro he
    apply hne2
    field_simp [hζ0] at he
    linear_combination he
  unfold qInt
  -- `ζ ≠ ζ⁻¹` so we take the else-branch; numerator `ζ⁴ − ζ⁻⁴ = -1 − (-1) = 0`.
  simp only [hnei, ↓reduceIte, zpow_neg, zpow_natCast, h4]
  norm_num

/-- `ζ⁴ = −1` for a primitive 8th root of unity. -/
theorem zeta_pow_four (hζ : IsPrimitiveRoot ζ 8) : ζ ^ 4 = -1 := by
  have h8 : ζ ^ 8 = 1 := hζ.pow_eq_one
  have hne4 : ζ ^ 4 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)
  have hsq : (ζ ^ 4 - 1) * (ζ ^ 4 + 1) = 0 := by linear_combination h8
  rcases mul_eq_zero.mp hsq with h | h
  · exact absurd (by linear_combination h) hne4
  · linear_combination h

/-- **Item (2), in the algebra.**  Let `σ` be an element of an `R`-algebra `A`
    satisfying the Hecke relation `σ² = (ζ − ζ⁻¹)σ + 1` at `q = ζ`.  Then
    `σ⁴ = −1`: with `h = ζ − ζ⁻¹` one has `h² = ζ² − 2 + ζ⁻² = −2` because
    `ζ⁻² = −ζ²`, so `σ⁴ = (h³ + 2h)σ + (h² + 1) = −1`. -/
theorem hecke_generator_pow_four {A : Type*} [Ring A] [Algebra R A]
    (hζ : IsPrimitiveRoot ζ 8) (σ : A)
    (hσ : σ * σ = algebraMap R A (ζ - ζ⁻¹) * σ + 1) : σ ^ 4 = -1 := by
  set h : R := ζ - ζ⁻¹ with hh
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by norm_num)
  have h4 := zeta_pow_four hζ
  have hh2 : h ^ 2 = -2 := by
    rw [hh]
    field_simp
    linear_combination h4
  have hcomm : σ * algebraMap R A h = algebraMap R A h * σ := (Algebra.commutes h σ).symm
  have hpow : σ ^ 4 = (σ * σ) * (σ * σ) := by noncomm_ring
  rw [hpow, hσ]
  have e : (algebraMap R A h * σ + 1) * (algebraMap R A h * σ + 1)
      = algebraMap R A (h ^ 3 + 2 * h) * σ + algebraMap R A (h ^ 2 + 1) := by
    have : (algebraMap R A h * σ + 1) * (algebraMap R A h * σ + 1)
        = algebraMap R A h * algebraMap R A h * (σ * σ)
          + algebraMap R A (2 * h) * σ + 1 := by
      rw [map_mul, map_ofNat]
      have : algebraMap R A h * σ * (algebraMap R A h * σ)
          = algebraMap R A h * algebraMap R A h * (σ * σ) := by
        rw [mul_assoc, ← mul_assoc σ, hcomm]; noncomm_ring
      rw [add_mul, mul_add, mul_add, this]; noncomm_ring
    rw [this, hσ, ← map_mul, mul_add, ← mul_assoc, ← map_mul, mul_one]
    rw [show h ^ 3 + 2 * h = h * h * h + 2 * h by ring, map_add, add_mul,
      show h ^ 2 + 1 = h * h + 1 by ring, map_add, map_one]
    abel
  rw [e, show h ^ 3 + 2 * h = h * (h ^ 2 + 2) by ring, hh2]
  norm_num

/-- **Item (2): `σ_i` has order 8.**  If moreover `A` has a one-dimensional
    representation `φ` sending `σ ↦ ζ` (for `H_n(q)`, `n ≥ 2`, the trivial
    representation), then `σ` has order exactly 8: `σ⁸ = (σ⁴)² = 1`, and
    `φ(σ^k) = ζ^k ≠ 1` for `1 ≤ k ≤ 7`. -/
theorem hecke_generator_orderOf {A : Type*} [Ring A] [Algebra R A]
    (hζ : IsPrimitiveRoot ζ 8) (σ : A)
    (hσ : σ * σ = algebraMap R A (ζ - ζ⁻¹) * σ + 1)
    (φ : A →ₐ[R] R) (hφ : φ σ = ζ) : orderOf σ = 8 := by
  rw [orderOf_eq_iff (by norm_num)]
  refine ⟨?_, fun m hm hm0 hσm => ?_⟩
  · rw [show 8 = 4 * 2 from rfl, pow_mul, hecke_generator_pow_four hζ σ hσ]; norm_num
  · have := congrArg φ hσm
    rw [map_pow, hφ, map_one] at this
    exact zeta_pow_ne_one hζ m hm0 hm this

/-- **Wenzl `(2, ℓ)`-diagram condition on a row list.** A partition, written
    as its weakly decreasing list of row lengths `[λ₁, λ₂, …]`, is a
    `(2, ℓ)`-diagram when it has at most two rows and `λ₁ − λ₂ ≤ ℓ − 2`
    (a missing row counts as `0`). At `Q = q² = i`, a primitive `ℓ`-th root of
    unity with `ℓ = 4`, these are the shapes that survive the level-2 SU(2)
    truncation: `λ₁ − λ₂ ∈ {0, 1, 2}`, spins `j = (λ₁ − λ₂)/2 ∈ {0, ½, 1}`. -/
-- Ref: [wenzl1988] Def. 2.4 ((k, ℓ)-diagrams, here k = 2).
def IsTwoEllRows (ℓ : ℕ) (rows : List ℕ) : Prop :=
  rows.length ≤ 2 ∧ rows.getD 0 0 - rows.getD 1 0 ≤ ℓ - 2

instance (ℓ : ℕ) : DecidablePred (IsTwoEllRows ℓ) :=
  fun r => by unfold IsTwoEllRows; infer_instance

/-- The rows of a partition of `n`, longest first. -/
def rowsDesc {n : ℕ} (p : Nat.Partition n) : List ℕ := p.parts.sort (· ≥ ·)

/-- `p` is a Wenzl `(2, ℓ)`-diagram. -/
def IsTwoEllDiagram (ℓ : ℕ) {n : ℕ} (p : Nat.Partition n) : Prop :=
  IsTwoEllRows ℓ (rowsDesc p)

/-- **Three strands at `ℓ = 4`:** `(2,1)` survives; `(3)` (spin `3/2`, quantum
    dimension `[4]_q`) and `(1,1,1)` (three rows) are negligible. -/
theorem twoFour_rows_three :
    IsTwoEllRows 4 [2, 1] ∧ ¬ IsTwoEllRows 4 [3] ∧ ¬ IsTwoEllRows 4 [1, 1, 1] := by
  decide

/-- **Four strands at `ℓ = 4`:** `(2,2)` and `(3,1)` survive; `(4)`, `(2,1,1)`
    and `(1,1,1,1)` are negligible. -/
theorem twoFour_rows_four :
    IsTwoEllRows 4 [2, 2] ∧ IsTwoEllRows 4 [3, 1] ∧ ¬ IsTwoEllRows 4 [4] ∧
      ¬ IsTwoEllRows 4 [2, 1, 1] ∧ ¬ IsTwoEllRows 4 [1, 1, 1, 1] := by
  decide

/-- **Wenzl-annihilator target at `q = ζ` (level-2 SU(2) Verlinde truncation)**,
    as a **predicate** on a family of values indexed by the partitions of `n`
    (the Hecke characters `χ^λ` at `q = ζ`, or the weighted terms
    `y_λ(ζ) χ^λ(β; ζ)` of a Markov-trace decomposition): every value at a
    partition that is not a `(2, 4)`-diagram vanishes. Named (§3b), not
    asserted; a proof needs the Wenzl projector machinery not yet in Mathlib. -/
-- Ref: [wenzl1988] Def. 2.4; [jones1987] §5; [witten1989] §4.
def wenzlAnnihilatorHolds {n : ℕ} (chi_lambda_at_zeta : Nat.Partition n → R) : Prop :=
  ∀ p : Nat.Partition n, ¬ IsTwoEllDiagram 4 p → chi_lambda_at_zeta p = 0

/-- **The three level-2 witness identities together** (`prop:zeta8-witness-level2-su2`):
    1. `(ζ; ζ)_7 = 8`,
    2. `ζ^k ≠ 1` for `1 ≤ k ≤ 7` and every `R`-algebra element `σ` satisfying the
       Hecke relation `σ² = (ζ − ζ⁻¹)σ + 1` with a character `φ(σ) = ζ` (in particular
       `σ_i ∈ H_n(ζ)` for `n ≥ 2`) has multiplicative order `8`,
    3. `[4]_ζ = 0`. -/
-- Ref: [wenzl1988] §2; [washington1997] Ch. 2
theorem zeta8_witness [DecidableEq R] (hζ : IsPrimitiveRoot ζ 8) :
    qPoch ζ 7 = (8 : R) ∧
    ((∀ k : ℕ, 1 ≤ k → k ≤ 7 → ζ ^ k ≠ 1) ∧
      ∀ {A : Type} [Ring A] [Algebra R A] (σ : A),
        σ * σ = algebraMap R A (ζ - ζ⁻¹) * σ + 1 →
        ∀ (φ : A →ₐ[R] R), φ σ = ζ → orderOf σ = 8) ∧
    qInt ζ 4 = 0 :=
  ⟨qPoch_seven_eq_eight hζ,
    ⟨fun k h1 h7 => zeta_pow_ne_one hζ k h1 (by omega),
      fun σ hσ φ hφ => hecke_generator_orderOf hζ σ hσ φ hφ⟩,
    qInt_four_eq_zero hζ⟩

end QOU.BraidKnot.Zeta8Witness
