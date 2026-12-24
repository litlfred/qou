import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The D-frame `c_k` ladder of the scored `Q_β`, beyond `N = 0`

Bean `qou-cds1` (S1: re-derive the `Q_β` `c_k` ladder under convention D). Red-team
`docs/audits/2026-12-04-gg-derivation-chain-red-team.md`, item 9 and gap 8: "c_k ladder
TRUNCATED at N = 0". Audit: `docs/audits/2026-12-04-qbeta-d-frame-ck-ladder-exact.md`.
Probe: `computations/probes/qbeta_d_frame_ck_ladder_exact_probe.py`.

## The object

The scored D-frame row is `Q_β = |ε_flavour(V³)| · E₀` with `ε_flavour(V³) = fV3 q`
(`FlavourWeightSplit.epsFlavour_V3_eq`) and the canonical scale
`E₀ = m_e (q⁴+1)/(q²(q²−1)) / (1 − ℏ_q²)` (owner ruling 2026-12-04, U-1 on the braid class,
`computations/qbeta/qbeta_e0.py::canonical`). Apart from the unit `m_e`, every factor is
rational in `q`, and the factor `q² − 1` cancels between `ε` and `E₀`.

In the tower variable `x = ℏ_q = 1 − q⁻¹` (so `q = 1/(1 − x)`, a rational change of
variable) the ratio `Q_β/m_e` is `num x / den x` (`scored_ratio_in_hbar`), with

* `num x = −Pt x · ((1 − x)⁴ + 1)`, `Pt x = (1 − x)¹² · P(1/(1 − x))`,
* `den x = (1 − x)⁵ (1 + x) (x² − 2x + 2)³`,

and `num 0 / den 0 = 3/4`.

## What is proved

1. `scored_ratio_in_hbar`: over any commutative ring, with `qi` an inverse of `q` and
   `x = 1 − qi`, the scored ratio `|ε_flavour(V³)|·(q⁴+1)/(q²(q²−1))/(1 − x²)` is `num x / den x`
   (denominators cleared). The `(q² − 1)` of `ε_flavour` and of the class unit cancel.
2. `num_zero`, `den_zero`: `num 0 = 6`, `den 0 = 8`, so the `N = 0` term is `3/4`.
3. `ladder_six_rungs`: over **any commutative ring**, the six-rung ladder agrees with the
   scored ratio through order `x⁶`:

       192·num x − 3·den x·(1 − x)(2 + 3x²)(2 + x³)(1 − 15x⁴)(4 − 135x⁵)(3 − 238x⁶) ∈ x⁷·R[x].

   Read with the integer scalings undone (`192 = 4·1·2·2·1·4·3`), this says

       Q_β/m_e = (3/4)(1 − x)(1 + (3/2)x²)(1 + (1/2)x³)(1 − 15x⁴)(1 − (135/4)x⁵)(1 − (238/3)x⁶) + O(x⁷),

   i.e. `c₁ = −1, c₂ = 3/2, c₃ = 1/2, c₄ = −15, c₅ = −135/4, c₆ = −238/3`. The probe computes
   the next 34 rungs by the same division-free recursion and evaluates every partial
   product on the `q₀` cut.
4. `tower_rungs`: the ruled tower factor alone is the product ladder with `c_k = 1` exactly at
   `k = 2, 4, 8, …` and `0` elsewhere: `(1 − x²) · ∏_{j<J} (1 + x^(2^(j+1))) = 1 − x^(2^(J+1))`.

5. `Pq_eq_cubic`, `cubic_of_phi18`, `Pq_eq_zero_of_phi18`: `P(q) = q⁶(s³ − 3s² + 1)` with
   `s = q² + q⁻²`, and `s = 1 + ζ + ζ⁻¹` with `Φ₁₈(ζ) = 0` is a zero. These zeros, with those of
   `den`, give every Witt exponent in closed form (`a_n = (1/n)Σ_{d|n} μ(n/d) g_d`, see the audit), and
   the largest reciprocal root `q*/(q*−1)` sets the all-N error cut.

## What is NOT claimed

* The ladder is the scored closed form expanded, so its full product equals the scored value:
  it cannot move `Q_β`. The gap to CODATA is C1/E₀ (red-team gaps 1 and 2), not truncation.
* Nothing here concerns the C-frame ansatz `cos(α − u/2)(1 − u²)∏(…)`, pruned under D
  (bean `qou-cds1`, PR #5210). The D-frame scored form carries no phase factor.
* The tower factor `1/(1 − ℏ_q²)` is ruled, not derived (bean `qou-y3bm`).
* `num`, `den` and the rung identity are statements in a commutative ring: no archimedean
  construct. The only archimedean input on the compute side is `q₀`, entered as a cut.
-/

namespace QOU.QBeta.DFrameCkLadder

section Ring

variable {R : Type*} [CommRing R]

/-- `Pt x = (1 − x)¹² · P(1/(1 − x))`, expanded as `Σ p_j (1 − x)^(12 − j)`, with
`P(q) = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1` (`FlavourWeightSplit.polyP`). -/
def Pt (x : R) : R :=
  1 - 3 * (1 - x) ^ 2 + 3 * (1 - x) ^ 4 - 5 * (1 - x) ^ 6 + 3 * (1 - x) ^ 8
    - 3 * (1 - x) ^ 10 + (1 - x) ^ 12

/-- Numerator of `Q_β/m_e` in the tower variable `x = ℏ_q`. -/
def num (x : R) : R := -(Pt x) * ((1 - x) ^ 4 + 1)

/-- Denominator of `Q_β/m_e` in the tower variable `x = ℏ_q`. -/
def den (x : R) : R := (1 - x) ^ 5 * (1 + x) * (x ^ 2 - 2 * x + 2) ^ 3

/-- The six rungs, with integer scalings: `(d_k + C_k x^k)` with `c_k = C_k / d_k`. -/
def sixRungs (x : R) : R :=
  (1 - x) * (2 + 3 * x ^ 2) * (2 + x ^ 3) * (1 - 15 * x ^ 4) * (4 - 135 * x ^ 5)
    * (3 - 238 * x ^ 6)

/-- The leading term: `num 0 = 6`, `den 0 = 8`, so `Q_β/m_e → 3/4` at `ℏ_q = 0`. -/
theorem num_zero : num (0 : R) = 6 := by unfold num Pt; ring

theorem den_zero : den (0 : R) = 8 := by unfold den; ring

/-- **The six-rung D-frame ladder agrees with the scored ratio through order `x⁶`**, in any
commutative ring. -/
theorem ladder_six_rungs (x : R) :
    192 * num x - 3 * den x * sixRungs x =
      x ^ 7 * (-174384 + 1066824 * x - 3721272 * x ^ 2 + 9085848 * x ^ 3
        - 16655004 * x ^ 4 + 29024040 * x ^ 5 - 59921586 * x ^ 6 + 123684786 * x ^ 7
        - 158788884 * x ^ 8 - 126039627 * x ^ 9 + 1220830209 * x ^ 10
        - 3279571653 * x ^ 11 + 5443361295 * x ^ 12 - 5925245328 * x ^ 13
        + 3268999086 * x ^ 14 + 1994232048 * x ^ 15 - 7016339178 * x ^ 16
        + 8633534913 * x ^ 17 - 6126670395 * x ^ 18 + 1769079465 * x ^ 19
        + 1466679825 * x ^ 20 - 2375370900 * x ^ 21 + 1730393280 * x ^ 22
        - 808230150 * x ^ 23 + 250132050 * x ^ 24 - 47713050 * x ^ 25 + 4337550 * x ^ 26) := by
  unfold num den sixRungs Pt
  ring

/-- **The tower factor is a product ladder with rungs exactly at the powers of two.** -/
theorem tower_rungs (x : R) (J : ℕ) :
    (1 - x ^ 2) * ∏ j ∈ Finset.range J, (1 + x ^ (2 ^ (j + 1))) = 1 - x ^ (2 ^ (J + 1)) := by
  induction J with
  | zero => simp
  | succ J ih =>
    rw [Finset.prod_range_succ, ← mul_assoc, ih]
    have : x ^ (2 ^ (J + 1 + 1)) = x ^ (2 ^ (J + 1)) * x ^ (2 ^ (J + 1)) := by
      rw [← pow_add, pow_succ 2 (J + 1), mul_two]
    rw [this]
    ring

end Ring

section Link

variable {R : Type*} [CommRing R]

/-- `P(q) = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`, the polynomial of
`FlavourWeightSplit.polyP` (there over a field; restated here over a commutative ring). -/
def Pq (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- **The scored ratio in the tower variable, denominators cleared.** Let `qi` be an inverse of
`q` and `x = 1 − qi = ℏ_q`. The scored row is

    Q_β/m_e = |ε_flavour(V³)| · (q⁴+1)/(q²(q²−1)) / (1 − x²),
    ε_flavour(V³) = (q²−1)P(q)/(q⁴(q²+1)³)   (FlavourWeightSplit.epsFlavour_V3_eq).

Cross-multiplied, `−ε_flavour · (q⁴+1)/(q²(q²−1)) / (1 − x²) = num x / den x` reads as below.
Over a field with `q ≠ 0, q² ≠ 1, q²+1 ≠ 0, x ≠ −1` it is exactly that equality. -/
theorem scored_ratio_in_hbar (q qi : R) (h : q * qi = 1) :
    -((q ^ 2 - 1) * Pq q) * (q ^ 4 + 1) * den (1 - qi) =
      num (1 - qi) * (q ^ 4 * (q ^ 2 + 1) ^ 3) * (q ^ 2 * (q ^ 2 - 1)) * (1 - (1 - qi) ^ 2) := by
  unfold Pq num den Pt
  linear_combination (q^17*qi^11 - 2*q^17*qi^10 + 3*q^17*qi^9 - 6*q^17*qi^8 + 3*q^17*qi^7 - 6*q^17*qi^6 + q^17*qi^5 - 2*q^17*qi^4 + q^16*qi^10 - 2*q^16*qi^9 + 3*q^16*qi^8 - 6*q^16*qi^7 + 3*q^16*qi^6 - 6*q^16*qi^5 + q^16*qi^4 - 2*q^16*qi^3 - 4*q^15*qi^11 + 8*q^15*qi^10 - 11*q^15*qi^9 + 22*q^15*qi^8 - 9*q^15*qi^7 + 18*q^15*qi^6 - q^15*qi^5 + 2*q^15*qi^4 + q^15*qi^3 - 2*q^15*qi^2 - 4*q^14*qi^10 + 8*q^14*qi^9 - 11*q^14*qi^8 + 22*q^14*qi^7 - 9*q^14*qi^6 + 18*q^14*qi^5 - q^14*qi^4 + 2*q^14*qi^3 + q^14*qi^2 - 2*q^14*qi - q^13*qi^17 + 2*q^13*qi^16 + 3*q^13*qi^15 - 6*q^13*qi^14 - 4*q^13*qi^13 + 8*q^13*qi^12 + 15*q^13*qi^11 - 30*q^13*qi^10 + 11*q^13*qi^9 - 22*q^13*qi^8 + 18*q^13*qi^7 - 36*q^13*qi^6 - 6*q^13*qi^5 + 12*q^13*qi^4 + 2*q^13*qi^3 - 4*q^13*qi^2 - q^12*qi^16 + 2*q^12*qi^15 + 3*q^12*qi^14 - 6*q^12*qi^13 - 4*q^12*qi^12 + 8*q^12*qi^11 + 15*q^12*qi^10 - 30*q^12*qi^9 + 11*q^12*qi^8 - 22*q^12*qi^7 + 18*q^12*qi^6 - 36*q^12*qi^5 - 6*q^12*qi^4 + 12*q^12*qi^3 + 2*q^12*qi^2 - 4*q^12*qi - 2*q^11*qi^17 + 4*q^11*qi^16 + 5*q^11*qi^15 - 10*q^11*qi^14 - 5*q^11*qi^13 + 10*q^11*qi^12 - 33*q^11*qi^9 + 66*q^11*qi^8 - 9*q^11*qi^7 + 18*q^11*qi^6 - 2*q^11*qi^5 + 4*q^11*qi^4 - 2*q^10*qi^16 + 4*q^10*qi^15 + 5*q^10*qi^14 - 10*q^10*qi^13 - 5*q^10*qi^12 + 10*q^10*qi^11 - 33*q^10*qi^8 + 66*q^10*qi^7 - 9*q^10*qi^6 + 18*q^10*qi^5 - 2*q^10*qi^4 + 4*q^10*qi^3 - 2*q^9*qi^15 + 4*q^9*qi^14 + 5*q^9*qi^13 - 10*q^9*qi^12 + 9*q^9*qi^11 - 18*q^9*qi^10 + 42*q^9*qi^9 - 84*q^9*qi^8 + 9*q^9*qi^7 - 18*q^9*qi^6 + 5*q^9*qi^5 - 10*q^9*qi^4 - 2*q^9*qi^3 + 4*q^9*qi^2 - 2*q^8*qi^14 + 4*q^8*qi^13 + 5*q^8*qi^12 - 10*q^8*qi^11 + 9*q^8*qi^10 - 18*q^8*qi^9 + 42*q^8*qi^8 - 84*q^8*qi^7 + 9*q^8*qi^6 - 18*q^8*qi^5 + 5*q^8*qi^4 - 10*q^8*qi^3 - 2*q^8*qi^2 + 4*q^8*qi + 2*q^7*qi^17 - 4*q^7*qi^16 - 6*q^7*qi^15 + 12*q^7*qi^14 + 6*q^7*qi^13 - 12*q^7*qi^12 - 25*q^7*qi^11 + 50*q^7*qi^10 - 21*q^7*qi^9 + 42*q^7*qi^8 - 16*q^7*qi^7 + 32*q^7*qi^6 + 3*q^7*qi^5 - 6*q^7*qi^4 - q^7*qi^3 + 2*q^7*qi^2 + 2*q^6*qi^16 - 4*q^6*qi^15 - 6*q^6*qi^14 + 12*q^6*qi^13 + 6*q^6*qi^12 - 12*q^6*qi^11 - 25*q^6*qi^10 + 50*q^6*qi^9 - 21*q^6*qi^8 + 42*q^6*qi^7 - 16*q^6*qi^6 + 32*q^6*qi^5 + 3*q^6*qi^4 - 6*q^6*qi^3 - q^6*qi^2 + 2*q^6*qi + q^5*qi^17 - 2*q^5*qi^16 - q^5*qi^15 + 2*q^5*qi^14 - 2*q^5*qi^13 + 4*q^5*qi^12 + 10*q^5*qi^11 - 20*q^5*qi^10 + 17*q^5*qi^9 - 34*q^5*qi^8 + 7*q^5*qi^7 - 14*q^5*qi^6 + q^4*qi^16 - 2*q^4*qi^15 - q^4*qi^14 + 2*q^4*qi^13 - 2*q^4*qi^12 + 4*q^4*qi^11 + 10*q^4*qi^10 - 20*q^4*qi^9 + 17*q^4*qi^8 - 34*q^4*qi^7 + 7*q^4*qi^6 - 14*q^4*qi^5 + q^3*qi^15 - 2*q^3*qi^14 - q^3*qi^13 + 2*q^3*qi^12 - 9*q^3*qi^11 + 18*q^3*qi^10 - 11*q^3*qi^9 + 22*q^3*qi^8 - 4*q^3*qi^7 + 8*q^3*qi^6 + q^2*qi^14 - 2*q^2*qi^13 - q^2*qi^12 + 2*q^2*qi^11 - 9*q^2*qi^10 + 18*q^2*qi^9 - 11*q^2*qi^8 + 22*q^2*qi^7 - 4*q^2*qi^6 + 8*q^2*qi^5 + q*qi^13 - 2*q*qi^12 + 3*q*qi^11 - 6*q*qi^10 + 3*q*qi^9 - 6*q*qi^8 + q*qi^7 - 2*q*qi^6 + qi^12 - 2*qi^11 + 3*qi^10 - 6*qi^9 + 3*qi^8 - 6*qi^7 + qi^6 - 2*qi^5) * h


/-! ### The zeros of `ε_flavour(V³)` are cyclotomic (ninth roots of unity)

These fix the growth of every rung. `P(q)` is palindromic in `q²`, so it is `q⁶` times a cubic in
`s = q² + q⁻²`, and that cubic is `s³ − 3s² + 1`. With `s = 1 + u` it becomes `u³ − 3u − 1`, whose
roots are `u = ζ + ζ⁻¹` for `ζ` a primitive 18th root of unity (`Φ₁₈(ζ) = ζ⁶ − ζ³ + 1 = 0`); over `ℝ`,
`u = 2cos(π/9), 2cos(7π/9), 2cos(13π/9)`. The real root `s* = 1 + 2cos(π/9)` gives `q* = 1.5733…`,
the first `q > 1` where `ε_flavour(V³)` changes sign, and the ladder's radius in `ℏ_q` is
`x* = 1 − 1/q*` (probe). -/

/-- `P(q) = q⁶ · (s³ − 3s² + 1)` with `s = q² + q⁻²`. -/
theorem Pq_eq_cubic (q qi : R) (h : q * qi = 1) :
    Pq q = q ^ 6 * ((q ^ 2 + qi ^ 2) ^ 3 - 3 * (q ^ 2 + qi ^ 2) ^ 2 + 1) := by
  unfold Pq
  linear_combination (-3*q^9*qi - 3*q^8 - 3*q^7*qi^3 + 6*q^7*qi - 3*q^6*qi^2 + 6*q^6 - q^5*qi^5 + 3*q^5*qi^3 - 3*q^5*qi - q^4*qi^4 + 3*q^4*qi^2 - 3*q^4 - q^3*qi^3 + 3*q^3*qi - q^2*qi^2 + 3*q^2 - q*qi - 1) * h

/-- A primitive 18th root of unity gives a root `u = ζ + ζ⁻¹` of `u³ − 3u − 1`. -/
theorem cubic_of_phi18 (ζ ζi : R) (h : ζ * ζi = 1) (hΦ : ζ ^ 6 - ζ ^ 3 + 1 = 0) :
    (ζ + ζi) ^ 3 - 3 * (ζ + ζi) - 1 = 0 := by
  linear_combination (-ζ^5*ζi^2 - ζ^4*ζi - ζ^3 + ζ^2*ζi^2 + ζ*ζi + 3*ζ + 3*ζi + 1) * h + ζi ^ 3 * hΦ

/-- **The zeros of `P`, hence of `ε_flavour(V³)`, are cyclotomic:** if `q² + q⁻² = 1 + ζ + ζ⁻¹`
with `ζ` a primitive 18th root of unity, then `P(q) = 0`. -/
theorem Pq_eq_zero_of_phi18 (q qi ζ ζi : R) (h : q * qi = 1) (hζ : ζ * ζi = 1)
    (hΦ : ζ ^ 6 - ζ ^ 3 + 1 = 0) (hs : q ^ 2 + qi ^ 2 = 1 + (ζ + ζi)) : Pq q = 0 := by
  rw [Pq_eq_cubic q qi h, hs]
  have hu := cubic_of_phi18 ζ ζi hζ hΦ
  linear_combination q ^ 6 * hu

end Link

end QOU.QBeta.DFrameCkLadder

/-! Axiom audit (lean-direct): -/
#print axioms QOU.QBeta.DFrameCkLadder.ladder_six_rungs
#print axioms QOU.QBeta.DFrameCkLadder.tower_rungs
#print axioms QOU.QBeta.DFrameCkLadder.scored_ratio_in_hbar
#print axioms QOU.QBeta.DFrameCkLadder.Pq_eq_zero_of_phi18
