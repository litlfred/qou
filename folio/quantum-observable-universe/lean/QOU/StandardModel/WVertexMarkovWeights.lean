import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The W word on `H₂`: the singlet Markov weight vanishes iff `z = q`

The W word is `σ₀⁴ ∈ B₂` (`QOU.StandardModel.Particles`). On `H₂` a Markov trace normalised by
`tr 1 = 1`, `tr σ = z` splits as `y₊ χ₊ + y₋ χ₋` over the triplet (`σ = q`) and singlet
(`σ = -q⁻¹`) characters, with `y₊ + y₋ = 1` and `q y₊ - q⁻¹ y₋ = z`.

`QOU.Nuclear.WeakVertexOnTripletChannel.one_vertex_ratio` gives the factor `1/(1+o)` for each
averaged letter on the triplet channel. On the trace of a two-strand word that factor is exact
for every word iff the singlet weight is zero. This file proves that happens iff `z = q`, the
augmentation; at the ruled `z_D = q³/(q²+1)` it does not. Probe
`computations/probes/weak_vertex_on_w_word`. Scope (a): an equivalence, not a derivation of the
factor. No measured value enters.

-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §4.2 (the Hecke algebra `H₂` and
--      its Markov trace).
-/

namespace QOU.StandardModel.WVertexMarkovWeights

variable {R : Type*} [CommRing R]

/-- The offset of `z` from `q` is the singlet weight times `-(q + q⁻¹)`. -/
theorem z_sub_q (q qi z yp ym : R) (hsum : yp + ym = 1) (hz : q * yp - qi * ym = z) :
    z - q = -(q + qi) * ym := by
  linear_combination (-1 : R) * hz + q * hsum

/-- Over a domain with `q + q⁻¹ ≠ 0`: the singlet weight vanishes iff `z = q`. -/
theorem singlet_weight_zero_iff [IsDomain R] (q qi z yp ym : R) (hq : q + qi ≠ 0)
    (hsum : yp + ym = 1) (hz : q * yp - qi * ym = z) : ym = 0 ↔ z = q := by
  have h := z_sub_q q qi z yp ym hsum hz
  constructor
  · intro h0; rw [h0, mul_zero] at h; exact sub_eq_zero.mp h
  · intro hzq
    rw [hzq, sub_self] at h
    have h' : (q + qi) * ym = 0 := by linear_combination h
    exact (mul_eq_zero.mp h').resolve_left hq

/-- At `z_D` (`z·(q²+1) = q³`) the singlet weight is not zero. -/
theorem singlet_weight_ne_zero_at_zD [IsDomain R] (q qi z yp ym : R) (hqi : q * qi = 1)
    (hq : q + qi ≠ 0) (hsum : yp + ym = 1) (hz : q * yp - qi * ym = z)
    (hzD : z * (q ^ 2 + 1) = q ^ 3) : ym ≠ 0 := by
  intro h0
  have hzq := (singlet_weight_zero_iff q qi z yp ym hq hsum hz).mp h0
  rw [hzq] at hzD
  have hq0 : q = 0 := by linear_combination hzD
  rw [hq0, zero_mul] at hqi
  exact zero_ne_one hqi

end QOU.StandardModel.WVertexMarkovWeights
