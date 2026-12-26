/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith

/-!
# The hop and the double-occupancy cost of a nucleon network

Everything is over a commutative ring and no measured value appears.

* **Hop.** The twelve nearest neighbours of a face-centred cubic site form a spherical 2-design. So the
  quadratic part of the nearest-neighbour hopping form is isotropic (`fcc_second_moment`), and asking it to be
  the free kinetic form fixes the hop up to cancelling a factor `4` (`hop_of_free_kinetic`): `4 m d² t = ħ²`.
* **On-site cost.** `core3 A S T` is three times the colour-spin contact energy of `3A` quarks in one orbital,
  minus that of `A` separate nucleons, for spin and isospin Casimirs `S`, `T`. On the antisymmetric spin-isospin
  states of `A` nucleons, where `2(S + T) = A(4 - A)`, it is a sum over pairs, one constant for each of the two
  pair channels (`core3_pairwise`). So a two-channel double-occupancy cost describes every occupation, with no
  separate three-body or four-body term.
* **Exchange.** For two sites, eliminating the doubly occupied state gives `E (E - U) = 4 t²`
  (`two_site_secular`).

* **Little spreading.** At one nucleon per site on average, empty sites are no more numerous than pairs sharing a
  site (`card_empty_le_pairs`), so each empty site can be charged half a cost. With `exchange_block_nonneg` this
  is the algebraic core of the bound on the hopping energy in
  `docs/audits/2026-12-23-hop-size-and-on-site-cost.md`; the operator-norm step is on paper there.

The colour-spin eigenvalue is the one of `TwelveQuarkWignerPauliBinding.cmiEigenvalue`, cleared of its
denominator `3`. That the contact energy is the only cost of putting nucleons on one site is a premise, not a
result of this file.
-/

set_option autoImplicit false

namespace QOU.Nuclear.OnSiteCost

variable {R : Type*} [CommRing R]

/-! ### The hop -/

/-- Sum of `(k · δ)²` over the twelve FCC neighbours `δ`, in units where the cube half-edge is `b`
(so the neighbour distance satisfies `d² = 2 b²`). -/
def fccSecondMoment (b x y z : R) : R :=
  2 * ((b * (x + y)) ^ 2 + (b * (x - y)) ^ 2 + (b * (x + z)) ^ 2 + (b * (x - z)) ^ 2
    + (b * (y + z)) ^ 2 + (b * (y - z)) ^ 2)

/-- The second moment is isotropic: `Σ_δ (k · δ)² = 4 d² |k|²`. -/
theorem fcc_second_moment {b d : R} (hd : d ^ 2 = 2 * b ^ 2) (x y z : R) :
    fccSecondMoment b x y z = 4 * d ^ 2 * (x ^ 2 + y ^ 2 + z ^ 2) := by
  unfold fccSecondMoment
  linear_combination (-4 * (x ^ 2 + y ^ 2 + z ^ 2)) * hd

/-- **The hop is fixed by the free kinetic form.** The hopping energy `t Σ_δ (1 - cos (k·δ))` has quadratic part
`(t/2) Σ_δ (k·δ)²`. If it equals `ħ²|k|²/(2m)` for every `k` (cleared: `m t Σ_δ (k·δ)² = ħ² |k|²`), then
`4 m d² t = ħ²`. -/
theorem hop_of_free_kinetic {b d m t hbar : R} (hd : d ^ 2 = 2 * b ^ 2)
    (h : ∀ x y z : R, m * t * fccSecondMoment b x y z = hbar ^ 2 * (x ^ 2 + y ^ 2 + z ^ 2)) :
    4 * m * d ^ 2 * t = hbar ^ 2 := by
  have h1 := h 1 0 0
  rw [fcc_second_moment hd] at h1
  linear_combination h1

/-- Conversely that value of the hop gives the free form in every direction. -/
theorem free_kinetic_of_hop {b d m t hbar : R} (hd : d ^ 2 = 2 * b ^ 2)
    (h : 4 * m * d ^ 2 * t = hbar ^ 2) (x y z : R) :
    m * t * fccSecondMoment b x y z = hbar ^ 2 * (x ^ 2 + y ^ 2 + z ^ 2) := by
  rw [fcc_second_moment hd]
  linear_combination (x ^ 2 + y ^ 2 + z ^ 2) * h

/-! ### The on-site cost -/

/-- Three times the colour-spin eigenvalue `n(n-5) - 2κ + (4/3) S + 4 T`. -/
def cmi3 (n κ S T : R) : R := 3 * n * (n - 5) - 6 * κ + 4 * S + 12 * T

/-- Three times the on-site cost of `A` nucleons: `3A` quarks of content sum `κ`, minus `A` separate nucleons
(each has colour-spin eigenvalue `-8`). -/
def core3 (A κ S T : R) : R := cmi3 (3 * A) κ S T + 24 * A

/-- One nucleon costs nothing; a nucleon and its spin-isospin 3/2 excitation differ by `16`. -/
theorem core3_one (s : R) (hs : 4 * s = 3) :
    core3 1 3 s s = 0 ∧ cmi3 3 3 (5 * s) (5 * s) - cmi3 3 3 s s = 3 * 16 := by
  constructor
  · unfold core3 cmi3; linear_combination 4 * hs
  · unfold cmi3; linear_combination 16 * hs

/-- The two pair channels: `3 U₁₀ = 56` for `(S, T) = (1, 0)` and `3 U₀₁ = 72` for `(0, 1)`. -/
theorem core3_two : core3 (2 : R) 3 2 0 = 56 ∧ core3 (2 : R) 3 0 2 = 72 := by
  constructor <;> unfold core3 cmi3 <;> ring

/-- **The on-site cost is a sum over pairs.** `κ` is the content sum of `[3^A]` (`2κ = 6A - 3A(A-1)`),
`2(S + T) = A(4 - A)` holds on the antisymmetric spin-isospin states, and `p`, `r` are the numbers of `(1,0)` and
`(0,1)` pairs, `4p = A(A-1) + (S-T)`, `4r = A(A-1) - (S-T)`. Then `core3 = 56 p + 72 r`. -/
theorem core3_pairwise {A κ S T p r : R} (hκ : 2 * κ = 6 * A - 3 * A * (A - 1))
    (hST : 2 * (S + T) = A * (4 - A)) (hp : 4 * p = A * (A - 1) + (S - T))
    (hr : 4 * r = A * (A - 1) - (S - T)) :
    core3 A κ S T = 56 * p + 72 * r := by
  unfold core3 cmi3
  linear_combination -3 * hκ + 4 * hST - 14 * hp - 18 * hr

/-- The cost for three and four nucleons on one site, in thirds: `192 = 3·64` and `384 = 3·128`. -/
theorem core3_three_four (s : R) (hs : 4 * s = 3) :
    core3 (3 : R) 0 s s = 192 ∧ core3 (4 : R) (-6) 0 0 = 384 := by
  constructor
  · unfold core3 cmi3; linear_combination 4 * hs
  · unfold core3 cmi3; ring

/-! ### Exchange for two sites -/

/-- **Two-site secular equation.** With `u` the singly occupied antisymmetric state, `v` the doubly occupied one,
hopping amplitude `s` between them (`s² = 4 t²`) and cost `U`, an eigenvector satisfies `E (E - U) u = 4 t² u`. -/
theorem two_site_secular {E U s t u v : R} (hs : s ^ 2 = 4 * t ^ 2)
    (h1 : E * u = s * v) (h2 : E * v = s * u + U * v) :
    E * (E - U) * u = 4 * t ^ 2 * u := by
  linear_combination (E - U) * h1 + s * h2 + u * hs

/-! ### Why a large cost keeps one nucleon on each site -/

/-- If the mean occupation is one, the empty sites are at most as many as the pairs sharing a site. -/
theorem card_empty_le_pairs {ι : Type*} (s : Finset ι) (n : ι → ℕ) (h : ∑ x ∈ s, n x = s.card) :
    (s.filter (fun x => n x = 0)).card ≤ ∑ x ∈ s, (n x).choose 2 := by
  have key : ∀ k : ℕ, k + (if k = 0 then 1 else 0) ≤ 1 + k.choose 2 := by
    intro k
    rcases k with _ | _ | k
    · simp
    · simp
    · have h1 : (k + 1 + 1).choose 2 = (k + 1).choose 1 + (k + 1).choose 2 := Nat.choose_succ_succ _ _
      rw [Nat.choose_one_right] at h1
      simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, if_false]
      omega
  have hsum := Finset.sum_le_sum (fun x (_ : x ∈ s) => key (n x))
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, h] at hsum
  have hc : (s.filter (fun x => n x = 0)).card = ∑ x ∈ s, if n x = 0 then 1 else 0 := by
    rw [Finset.card_eq_sum_ones, Finset.sum_filter]
  rw [hc]
  simp only [Finset.sum_const, smul_eq_mul, mul_one] at hsum
  omega

/-- The two-site block with cost `W` on the doubly occupied state `v` lies above `-4t²/W`, cleared of the
denominator: `W (W v² - 4 t u v) + 4 t² u² ≥ 0`. -/
theorem exchange_block_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (W t u v : K) : 0 ≤ W * (W * v ^ 2 - 4 * t * u * v) + 4 * t ^ 2 * u ^ 2 := by
  have h : W * (W * v ^ 2 - 4 * t * u * v) + 4 * t ^ 2 * u ^ 2 = (W * v - 2 * t * u) ^ 2 := by ring
  rw [h]; exact sq_nonneg _

end QOU.Nuclear.OnSiteCost
