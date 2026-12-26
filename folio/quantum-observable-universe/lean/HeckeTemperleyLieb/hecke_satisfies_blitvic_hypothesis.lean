import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# QOU.Observations.hecke_satisfies_blitvic_hypothesis

Content block
[`prop:hecke-satisfies-blitvic-hypothesis`](../../../quantum-observable-universe/braids-and-knots/hecke-satisfies-blitvic-hypothesis.md).

**The centred Hecke generators do NOT satisfy the hypotheses of Blitvić's
two-parameter CLT** (Theorem 2 of arXiv:1205.4003). They violate Condition 2(1),
which needs `φ(bᵢ bᵢ) = 0`: `centred_sq` gives `tr((σ − z)²) = h z + 1 − z²`,
which is positive for `q > 0` under convention D. They also violate the scalar
commutation relation (10): adjacent generators satisfy the braid relation, and
distant ones commute, so `μ = 1`, which forces `q_B t⁻¹ = 1`, outside Blitvić's
range `|q_B| < t` (`q_B`, `t` are Blitvić's parameters, not the Hecke `q`). These
two failures are argued in the content block; this file proves the moment
identities they rest on.

This file computes the centred moments of a single generator under any
`K`-linear trace with `tr 1 = 1` and `tr σ = z`:

  `tr((σ − z)³) = (h² + 1) z + h − 3 h z² − 3 z + 2 z³`,  `h = q − q⁻¹`,

shows it is `−357/250 ≠ 0` at `q = 2` under convention D (`z = q³/(q² + 1)`),
and, for every `q > 0` in an ordered field, that it equals
`−(q⁴ + 1)(q⁴ + q² + 1) / (q (q² + 1)³) ≠ 0` (`centred_cube_conventionD`,
`markovTrace_centred_cube_ne_zero_of_pos`). Every Markov trace on the Hecke
tower of this repo (`QOU.SchurWeyl.HeckeCoset.MarkovTraceFamily`) restricts to
such a trace on `H₁(q)`, so the computation applies to the Jones–Markov trace.

**Remark.** The non-zero third moment is not itself an obstruction to a CLT.
Vanishing odd moments, eq. (12) of Blitvić, is a *conclusion* of Theorem 2
about the normalised sum, not a hypothesis on the `bᵢ`; it records that a
single generator's distribution under `tr` is not symmetric.

An earlier version of this file derived odd vanishing from a conditional class
(a "Wick recursion") and from a Markov axiom `tr(x σₙ) = z tr(x)` stated for
**all** `x` and `n`. Both are refuted by the computation here: the Markov
axiom for all `x` would force `tr(σ²) = z²`, while the quadratic relation gives
`tr(σ²) = h z + 1`.

The centred variance `tr((σ − z)²) = h z + 1 − z²` is also proved.

**Bundle.** `hecke_satisfies_blitvic_hypothesis` states the block over an ordered commutative
ring with `q·qi = 1` and `z (q² + 1) = q³` (no division): the two moment formulas, the variance
`(q² + 1)² tr(σ̃²) = q⁴ + q² + 1 > 0`, so `tr(σ̃ σ̃) ≠ 0` (Condition 2(1) of Blitvić's Theorem 2,
`φ(bᵢbᵢ) = 0`, fails), the cleared third moment `q(q² + 1)³ tr(σ̃³) = −(q⁴ + 1)(q⁴ + q² + 1)`,
`tr(σ̃³) < 0`, and `250 tr(σ̃³) = −357` at `q = 2`; for every generator trace and for the
restriction `ofMarkovTraceUnit` of every Markov trace family. NOT proved here: that Blitvić's
commutation relation (10) fails for adjacent generators (no scalar `μ` with
`σᵢσᵢ₊₁ = μ σᵢ₊₁σᵢ`), and Blitvić's Theorem 2 itself, which is not formalised.

Base ring (§7c): a generic field `K`; `ℚ` only for the evaluation at `q = 2`.
Sorry-free, no axioms beyond Mathlib's.

## References

-- Ref: [blitvic2012-clt] Blitvić (2014), Two-parameter non-commutative Central Limit Theorem, Ann. Inst. H. Poincaré Probab. Statist. 50(4), 1456-1473 (arXiv:1205.4003v1), Condition 2(1) and commutation relation (10) (hypotheses of Theorem 2); eqs. (12)-(13) are its conclusions
-- Ref: [wenzl1988] Wenzl (1988), Hecke algebras of type A_n and subfactors, Invent. Math. 92(2), 349-383
-/

universe u

namespace QOU.Observations

open Polynomial

/-- A Hecke generator `s` with `s² = h•s + 1` and a `K`-linear trace with
`tr 1 = 1`, `tr s = z`. -/
structure HeckeGenTrace (K A : Type*) [CommRing K] [Ring A] [Algebra K A] where
  s : A
  h : K
  z : K
  tr : A →ₗ[K] K
  quad : s * s = h • s + 1
  tr_one : tr 1 = 1
  tr_s : tr s = z

namespace HeckeGenTrace

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (H : HeckeGenTrace K A)

/-- The centred generator `s − z•1`. -/
def centred : A := H.s - algebraMap K A H.z

theorem aeval_p : aeval H.s (X ^ 2 - C H.h * X - 1 : K[X]) = 0 := by
  simp only [map_sub, map_mul, aeval_X, aeval_C, map_one, pow_two]
  rw [H.quad, Algebra.smul_def]; abel

theorem tr_aeval_linear (a b : K) : H.tr (aeval H.s (C a * X + C b)) = a * H.z + b := by
  simp only [map_add, map_mul, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul, map_smul, H.tr_s, H.tr_one, smul_eq_mul, mul_one]

theorem centred_eq : H.centred = aeval H.s (X - C H.z) := by
  simp [centred]

/-- **Centred variance.** `tr((s − z)²) = h z + 1 − z²`. -/
theorem centred_sq : H.tr (H.centred * H.centred) = H.h * H.z + 1 - H.z ^ 2 := by
  have key : (X - C H.z) * (X - C H.z) =
      (X ^ 2 - C H.h * X - 1 : K[X]) + (C (H.h - 2 * H.z) * X + C (1 + H.z ^ 2)) := by
    simp only [map_sub, map_mul, map_add, map_pow, map_one, map_ofNat]; ring
  rw [centred_eq, ← map_mul, key, map_add, H.aeval_p, zero_add, H.tr_aeval_linear]
  ring

/-- **Centred third moment.**
`tr((s − z)³) = (h² + 1) z + h − 3 h z² − 3 z + 2 z³`. -/
theorem centred_cube :
    H.tr (H.centred * H.centred * H.centred)
      = (H.h ^ 2 + 1) * H.z + H.h - 3 * H.h * H.z ^ 2 - 3 * H.z + 2 * H.z ^ 3 := by
  have key : (X - C H.z) * (X - C H.z) * (X - C H.z) =
      (X + C H.h - C (3 * H.z)) * (X ^ 2 - C H.h * X - 1 : K[X])
        + (C (H.h ^ 2 + 1 - 3 * H.z * H.h + 3 * H.z ^ 2) * X
            + C (H.h - 3 * H.z - H.z ^ 3)) := by
    simp only [map_sub, map_mul, map_add, map_pow, map_one, map_ofNat]; ring
  rw [centred_eq, ← map_mul, ← map_mul, key, map_add, map_mul, H.aeval_p, mul_zero,
    zero_add, H.tr_aeval_linear]
  ring

end HeckeGenTrace

/-- At `q = 2` (so `h = 3/2`, and under convention D `z = q³/(q²+1) = 8/5`) the
centred third moment is `−357/250 ≠ 0`. -/
theorem centred_cube_at_two (A : Type*) [Ring A] [Algebra ℚ A] (H : HeckeGenTrace ℚ A)
    (hh : H.h = 2 - 2⁻¹) (hz : H.z = 2 ^ 3 / (2 ^ 2 + 1)) :
    H.tr (H.centred * H.centred * H.centred) = -357 / 250 := by
  rw [H.centred_cube, hh, hz]; norm_num


/-- `−357/250 ≠ 0`: the third centred moment at `q = 2` does not vanish. -/
theorem centred_cube_at_two_ne_zero (A : Type*) [Ring A] [Algebra ℚ A]
    (H : HeckeGenTrace ℚ A) (hh : H.h = 2 - 2⁻¹) (hz : H.z = 2 ^ 3 / (2 ^ 2 + 1)) :
    H.tr (H.centred * H.centred * H.centred) ≠ 0 := by
  rw [centred_cube_at_two A H hh hz]; norm_num

/-- **Closed form of the centred third moment under convention D, over any commutative
ring.** With `z·(q² + 1) = q³` and `q·qi = 1`,
`q (q² + 1)³ · tr(σ̃³) = −(q⁴ + 1)(q⁴ + q² + 1)`. No division is used. -/
theorem centred_cube_conventionD_ring {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
    (H : HeckeGenTrace K A) {q qi : K} (hqi : q * qi = 1)
    (hh : H.h = q - qi) (hz : H.z * (q ^ 2 + 1) = q ^ 3) :
    q * (q ^ 2 + 1) ^ 3 * H.tr (H.centred * H.centred * H.centred)
      = -((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  rw [H.centred_cube, hh]
  linear_combination
    (q*(q^5*qi - q^5*H.z + q^4*qi^2 + 3*q^4*qi*H.z + 2*q^4*H.z^2 - 3*q^4 - q^3*qi - 4*q^3*H.z + 2*q^2*qi^2 + 6*q^2*qi*H.z + 4*q^2*H.z^2 - 3*q^2 - 2*q*qi - 3*q*H.z + qi^2 + 3*qi*H.z + 2*H.z^2 - 2)) * hz
      + ((q^2 + 1)*(q^6 + q^5*qi - 2*q^4 + q^3*qi - q^2 - 1)) * hqi

/-- **The centred third moment is non-zero under convention D, in any ordered commutative
ring**: `q (q² + 1)³ · tr(σ̃³)` equals a strictly negative number. -/
theorem centred_cube_ne_zero_conventionD_ring {K A : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [Ring A] [Algebra K A]
    (H : HeckeGenTrace K A) {q qi : K} (hqi : q * qi = 1)
    (hh : H.h = q - qi) (hz : H.z * (q ^ 2 + 1) = q ^ 3) :
    H.tr (H.centred * H.centred * H.centred) ≠ 0 := by
  intro h0
  have key := centred_cube_conventionD_ring H hqi hh hz
  rw [h0, mul_zero] at key
  have hpos : (0 : K) < (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) := by positivity
  linarith

/-- **Variance under convention D, over any commutative ring.** With the Markov
parameter given by `z·(q² + 1) = q³` and the inverse parameter `qi` by `q·qi = 1`,
`(q² + 1)² · tr(σ̃²) = q⁴ + q² + 1`. No division is used. -/
theorem centred_sq_conventionD {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
    (H : HeckeGenTrace K A) {q qi : K} (hqi : q * qi = 1)
    (hh : H.h = q - qi) (hz : H.z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * H.tr (H.centred * H.centred) = q ^ 4 + q ^ 2 + 1 := by
  rw [H.centred_sq, hh]
  linear_combination
    (-(H.z * (q ^ 2 + 1) + q ^ 3) + (q ^ 2 + 1) * (q - qi)) * hz - (q ^ 2 + 1) * q ^ 2 * hqi

/-- **Condition 2(1) of Blitvić's Theorem 2 fails**: in any ordered commutative ring,
a Hecke generator trace with the Jones–Markov parameter of convention D gives the
centred generator positive variance, `tr(σ̃ σ̃) > 0`, so `φ(b_i b_i) = 0` cannot hold.
This applies in particular to `ofMarkovTrace` of any Markov trace family. -/
theorem centred_sq_pos_conventionD {K A : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [Ring A] [Algebra K A]
    (H : HeckeGenTrace K A) {q qi : K} (hqi : q * qi = 1)
    (hh : H.h = q - qi) (hz : H.z * (q ^ 2 + 1) = q ^ 3) :
    0 < H.tr (H.centred * H.centred) := by
  have key := centred_sq_conventionD H hqi hh hz
  have hrhs : (0 : K) < q ^ 4 + q ^ 2 + 1 := by positivity
  have hd : (0 : K) < (q ^ 2 + 1) ^ 2 := by positivity
  rw [← key] at hrhs
  exact pos_of_mul_pos_right hrhs hd.le

/-! ### Bundled statement, ring-first -/

open QOU.SchurWeyl in
/-- **Every Markov trace gives such a trace, over a commutative ring.** For a Markov trace
family `T` with `q·qi = 1`, the generator `σ₀ ∈ H₁(q)` and `T.tr 1` satisfy the hypotheses of
`HeckeGenTrace` with `h = q − qi`. -/
noncomputable def ofMarkovTraceUnit {K : Type*} [CommRing K] {q qi z : K} (hqi : q * qi = 1)
    (T : HeckeCoset.MarkovTraceFamily K q qi z) :
    HeckeGenTrace K (Hecke K q qi 1) where
  s := Hecke.σ K q qi 1 (Fin.last 0)
  h := q - qi
  z := z
  tr := T.tr 1
  quad := Hecke.σ_quadratic_qou K q qi 1 hqi (Fin.last 0)
  tr_one := T.tr_one 1
  tr_s := T.param_eq

/-- The moment facts of `prop:hecke-satisfies-blitvic-hypothesis` for one generator trace `H`
with `h = q − qi`, `q·qi = 1` and the convention-D parameter `z (q² + 1) = q³`, `q > 0`. -/
def BlitvicMoments {K A : Type*} [CommRing K] [LinearOrder K] [Ring A] [Algebra K A]
    (H : HeckeGenTrace K A) (q : K) : Prop :=
  H.tr (H.centred * H.centred) = H.h * H.z + 1 - H.z ^ 2 ∧
  H.tr (H.centred * H.centred * H.centred)
    = (H.h ^ 2 + 1) * H.z + H.h - 3 * H.h * H.z ^ 2 - 3 * H.z + 2 * H.z ^ 3 ∧
  (q ^ 2 + 1) ^ 2 * H.tr (H.centred * H.centred) = q ^ 4 + q ^ 2 + 1 ∧
  0 < H.tr (H.centred * H.centred) ∧
  q * (q ^ 2 + 1) ^ 3 * H.tr (H.centred * H.centred * H.centred)
    = -((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) ∧
  H.tr (H.centred * H.centred * H.centred) < 0 ∧
  (q = 2 → 250 * H.tr (H.centred * H.centred * H.centred) = -357)

/-- The moment facts hold for every generator trace with the convention-D parameter. -/
theorem blitvicMoments_of {K A : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Ring A] [Algebra K A] (H : HeckeGenTrace K A) {q qi : K} (hq : 0 < q) (hqi : q * qi = 1)
    (hh : H.h = q - qi) (hz : H.z * (q ^ 2 + 1) = q ^ 3) : BlitvicMoments H q := by
  have hcube : q * (q ^ 2 + 1) ^ 3 * H.tr (H.centred * H.centred * H.centred)
      = -((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
    rw [H.centred_cube, hh]
    set z := H.z
    linear_combination
      (q ^ 6 * qi - q ^ 6 * z + q ^ 5 * qi ^ 2 + 3 * q ^ 5 * qi * z + 2 * q ^ 5 * z ^ 2
        - 3 * q ^ 5 - q ^ 4 * qi - 4 * q ^ 4 * z + 2 * q ^ 3 * qi ^ 2 + 6 * q ^ 3 * qi * z
        + 4 * q ^ 3 * z ^ 2 - 3 * q ^ 3 - 2 * q ^ 2 * qi - 3 * q ^ 2 * z + q * qi ^ 2
        + 3 * q * qi * z + 2 * q * z ^ 2 - 2 * q) * hz
      + (q ^ 8 + q ^ 7 * qi - q ^ 6 + 2 * q ^ 5 * qi - 3 * q ^ 4 + q ^ 3 * qi - 2 * q ^ 2 - 1)
        * hqi
  have hneg : H.tr (H.centred * H.centred * H.centred) < 0 := by
    have hd : (0 : K) < q * (q ^ 2 + 1) ^ 3 := by positivity
    have hn : (0 : K) < (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) := by positivity
    by_contra hc
    push_neg at hc
    have := mul_nonneg hd.le hc
    rw [hcube] at this
    linarith
  refine ⟨H.centred_sq, H.centred_cube, centred_sq_conventionD H hqi hh hz,
    centred_sq_pos_conventionD H hqi hh hz, hcube, hneg, ?_⟩
  intro h2
  subst h2
  linear_combination hcube

open QOU.SchurWeyl in
/-- **`prop:hecke-satisfies-blitvic-hypothesis`, bundled.** In an ordered commutative ring with
`q > 0`, `q·qi = 1` and the convention-D parameter `z (q² + 1) = q³`: every generator trace on
`H₁(q)` with `h = q − qi` and `tr σ = z`, and in particular the restriction of every Markov trace
family, has the centred moments `tr(σ̃²) = hz + 1 − z²`,
`tr(σ̃³) = (h² + 1)z + h − 3hz² − 3z + 2z³`, the variance `(q⁴ + q² + 1)/(q² + 1)² > 0` (so
`tr(σ̃ σ̃) ≠ 0`: Condition 2(1) of Blitvić's Theorem 2 fails), the third moment
`−(q⁴ + 1)(q⁴ + q² + 1)/(q(q² + 1)³) < 0`, and at `q = 2` the value `−357/250`. -/
theorem hecke_satisfies_blitvic_hypothesis {K : Type u} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi z : K} (hq : 0 < q) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (∀ (A : Type u) [Ring A] [Algebra K A] (H : HeckeGenTrace K A),
      H.h = q - qi → H.z = z → BlitvicMoments H q) ∧
    (∀ T : HeckeCoset.MarkovTraceFamily K q qi z,
      (ofMarkovTraceUnit hqi T).h = q - qi ∧ (ofMarkovTraceUnit hqi T).z = z ∧
        (ofMarkovTraceUnit hqi T).tr 1 = 1 ∧
        BlitvicMoments (ofMarkovTraceUnit hqi T) q) := by
  refine ⟨fun A _ _ H hh hzH => blitvicMoments_of H hq hqi hh (hzH ▸ hz), fun T =>
    ⟨rfl, rfl, T.tr_one 1, blitvicMoments_of _ hq hqi rfl hz⟩⟩

open QOU.SchurWeyl in
/-- **The Jones–Markov trace has a nonzero third centred moment, over any ordered commutative
ring** (convention D, `z (q² + 1) = q³`, `q·qi = 1`). No positivity of `q` is needed: the
numerator `(q⁴ + 1)(q⁴ + q² + 1)` is positive on its own. -/
theorem markovTrace_centred_cube_ne_zero_unit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi z : K} (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (T : HeckeCoset.MarkovTraceFamily K q qi z) :
    (ofMarkovTraceUnit hqi T).tr
      ((ofMarkovTraceUnit hqi T).centred * (ofMarkovTraceUnit hqi T).centred
        * (ofMarkovTraceUnit hqi T).centred) ≠ 0 :=
  centred_cube_ne_zero_conventionD_ring _ hqi rfl hz

/-! ## Field corollaries

Each declaration in this section is the field form of a ring lemma above, proved from it:
`ofMarkovTrace` from `ofMarkovTraceUnit`, `centred_cube_conventionD` from
`centred_cube_conventionD_ring`, `centred_cube_conventionD_ne_zero` from
`centred_cube_ne_zero_conventionD_ring`, and `markovTrace_centred_cube_ne_zero_of_pos` from
`markovTrace_centred_cube_ne_zero_unit`. -/

section FieldCorollaries

variable {K : Type*} [Field K]

open QOU.SchurWeyl in
/-- **Every Markov trace gives such a trace.** For a Markov trace family `T` on
the Hecke tower with parameter `z`, the generator `σ₀ ∈ H₁(q)` and `T.tr 1`
satisfy the hypotheses of `HeckeGenTrace` with `h = q − q⁻¹`. -/
noncomputable def ofMarkovTrace {q z : K} (hq : q ≠ 0)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ z) :
    HeckeGenTrace K (Hecke K q q⁻¹ 1) :=
  ofMarkovTraceUnit (mul_inv_cancel₀ hq) T

/-- **Closed form at general `q`, convention D.** With `h = q − q⁻¹` and
`z = q³/(q² + 1)`, the centred third moment factorises as
`−(q⁴ + 1)(q⁴ + q² + 1) / (q (q² + 1)³)`. -/
theorem centred_cube_conventionD {A : Type*} [Ring A] [Algebra K A]
    (H : HeckeGenTrace K A) {q : K} (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hh : H.h = q - q⁻¹) (hz : H.z = q ^ 3 / (q ^ 2 + 1)) :
    H.tr (H.centred * H.centred * H.centred)
      = -((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) / (q * (q ^ 2 + 1) ^ 3) := by
  have hz' : H.z * (q ^ 2 + 1) = q ^ 3 := by rw [hz, div_mul_cancel₀ _ hq2]
  have key := centred_cube_conventionD_ring H (mul_inv_cancel₀ hq) hh hz'
  rw [eq_div_iff (mul_ne_zero hq (pow_ne_zero 3 hq2))]
  linear_combination key

/-- For every `q > 0` in an ordered field, the centred third moment under
convention D is non-zero. -/
theorem centred_cube_conventionD_ne_zero {A : Type*} [LinearOrder K]
    [IsStrictOrderedRing K] [Ring A] [Algebra K A] (H : HeckeGenTrace K A) {q : K}
    (hq : 0 < q) (hh : H.h = q - q⁻¹) (hz : H.z = q ^ 3 / (q ^ 2 + 1)) :
    H.tr (H.centred * H.centred * H.centred) ≠ 0 := by
  have hq2 : (0 : K) < q ^ 2 + 1 := by positivity
  exact centred_cube_ne_zero_conventionD_ring H (mul_inv_cancel₀ hq.ne') hh
    (by rw [hz, div_mul_cancel₀ _ hq2.ne'])

open QOU.SchurWeyl in
/-- **The Jones–Markov trace has a nonzero third centred moment at every
`q > 0`** (convention D, any ordered field). Generalises
`markovTrace_centred_cube_ne_zero`, which is the case `q = 2` over `ℚ`. -/
theorem markovTrace_centred_cube_ne_zero_of_pos [LinearOrder K]
    [IsStrictOrderedRing K] {q : K} (hq : 0 < q)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) :
    (ofMarkovTrace hq.ne' T).tr
      ((ofMarkovTrace hq.ne' T).centred * (ofMarkovTrace hq.ne' T).centred
        * (ofMarkovTrace hq.ne' T).centred) ≠ 0 :=
  markovTrace_centred_cube_ne_zero_unit (mul_inv_cancel₀ hq.ne')
    (div_mul_cancel₀ _ (by positivity : (q ^ 2 + 1 : K) ≠ 0)) T
end FieldCorollaries

open QOU.SchurWeyl in
/-- **The Jones–Markov trace at `q = 2`, convention D, has a nonzero third
centred moment.** -/
theorem markovTrace_centred_cube_ne_zero
    (T : HeckeCoset.MarkovTraceFamily ℚ 2 2⁻¹ (2 ^ 3 / (2 ^ 2 + 1))) :
    (ofMarkovTrace (by norm_num) T).tr
      ((ofMarkovTrace (by norm_num) T).centred * (ofMarkovTrace (by norm_num) T).centred
        * (ofMarkovTrace (by norm_num) T).centred) ≠ 0 :=
  centred_cube_at_two_ne_zero _ _ rfl rfl

end QOU.Observations
