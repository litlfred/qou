import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Mass.sl2_period_conserved_quantity — first integral of the depth-2 recurrence

The depth-`2` (`det B = 1`) prolongation recurrence
`a (n+2) = τ · a (n+1) − a n`
([`prop:sl2-prolongation-recurrence`](#prop:sl2-prolongation-recurrence)) admits a
**conserved first integral**

  `H_n(a, τ) := a (n+1)² − τ · a (n+1) · a n + a n²`,    `H_{n+1} = H_n`,

the discrete "energy" of the Lucas/Chebyshev recurrence (the cup-product
symplectic form evaluated on consecutive periods). Its existence is the
structural obstruction that **forks** the depth-`2` hypothesis from the true
prolonged period: a sequence whose ratio `a (n+1) / a n` grows without bound has
`H_n → ∞`, so it conserves no first integral and therefore satisfies *no* depth-`2`
(`det = 1`) recurrence. The residue-sum period
`a_D^(n) = Σ_λ dim_q` ([`prop:sw-period-residue-sum`](#prop:sw-period-residue-sum))
grows factorially, so the depth-`2` `τ` is only the `n ≤ 4` germ — not the period.

The first integral itself is a **ring identity** (proved here, generic and
sorry-free); the growth obstruction is its archimedean reading.

LaTeX label: `prop:sl2-period-conserved-quantity`.

## References

- [leitner2026] §mass-theory/sl2-period-conserved-quantity

**Ground ring**: generic `[CommRing R]` (the conserved quantity is a polynomial
identity in the sequence and `τ`). See `GroundRingAnnotations.lean`.
-/

namespace QOU.Mass

variable {R : Type*} [CommRing R]

/-- The depth-`2` first integral `H_n = a (n+1)² − τ · a (n+1) · a n + a n²`,
the discrete energy of the Lucas/Chebyshev recurrence. -/
def sl2Invariant (a : ℕ → R) (τ : R) (n : ℕ) : R :=
  a (n + 1) ^ 2 - τ * a (n + 1) * a n + a n ^ 2

/-- **First integral, single step.** If `a` satisfies the depth-`2` recurrence
`a (n+2) = τ · a (n+1) − a n`, the invariant is unchanged: `H_{n+1} = H_n`.
Pure consequence of substituting the recurrence and expanding (`ring`). -/
-- Ref: [leitner2026] §mass-theory/sl2-period-conserved-quantity
theorem sl2Invariant_succ (a : ℕ → R) (τ : R)
    (hrec : ∀ n, a (n + 2) = τ * a (n + 1) - a n) (n : ℕ) :
    sl2Invariant a τ (n + 1) = sl2Invariant a τ n := by
  have h : a (n + 1 + 1) = τ * a (n + 1) - a n := hrec n
  unfold sl2Invariant
  rw [h]
  ring

/-- **Conserved first integral.** The invariant is constant along the whole
orbit of the depth-`2` recurrence: `H_n = H_0` for every `n`. (Induction on `n`,
each step discharged by `sl2Invariant_succ`.) -/
-- Ref: [leitner2026] §mass-theory/sl2-period-conserved-quantity
theorem sl2Invariant_eq_zeroth (a : ℕ → R) (τ : R)
    (hrec : ∀ n, a (n + 2) = τ * a (n + 1) - a n) (n : ℕ) :
    sl2Invariant a τ n = sl2Invariant a τ 0 := by
  induction n with
  | zero => rfl
  | succ k ih => rw [sl2Invariant_succ a τ hrec k, ih]

/-- **Conic factorisation along characteristic roots.**
    Whenever `r₁ + r₂ = τ` and `r₁ · r₂ = 1` (the two roots of `x² − τ x + 1 = 0`,
    such as `e^{±θ}` when `τ = 2 cosh θ`), the conserved invariant factors as
    `(a_{n+1} − r₁ a_n)(a_{n+1} − r₂ a_n) = H_0`, driving the ratio `a_{n+1}/a_n`
    toward one of the characteristic roots as `|a_n|` grows. -/
theorem sl2Invariant_root_factorization (a : ℕ → R) (τ r₁ r₂ : R)
    (hsum : r₁ + r₂ = τ) (hprod : r₁ * r₂ = 1)
    (hrec : ∀ n, a (n + 2) = τ * a (n + 1) - a n) (n : ℕ) :
    (a (n + 1) - r₁ * a n) * (a (n + 1) - r₂ * a n) = sl2Invariant a τ 0 := by
  rw [← sl2Invariant_eq_zeroth a τ hrec n]
  unfold sl2Invariant
  calc
    (a (n + 1) - r₁ * a n) * (a (n + 1) - r₂ * a n)
        = a (n + 1) ^ 2 - (r₁ + r₂) * a (n + 1) * a n + (r₁ * r₂) * a n ^ 2 := by ring
    _ = a (n + 1) ^ 2 - τ * a (n + 1) * a n + 1 * a n ^ 2 := by rw [hsum, hprod]
    _ = a (n + 1) ^ 2 - τ * a (n + 1) * a n + a n ^ 2 := by ring

section OrderedGrowth

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- Two-step geometric envelope `max |a_n| |a_{n+1}| ≤ max |a_0| |a_1| · (|τ| + 1)^n`
    for any depth-2 recurrence `a_{n+2} = τ a_{n+1} − a_n` over an ordered ring. -/
theorem sl2_pair_geometric_bound (a : ℕ → S) (τ : S)
    (hrec : ∀ n, a (n + 2) = τ * a (n + 1) - a n) (n : ℕ) :
    max |a n| |a (n + 1)| ≤ max |a 0| |a 1| * (|τ| + 1) ^ n := by
  set C := max |a 0| |a 1|
  set r := |τ| + 1
  have hC : 0 ≤ C := le_trans (abs_nonneg (a 0)) (le_max_left _ _)
  have hτ : 0 ≤ |τ| := abs_nonneg τ
  have hr1 : (1 : S) ≤ r := by dsimp [r]; linarith
  have hr0 : 0 ≤ r := by linarith
  induction n with
  | zero =>
    simp [C]
  | succ k ih =>
    have hak : |a k| ≤ C * r ^ k := le_trans (le_max_left _ _) ih
    have hak1 : |a (k + 1)| ≤ C * r ^ k := le_trans (le_max_right _ _) ih
    have hpow : 0 ≤ r ^ k := pow_nonneg hr0 k
    have hCr : 0 ≤ C * r ^ k := mul_nonneg hC hpow
    apply max_le
    · calc
        |a (k + 1)| ≤ C * r ^ k := hak1
        _ = (C * r ^ k) * 1 := by ring
        _ ≤ (C * r ^ k) * r := mul_le_mul_of_nonneg_left hr1 hCr
        _ = C * r ^ (k + 1) := by rw [pow_succ]; ring
    · have hstep : |a (k + 2)| ≤ |τ| * |a (k + 1)| + |a k| := by
        rw [hrec k]
        calc
          |τ * a (k + 1) - a k| ≤ |τ * a (k + 1)| + |a k| := abs_sub _ _
          _ = |τ| * |a (k + 1)| + |a k| := by rw [abs_mul]
      calc
        |a (k + 2)| ≤ |τ| * |a (k + 1)| + |a k| := hstep
        _ ≤ |τ| * (C * r ^ k) + C * r ^ k :=
            add_le_add (mul_le_mul_of_nonneg_left hak1 hτ) hak
        _ = (C * r ^ k) * r := by dsimp [r]; ring
        _ = C * r ^ (k + 1) := by rw [pow_succ]; ring

/-- **Geometric growth bound for depth-2 orbits.**
    Every orbit of `a_{n+2} = τ a_{n+1} − a_n` satisfies
    `|a_n| ≤ max |a_0| |a_1| · (|τ| + 1)^n`. -/
theorem sl2_geometric_growth_bound (a : ℕ → S) (τ : S)
    (hrec : ∀ n, a (n + 2) = τ * a (n + 1) - a n) (n : ℕ) :
    |a n| ≤ max |a 0| |a 1| * (|τ| + 1) ^ n :=
  le_trans (le_max_left _ _) (sl2_pair_geometric_bound a τ hrec n)

/-- **Fork obstruction: super-geometric sequences satisfy no depth-2 recurrence.**
    If `a` outgrows every geometric envelope `C · r^n` (`C ≥ 0`, `r ≥ 1`) — in
    particular if `a` grows factorially — then no fixed `τ` satisfies
    `∀ n, a_{n+2} = τ a_{n+1} − a_n`. -/
theorem no_sl2_recurrence_of_supergeometric (a : ℕ → S)
    (hsuper : ∀ (C r : S), 0 ≤ C → 1 ≤ r → ∃ n, C * r ^ n < |a n|) :
    ¬ ∃ τ : S, ∀ n, a (n + 2) = τ * a (n + 1) - a n := by
  rintro ⟨τ, hrec⟩
  have hC : 0 ≤ max |a 0| |a 1| := le_trans (abs_nonneg (a 0)) (le_max_left _ _)
  have hr : (1 : S) ≤ |τ| + 1 := by
    have := abs_nonneg τ
    linarith
  obtain ⟨n, hn⟩ := hsuper (max |a 0| |a 1|) (|τ| + 1) hC hr
  have hle := sl2_geometric_growth_bound a τ hrec n
  exact not_lt_of_ge hle hn

end OrderedGrowth

end QOU.Mass
