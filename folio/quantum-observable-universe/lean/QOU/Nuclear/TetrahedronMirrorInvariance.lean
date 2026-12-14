import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.RingTheory.Ideal.Nonunits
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
   `q ≠ 1` it is not mirror invariant (`twistRatio_ne_mirror` over an ordered commutative ring, `q > 1` a unit).
   Handedness of a tetrahedron lives in its framing, not in its planar value.

## Scope

* The `6j` symbol is taken in its standard closed form (q-Racah formula, [kirillov-reshetikhin1989]);
  this file does not derive it from a ribbon category. The argument is that every factor is a
  ratio of products of `[n]_q`, all of which are mirror invariant.
* The arguments are the integer half-sums `(j₁ + j₂ + j₃)/2` etc.; admissibility is not needed for
  invariance and is not assumed.
* No energy scale and no numerical `q`. Base ring generic (§7c: any commutative ring, `q` a unit), ordered only in item 3's strict
  statement.

Refs: [kirillov-reshetikhin1989] Representations of the algebra U_q(sl(2)), q-orthogonal
polynomials and invariants of links; [turaev2010] Quantum Invariants of Knots and 3-Manifolds.
-/

namespace QOU.Nuclear.TetrahedronMirrorInvariance

open Finset

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- Balanced quantum integer `[n]_q = Σ_{k<n} q^{n−1−2k}`, for a unit `q : Kˣ`. -/
def qint (q : Kˣ) (n : ℕ) : K := ∑ k ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : Kˣ) : K)

theorem qint_inv (q : Kˣ) (n : ℕ) : qint q⁻¹ n = qint q n := by
  unfold qint
  rw [← Finset.sum_range_reflect (fun k : ℕ => ((q ^ ((n : ℤ) - 1 - 2 * k) : Kˣ) : K)) n]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k < n := Finset.mem_range.1 hk
  have hc : ((n - 1 - k : ℕ) : ℤ) = (n : ℤ) - 1 - k := by omega
  rw [inv_zpow', hc]
  congr 2
  ring

/-- `[n]_q! = Π_{k<n} [k+1]_q`. -/
def qfact (q : Kˣ) (n : ℕ) : K := ∏ k ∈ range n, qint q (k + 1)

theorem qfact_inv (q : Kˣ) (n : ℕ) : qfact q⁻¹ n = qfact q n := by
  simp [qfact, qint_inv]

/-- Squared triangle coefficient `Δ(a,b,c)² = [x]![y]![z]! / [t+1]!` in terms of the half-sums
`x = (a+b−c)/2`, `y = (a−b+c)/2`, `z = (−a+b+c)/2`, `t = (a+b+c)/2`
(division as `Ring.inverse`). -/
noncomputable def triSq (q : Kˣ) (x y z t : ℕ) : K :=
  qfact q x * qfact q y * qfact q z * inv (qfact q (t + 1))

theorem triSq_inv (q : Kˣ) (x y z t : ℕ) : triSq q⁻¹ x y z t = triSq q x y z t := by
  simp [triSq, qfact_inv]

/-- The q-Racah alternating sum over `z` from `lo` to `hi`, with the four triangle half-sums `a i`
and the three quadrilateral half-sums `b j`. -/
noncomputable def racahSum (q : Kˣ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ) : K :=
  ∑ z ∈ Icc lo hi, (-1 : K) ^ z * qfact q (z + 1) *
    inv ((∏ i, qfact q (z - a i)) * ∏ j, qfact q (b j - z))

theorem racahSum_inv (q : Kˣ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ) :
    racahSum q⁻¹ a b lo hi = racahSum q a b lo hi := by
  simp [racahSum, qfact_inv]

/-- The squared quantum `6j` symbol: the squared product of the four triangle coefficients times
the square of the Racah sum. -/
noncomputable def sixjSq (q : Kˣ) (t : Fin 4 → ℕ × ℕ × ℕ × ℕ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ)
    (lo hi : ℕ) : K :=
  (∏ i, triSq q (t i).1 (t i).2.1 (t i).2.2.1 (t i).2.2.2) * racahSum q a b lo hi ^ 2

/-- **Mirror invariance of the planar tetrahedron.** For every labeling, the squared quantum `6j`
symbol is unchanged by `q ↦ q⁻¹`: left- and right-handed tetrahedra have the same planar value. -/
theorem sixjSq_inv (q : Kˣ) (t : Fin 4 → ℕ × ℕ × ℕ × ℕ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ)
    (lo hi : ℕ) : sixjSq q⁻¹ t a b lo hi = sixjSq q t a b lo hi := by
  simp [sixjSq, triSq_inv, racahSum_inv]

/-- The framing twist ratio between the symmetric and antisymmetric channels of `V ⊗ V`: the
eigenvalue ratio of `Ř²`, `q² / q⁻²`. -/
def twistRatio (q : Kˣ) : K := ((q ^ 2 / q⁻¹ ^ 2 : Kˣ) : K)

theorem twistRatio_eq (q : Kˣ) : twistRatio q = (q : K) ^ 4 := by
  unfold twistRatio
  rw [show q ^ 2 / q⁻¹ ^ 2 = q ^ 4 by rw [inv_pow, div_inv_eq_mul, ← pow_add], Units.val_pow_eq_pow_val]

/-- The mirror inverts the framing twist ratio. -/
theorem twistRatio_mirror (q : Kˣ) : twistRatio q⁻¹ = inv (twistRatio q) := by
  rw [twistRatio_eq, twistRatio_eq, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val,
    Ring.inverse_unit, inv_pow]

/-- With `q > 1` the framing twist is handed: it differs from its mirror. -/
theorem twistRatio_ne_mirror {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (q : Fˣ) (hq : 1 < (q : F)) : twistRatio q⁻¹ ≠ twistRatio q := by
  rw [twistRatio_mirror, twistRatio_eq]
  intro h
  have h4 : 1 < (q : F) ^ 4 := one_lt_pow₀ hq (by norm_num)
  have e : (q : F) ^ 4 * inv ((q : F) ^ 4) = 1 :=
    Ring.mul_inverse_cancel _ ((Units.isUnit q).pow 4)
  rw [h] at e
  nlinarith

/-- **Package for `prop:tetrahedron-mirror-invariance`.** Over a commutative ring `K` with `q` a
unit: (1) `[n]_{q⁻¹} = [n]_q` and `[n]_{q⁻¹}! = [n]_q!` (`qint_inv`, `qfact_inv`); (2) the squared
triangle coefficients, the q-Racah sum and the squared `6j` symbol are mirror invariant
(`triSq_inv`, `racahSum_inv`, `sixjSq_inv`); (3) the twist ratio is `q⁴` (`twistRatio_eq`), is
inverted by the mirror (`twistRatio_mirror`), and over an ordered ring `F` with `q > 1` differs
from its mirror (`twistRatio_ne_mirror`). -/
theorem tetrahedron_mirror_invariance_package (F : Type*) [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (q : Kˣ) :
    (∀ n : ℕ, qint q⁻¹ n = qint q n) ∧ (∀ n : ℕ, qfact q⁻¹ n = qfact q n) ∧
    (∀ x y z t : ℕ, triSq q⁻¹ x y z t = triSq q x y z t) ∧
    (∀ (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ),
      racahSum q⁻¹ a b lo hi = racahSum q a b lo hi) ∧
    (∀ (t : Fin 4 → ℕ × ℕ × ℕ × ℕ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ),
      sixjSq q⁻¹ t a b lo hi = sixjSq q t a b lo hi) ∧
    twistRatio q = (q : K) ^ 4 ∧ twistRatio q⁻¹ = inv (twistRatio q) ∧
    (∀ p : Fˣ, 1 < (p : F) → twistRatio p⁻¹ ≠ twistRatio p) :=
  ⟨qint_inv q, qfact_inv q, triSq_inv q, racahSum_inv q, sixjSq_inv q, twistRatio_eq q,
    twistRatio_mirror q, fun p hp => twistRatio_ne_mirror p hp⟩

end QOU.Nuclear.TetrahedronMirrorInvariance
