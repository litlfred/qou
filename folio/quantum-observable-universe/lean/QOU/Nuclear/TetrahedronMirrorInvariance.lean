import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic

/-!
# `QOU.Nuclear.TetrahedronMirrorInvariance` — left and right tetrahedra have the same planar value

Owner extension (2026-12-03): *"when you have the tetrahedron it can store chiral energy in higher
Q towers"*. Probe `computations/probes/chiral_holonomy/` (E4, 181 labelings checked). This file
proves, for **every** admissible labeling, that the planar tetrahedral network value (the quantum
`6j` symbol in the Kirillov–Reshetikhin / q-Racah form) is unchanged by the mirror `q ↦ q⁻¹`, and
records where handedness does enter: the framing twist.

## What is proved

1. `qint_inv` — the balanced quantum integer `[n]_q = Σ_{k<n} q^{n−1−2k}` satisfies
   `[n]_{q⁻¹} = [n]_q`. `qfact_inv` — so does `[n]_q!`.
2. `triSq_inv`, `racahSum_inv`, `sixjSq_inv` — the squared triangle coefficients, the q-Racah
   alternating sum, and the squared `6j` symbol `(Π Δ)² · S²` are each invariant under
   `q ↦ q⁻¹`, for every choice of the integer arguments. So a planar tetrahedron and its mirror
   image have the same value: **no chiral energy without framing**.
3. `twistRatio_mirror` — the framing twist ratio between the two channels of `V ⊗ V`, the
   eigenvalue ratio `q² / q⁻² = q⁴` of `Ř²` (balancing axiom), is inverted by the mirror. With
   `q ≠ 1` it is not mirror invariant (`twistRatio_ne_mirror` over an ordered field, `q > 1`).
   Handedness of a tetrahedron lives in its framing, not in its planar value.

## Scope

* The `6j` symbol is taken in its standard closed form (q-Racah formula, [kirillov-reshetikhin1989]);
  this file does not derive it from a ribbon category. The argument is that every factor is a
  ratio of products of `[n]_q`, all of which are mirror invariant.
* The arguments are the integer half-sums `(j₁ + j₂ + j₃)/2` etc.; admissibility is not needed for
  invariance and is not assumed.
* No energy scale and no numerical `q`. Base field generic (§7c), ordered only in item 3's strict
  statement.

Refs: [kirillov-reshetikhin1989] Representations of the algebra U_q(sl(2)), q-orthogonal
polynomials and invariants of links; [turaev2010] Quantum Invariants of Knots and 3-Manifolds.
-/

namespace QOU.Nuclear.TetrahedronMirrorInvariance

open Finset

variable {K : Type*} [Field K]

/-- Balanced quantum integer `[n]_q = Σ_{k<n} q^{n−1−2k}`. -/
def qint (q : K) (n : ℕ) : K := ∑ k ∈ range n, q ^ ((n : ℤ) - 1 - 2 * k)

theorem qint_inv (q : K) (n : ℕ) : qint q⁻¹ n = qint q n := by
  unfold qint
  rw [← Finset.sum_range_reflect (fun k : ℕ => q ^ ((n : ℤ) - 1 - 2 * k)) n]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k < n := Finset.mem_range.1 hk
  have hc : ((n - 1 - k : ℕ) : ℤ) = (n : ℤ) - 1 - k := by omega
  rw [inv_zpow', hc]
  congr 1
  ring

/-- `[n]_q! = Π_{k<n} [k+1]_q`. -/
def qfact (q : K) (n : ℕ) : K := ∏ k ∈ range n, qint q (k + 1)

theorem qfact_inv (q : K) (n : ℕ) : qfact q⁻¹ n = qfact q n := by
  simp [qfact, qint_inv]

/-- Squared triangle coefficient `Δ(a,b,c)² = [x]![y]![z]! / [t+1]!` in terms of the half-sums
`x = (a+b−c)/2`, `y = (a−b+c)/2`, `z = (−a+b+c)/2`, `t = (a+b+c)/2`. -/
def triSq (q : K) (x y z t : ℕ) : K := qfact q x * qfact q y * qfact q z / qfact q (t + 1)

theorem triSq_inv (q : K) (x y z t : ℕ) : triSq q⁻¹ x y z t = triSq q x y z t := by
  simp [triSq, qfact_inv]

/-- The q-Racah alternating sum over `z` from `lo` to `hi`, with the four triangle half-sums `a i`
and the three quadrilateral half-sums `b j`. -/
def racahSum (q : K) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ) : K :=
  ∑ z ∈ Icc lo hi, (-1 : K) ^ z * qfact q (z + 1) /
    ((∏ i, qfact q (z - a i)) * ∏ j, qfact q (b j - z))

theorem racahSum_inv (q : K) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ) :
    racahSum q⁻¹ a b lo hi = racahSum q a b lo hi := by
  simp [racahSum, qfact_inv]

/-- The squared quantum `6j` symbol: the squared product of the four triangle coefficients times
the square of the Racah sum. -/
def sixjSq (q : K) (t : Fin 4 → ℕ × ℕ × ℕ × ℕ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ) :
    K :=
  (∏ i, triSq q (t i).1 (t i).2.1 (t i).2.2.1 (t i).2.2.2) * racahSum q a b lo hi ^ 2

/-- **Mirror invariance of the planar tetrahedron.** For every labeling, the squared quantum `6j`
symbol is unchanged by `q ↦ q⁻¹`: left- and right-handed tetrahedra have the same planar value. -/
theorem sixjSq_inv (q : K) (t : Fin 4 → ℕ × ℕ × ℕ × ℕ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ)
    (lo hi : ℕ) : sixjSq q⁻¹ t a b lo hi = sixjSq q t a b lo hi := by
  simp [sixjSq, triSq_inv, racahSum_inv]

/-- The framing twist ratio between the symmetric and antisymmetric channels of `V ⊗ V`: the
eigenvalue ratio of `Ř²`, `q² / q⁻²`. -/
def twistRatio (q : K) : K := q ^ 2 / q⁻¹ ^ 2

theorem twistRatio_eq (q : K) (hq : q ≠ 0) : twistRatio q = q ^ 4 := by
  unfold twistRatio; field_simp

/-- The mirror inverts the framing twist ratio. -/
theorem twistRatio_mirror (q : K) (hq : q ≠ 0) : twistRatio q⁻¹ = (twistRatio q)⁻¹ := by
  rw [twistRatio_eq q hq, twistRatio_eq q⁻¹ (inv_ne_zero hq), inv_pow]

/-- With `q > 1` the framing twist is handed: it differs from its mirror. -/
theorem twistRatio_ne_mirror {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (q : F) (hq : 1 < q) : twistRatio q⁻¹ ≠ twistRatio q := by
  have hq0 : q ≠ 0 := by positivity
  rw [twistRatio_mirror q hq0, twistRatio_eq q hq0]
  intro h
  have h4 : 1 < q ^ 4 := one_lt_pow₀ hq (by norm_num)
  have hinv : (q ^ 4)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h4
  rw [h] at hinv
  linarith

end QOU.Nuclear.TetrahedronMirrorInvariance
