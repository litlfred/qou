import BraidKnotOctonion.CupCapTrace
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Combinatorics.Enumerative.DoubleCounting
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Four bond choices compared with the share of a bond on closed strands

`BraidKnotOctonion/CupCapTrace.lean` proves that one bond in a group of `2(m + 1)` two-state strands
closed to the vacuum has a share `s` with `2(2m + 1) s = m + 2`, whatever `q` is; this is `1/2` for
the four strands of a tetrahedron. Here four other rules are compared with it.

* Projector trace, `(q² + 1)² s = q²`: `projector_ne_closed`, never the closed share, for any group
  and any `q`. `channel_probability_free`: symmetry of two open strands does not fix the number.
* Both ends, `u = s_a + s_b`: `both_ends_sum_iff`, the same as counting energy once per occupied
  port. `closed_ge_both_ends`, `both_ends_of_saturated`: on a bulk bond with closed share `1/2` the
  rule holds exactly when the port budget is full, and then it follows.
  `budget_allows_any_factor`: the budget alone does not give the factor two.
* Uncapped Markov power: `uncapped_not_both`, no `q` gives `1/2` both on one tetrahedron and in the
  bulk. `product_of_local_powers`: the rule counts every triangle once, not once for each edge.
* Half-twist share, `s_k (h⁴ + 1) = h^(6 - k)` with `q = h²`: `halfTwist_bulk_iff`,
  `halfTwist_one_cell_iff`, it is `1/2` on a bulk edge, or on the edge of one tetrahedron, only at
  `q = 1`. `halfTwist_factor_forced`: given its two end values and one positive factor for each cell,
  the factor is `h⁻¹`.

What is not derived: which group of strands a bond is read on, and by which trace. No measured value
enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondChoicesClosedReading

open Finset

section Free

variable {R : Type*} [CommRing R]

/-- **The channel probability is free.** The symmetric endomorphisms of two open strands are spanned
by the identity `(1, 0)` and the projector `(0, 1)`. For every `s` there is exactly one linear
functional that is `1` on the identity and `s` on the projector. -/
theorem channel_probability_free (s : R) :
    ∃! φ : R × R →ₗ[R] R, φ (1, 0) = 1 ∧ φ (0, 1) = s := by
  refine ⟨LinearMap.fst R R R + s • LinearMap.snd R R R, by simp, ?_⟩
  rintro ψ ⟨h1, h2⟩
  ext
  · simp [h1]
  · simp [h2]

/-- With the Markov step `d · τ(e) = 1` and `e = d · P`, the projector has `d² · τ(P) = 1`: the trace
of a strand closed on its own fixes the number. -/
theorem projector_of_markov {d te tp : R} (hm : d * te = 1) (he : te = d * tp) :
    d ^ 2 * tp = 1 := by
  linear_combination hm - d * he

/-- **Both ends means one unit of energy for each occupied port.** `I` is the set of pairs
(nucleon, bond) with the nucleon on the bond, and `s` the occupancy of that port. If each bond has
the share `u` that is the sum over its ends, the total over bonds is the total over nucleons. -/
theorem both_ends_sum {V E : Type*} [Fintype V] [Fintype E] (s : V → E → R) (u : E → R)
    (h : ∀ e, u e = ∑ v, s v e) : ∑ e, u e = ∑ v, ∑ e, s v e := by
  rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun e _ => h e

/-- The converse: if the two totals agree for every choice of the weights of the bonds, each bond
carries the sum of its ends. -/
theorem both_ends_sum_iff {V E : Type*} [Fintype V] [Fintype E] [DecidableEq E]
    (s : V → E → R) (u : E → R) :
    (∀ w : E → R, ∑ e, w e * u e = ∑ v, ∑ e, w e * s v e) ↔ ∀ e, u e = ∑ v, s v e := by
  constructor
  · intro h e
    have := h (Pi.single e 1)
    rw [Finset.sum_comm] at this
    simpa [Pi.single_apply, ← Finset.mul_sum] using this
  · intro h w
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun e _ => by rw [h e, Finset.mul_sum]

/-- **The port budget does not give the factor two**: with occupancy `s` at each port and the
budget `12 s = 3` full, a bond energy `c s` meets the same budget for every `c`, and its total over
the twelve bonds is `3 c`. -/
theorem budget_allows_any_factor {s : R} (hb : 12 * s = 3) (c : R) : 12 * (c * s) = 3 * c := by
  linear_combination c * hb

/-- **The uncapped rule counts a triangle once.** If each edge `e` lies in `k e` triangles and carries
`z ^ k e`, the product over the edges is `z ^ (3 t)`, where `t` is the number of triangles. The
uncapped rule has the product `z ^ t`. -/
theorem product_of_local_powers {E T : Type*} [Fintype E] [Fintype T] (r : E → T → Prop)
    [∀ e t, Decidable (r e t)] (h3 : ∀ t, #{e | r e t} = 3) (z : R) :
    ∏ e, z ^ #{t | r e t} = z ^ (3 * Fintype.card T) := by
  rw [Finset.prod_pow_eq_pow_sum]
  congr 1
  have := Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow (s := univ) (t := univ) r
  simp only [Finset.bipartiteAbove, Finset.bipartiteBelow] at this
  rw [this]
  simp [h3, mul_comm]

end Free

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The projector share is at most one quarter. -/
theorem projector_le_quarter {q s : K} (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) : 4 * s ≤ 1 := by
  have hpos : (0 : K) < (q ^ 2 + 1) ^ 2 := by positivity
  refine le_of_mul_le_mul_left ?_ hpos
  have := sq_nonneg (q ^ 2 - 1)
  nlinarith

/-- **The projector trace is never the closed share**, for any size of the group and any `q`. -/
theorem projector_ne_closed {q s t : K} {m : ℕ} (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2)
    (ht : 2 * (2 * (m : K) + 1) * t = m + 2) : s < t := by
  have h1 := projector_le_quarter hs
  have hm : (0 : K) ≤ m := Nat.cast_nonneg m
  by_contra hn
  have h2 : 4 * t ≤ 1 := by linarith [not_lt.mp hn]
  nlinarith [mul_le_mul_of_nonneg_left h2 (by linarith : (0 : K) ≤ 2 * m + 1)]

/-- **A bond with closed share one half carries at least its two ends**, when each end keeps the port
budget of three over twelve bonds. -/
theorem closed_ge_both_ends {a b u : K} (ha : 12 * a ≤ 3) (hb : 12 * b ≤ 3) (hu : 2 * u = 1) :
    a + b ≤ u := by linarith

/-- **Both ends follows from a full port budget**: on a bulk bond with closed share one half the rule
`u = a + b` holds exactly when both budgets are full. -/
theorem both_ends_of_saturated {a b u : K} (ha : 12 * a ≤ 3) (hb : 12 * b ≤ 3) (hu : 2 * u = 1) :
    u = a + b ↔ 12 * a = 3 ∧ 12 * b = 3 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨h1, h2⟩; linarith

/-- With the projector trace at both ends, the rule gives the closed share one half exactly at
`q² = 1`. -/
theorem both_ends_projector_iff {q s u : K} (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) (hu : 2 * u = 1) :
    u = s + s ↔ q ^ 2 = 1 := by
  have key : (q ^ 2 + 1) ^ 2 * (1 - 4 * s) = (q ^ 2 - 1) ^ 2 := by linear_combination (-4) * hs
  have hpos : (q ^ 2 + 1) ^ 2 ≠ 0 := by positivity
  constructor
  · intro h
    have h0 : (q ^ 2 - 1) ^ 2 = 0 := by rw [← key]; linear_combination (q ^ 2 + 1) ^ 2 * (2 * h - hu)
    exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h0)
  · intro h
    have h0 : (q ^ 2 + 1) ^ 2 * (1 - 4 * s) = 0 := by rw [key, h]; ring
    have := (mul_eq_zero.mp h0).resolve_left hpos
    linarith

open BraidKnotOctonion.CupCapTrace in
/-- Every nearest-neighbour edge of the face-centred cubic lattice lies in exactly four triangles, so
the bulk has four triangles for every three edges. -/
theorem fcc_edge_in_four_triangles :
    ∀ v ∈ fccNN, #{w ∈ fccNN | w - v ∈ fccNN} = 4 := by
  decide +kernel

/-- **The uncapped Markov power gives one half on a single tetrahedron and in the bulk for no `q`.**
One tetrahedron has four triangles on six edges, `s³ = z²`; the bulk has four triangles for every
three edges, `t³ = z⁴`. -/
theorem uncapped_not_both {z s t : K} (hs : s ^ 3 = z ^ 2) (ht : t ^ 3 = z ^ 4) (h1 : 2 * s = 1)
    (h2 : 2 * t = 1) : False := by
  have a : 8 * z ^ 2 = 1 := by
    have : (2 * s) ^ 3 = 1 := by rw [h1, one_pow]
    linear_combination this - 8 * hs
  have b : 8 * z ^ 4 = 1 := by
    have : (2 * t) ^ 3 = 1 := by rw [h2, one_pow]
    linear_combination this - 8 * ht
  have c : (1 : K) * 8 = 1 := by linear_combination (8 * z ^ 2 + 1) * a - 8 * b
  linarith

/-- **The half-twist share on a bulk edge** (four cells around it) is one half exactly at `q = 1`. -/
theorem halfTwist_bulk_iff {h s : K} (h0 : 0 < h) (hs : s * (h ^ 4 + 1) = h ^ 2) :
    2 * s = 1 ↔ h = 1 := by
  have key : (1 - 2 * s) * (h ^ 4 + 1) = (h ^ 2 - 1) ^ 2 := by linear_combination (-2) * hs
  have hpos : h ^ 4 + 1 ≠ 0 := by positivity
  constructor
  · intro h1
    have e : (h ^ 2 - 1) ^ 2 = 0 := by rw [← key, h1, sub_self, zero_mul]
    have e2 : (h - 1) * (h + 1) = 0 := by
      have := pow_eq_zero_iff two_ne_zero |>.mp e
      linear_combination this
    exact sub_eq_zero.mp ((mul_eq_zero.mp e2).resolve_right (by positivity))
  · rintro rfl
    have := (mul_eq_zero.mp (key.trans (by ring : ((1 : K) ^ 2 - 1) ^ 2 = 0))).resolve_right hpos
    linarith

/-- **The half-twist share on the edge of one tetrahedron** is one half exactly at `q = 1`. -/
theorem halfTwist_one_cell_iff {h s : K} (h0 : 0 < h) (hs : s * (h ^ 4 + 1) = h ^ 5) :
    2 * s = 1 ↔ h = 1 := by
  have key : (2 * s - 1) * (h ^ 4 + 1) = (h - 1) * (2 * h ^ 4 + h ^ 3 + h ^ 2 + h + 1) := by
    linear_combination 2 * hs
  have hp : h ^ 4 + 1 ≠ 0 := by positivity
  have hp' : 2 * h ^ 4 + h ^ 3 + h ^ 2 + h + 1 ≠ 0 := by positivity
  constructor
  · intro h1
    have e := key.symm
    rw [h1, sub_self, zero_mul] at e
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hp')
  · rintro rfl
    have e := key
    rw [sub_self, zero_mul] at e
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hp)

/-- On an edge with three cells there is one more value: `h³ = h² + h + 1`. -/
theorem halfTwist_three_cells_iff {h s : K} (hs : s * (h ^ 4 + 1) = h ^ 3) :
    2 * s = 1 ↔ h = 1 ∨ h ^ 3 = h ^ 2 + h + 1 := by
  have key : (1 - 2 * s) * (h ^ 4 + 1) = (h - 1) * (h ^ 3 - (h ^ 2 + h + 1)) := by
    linear_combination (-2) * hs
  have hp : h ^ 4 + 1 ≠ 0 := by positivity
  rw [← sub_eq_zero (a := h), ← sub_eq_zero (a := h ^ 3), ← mul_eq_zero, ← key, mul_eq_zero,
    or_iff_left hp, sub_eq_zero, eq_comm]

/-- **The half-twist is forced by the two ends.** If every cell multiplies the share by one positive
factor `c`, the open edge has `s₀ (h⁴ + 1) = h⁶` and the edge with four cells has
`s₄ (h⁴ + 1) = h²`, then `c h = 1`. -/
theorem halfTwist_factor_forced {h c s₀ s₄ : K} (h0 : 0 < h) (hc : 0 < c)
    (e0 : s₀ * (h ^ 4 + 1) = h ^ 6) (e4 : s₄ * (h ^ 4 + 1) = h ^ 2) (hstep : s₄ = c ^ 4 * s₀) :
    c * h = 1 := by
  have h2 : h ^ 2 * ((c * h) ^ 4 - 1) = 0 := by
    linear_combination c ^ 4 * (-e0) + e4 - (h ^ 4 + 1) * hstep
  have h3 : (c * h) ^ 4 = 1 :=
    sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left (by positivity))
  exact (pow_eq_one_iff_of_nonneg (by positivity) (by norm_num)).mp h3

end Ordered

end QOU.Nuclear.BondChoicesClosedReading
