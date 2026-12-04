import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.Nuclear.SymmetryEnergyShape — where an `(N−Z)²/A` term can and cannot come from

Owner, 2026-12-01 (#10765): *"need derivation"* of the symmetry energy, with no fitted
constant. Bean `qou-o8lo` (block multiplicity, route 1) and `qou-qve5` (non-γγ words,
route 2). These statements were formalised before any numerics were run.

Three facts, all elementary algebra over a field of characteristic 0 (the bond identities
are false in characteristic 2, where `x/2 = x/4 = 0`):

* `complete_graph_bonds`: in a cluster-decomposed binding over all pairs, with charge-symmetric
  bond energies (`b_pp = b_nn = b`), the isospin dependence is **exactly**
  `(b − b_pn)·(N−Z)²/4`. The coefficient has no `1/A`. (Over a chain, the dependence is at most
  linear in `|N−Z|`, because the number of unlike bonds is between 1 and `2·min(Z,N)`.)
  So the classical `(N−Z)²/A` shape cannot arise from `A`-independent bond energies; it needs
  a `1/A`-normalised coupling or a whole-nucleus state.
* `normalised_ratio_scale_invariant`: the slot ratio `R̂ = φ(1)·φ(W†W)/φ(W)²` is unchanged
  when the state is rescaled. The weight count `C(N,k)` of an isospin sector is that sector's
  normaliser, so it cancels: the block multiplicity can enter `M(W)` only through **which**
  blocks the state averages over, and never as an additive `ln C(N,k)`.
* `braid_channel_needed_writhe`: the braid-channel coefficient `κ·e/(N(N−1))` with `N = 3A`
  (`IsospinTwistWrithe`, #9747) reaches `c/A` only if `e ≥ c·3·(3A−1)/κ`.

Scope: `ℚ`/field algebra; §7c does not apply. No measured value is used.
-/

namespace QOU.Nuclear.SymmetryEnergyShape

local notation "inv" => Ring.inverse

/-- All-pairs bond counts: `C(Z,2)` pp, `C(N,2)` nn, `Z·N` pn, written over a commutative ring in
which `2` is a unit (`inv 2 = 1/2`). -/
theorem complete_graph_bonds {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (Z N b bpn : K) :
    b * (Z * (Z - 1) * inv 2 + N * (N - 1) * inv 2) + bpn * (Z * N)
      = (b + bpn) * (Z + N) ^ 2 * inv 4 - b * (Z + N) * inv 2 +
        (b - bpn) * (N - Z) ^ 2 * inv 4 := by
  have h4 : IsUnit (4 : K) := by simpa [show (4 : K) = 2 * 2 by norm_num] using h2.mul h2
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ h4
  apply h4.mul_right_cancel
  linear_combination (2 * b * (Z ^ 2 + N ^ 2)) * e2 +
    (-2 * (b * Z ^ 2 + b * N ^ 2 + 2 * Z * N * bpn)) * e4

/-- The `(N−Z)²` coefficient of the all-pairs binding is `(b − b_pn)/4`, whatever `A` is. -/
theorem complete_graph_sym_coeff {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (Z N b bpn : K) :
    (b * (Z * (Z - 1) * inv 2 + N * (N - 1) * inv 2) + bpn * (Z * N))
      - ((b + bpn) * (Z + N) ^ 2 * inv 4 - b * (Z + N) * inv 2)
      = (b - bpn) * inv 4 * (N - Z) ^ 2 := by
  rw [complete_graph_bonds h2]; ring

/-- The normalised slot ratio does not see the normaliser of the state. -/
theorem normalised_ratio_scale_invariant {K : Type*} [CommRing K]
    (c one ww w : K) (hc : IsUnit c) :
    (c * one) * (c * ww) * inv ((c * w) ^ 2) = one * ww * inv (w ^ 2) := by
  by_cases hw : IsUnit w
  · have hcw : IsUnit ((c * w) ^ 2) := (hc.mul hw).pow 2
    have e1 := Ring.mul_inverse_cancel _ hcw
    have e2 := Ring.mul_inverse_cancel _ (hw.pow 2)
    apply hcw.mul_right_cancel
    linear_combination (c ^ 2 * one * ww) * e1 - (one * ww * c ^ 2) * e2
  · have h1 : ¬ IsUnit ((c * w) ^ 2) := fun h =>
      hw (isUnit_of_mul_isUnit_right (isUnit_pow_iff (n := 2) (by norm_num) |>.mp h))
    have h2 : ¬ IsUnit (w ^ 2) := fun h => hw ((isUnit_pow_iff (n := 2) (by norm_num)).mp h)
    rw [Ring.inverse_non_unit _ h1, Ring.inverse_non_unit _ h2]; ring

/-- The braid-channel coefficient `κ e/(N(N−1))`, `N = 3A`, is at least `c/A` iff
`e ≥ c·3·(3A−1)/κ` (for `κ > 0`, `A ≥ 1`). -/
theorem braid_channel_needed_writhe (κ e c A : ℚ) (hκ : 0 < κ) (hA : 1 ≤ A) :
    c / A ≤ κ * e / ((3 * A) * (3 * A - 1)) ↔ c * 3 * (3 * A - 1) / κ ≤ e := by
  have hA0 : 0 < A := by linarith
  have h3 : 0 < 3 * A - 1 := by linarith
  have hden : 0 < (3 * A) * (3 * A - 1) := by positivity
  rw [div_le_div_iff₀ hA0 hden, div_le_iff₀ hκ]
  constructor
  · intro h
    have : c * (3 * (3 * A - 1)) * A ≤ e * κ * A := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right this (le_of_lt hA0)]
  · intro h
    nlinarith [mul_le_mul_of_nonneg_left h (le_of_lt hA0)]

end QOU.Nuclear.SymmetryEnergyShape
