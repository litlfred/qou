/-
  # S(q) = Q_β(q) / E_0(q) vanishes at the classical point q = 1

  Sibling .lean for the `prop:q-beta-over-e0-classical-vanishing`
  block.  Algebraic content: the simplified ratio
  `S(q) = (2q + 1 − q²)·(q² − 1) / (2q²)` of the substrate closed
  forms for Q_β and E_0 (N=0 variant) inherits a (q − 1) factor in
  its numerator from the (q² − 1) = (q+1)(q−1) substrate expression.
  Hence S(1) = 0, and the audit doc's "c_k from u_ladder Taylor of
  S(q)" recipe is degenerate when S is interpreted as Q_β/E_0.

  Sorry-free.  Two theorems:

  * `qbeta_over_e0_numerator_at_one_eq_zero` — the numerator
    `(2q + 1 − q²)·(q² − 1)` vanishes at q = 1.  One-line `ring`
    proof over any CommRing R.

  * `qbeta_over_e0_at_one_eq_zero` — the full ratio
    `(2q + 1 − q²)(q² − 1) / (2q²)` vanishes at q = 1.  Follows
    from the numerator vanishing, over the same CommRing.

  Base ring (AGENTS.md §7c): both statements live over a bare
  `CommRing R`.  The single division — by `2q²` — is carried as a
  **unit** `d : Rˣ` pinned by `↑d = 2q²`, so the ratio is the
  division-free product `(2q + 1 − q²)(q² − 1) · ↑d⁻¹`.  Over a field
  with `q ≠ 0` and `2 ≠ 0` take `d = Units.mk0 (2 * q ^ 2) _`; this
  also removes the old form's junk case, where a vanishing `2q²` made
  the "ratio" silently `0/0`.

  Ref: [pr1769] https://github.com/litlfred/qou/pull/1769
       [pr1752] https://github.com/litlfred/qou/pull/1752
       [jones1987] https://doi.org/10.2307/1971403
       [wenzl1988] https://doi.org/10.1007/BF02101492
       docs/audits/2026-06-03-qbeta-markov-trace-shape-collapse.md
       docs/audits/2026-06-03-qbeta-sdp-strict-complementarity-partial.md
-/

import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring

namespace QOU.QBeta.OverE0ClassicalVanishing

universe u

/-- **Numerator of $S(q) = Q_\beta(q)/E_0(q)$ vanishes at $q = 1$.**

    The simplified ratio of the substrate closed forms factors as
    `S(q) = (2q + 1 − q²) · (q² − 1) / (2q²)`.  At `q = 1` the second
    factor `q² − 1` is zero, so the whole numerator vanishes — an
    algebraic identity over any commutative ring.  This is the
    diagnostic of PR #1769: Q_β's `(q + 1)` factor meets E_0's
    `1/[q(q − 1)]` pole and their product carries no constant term
    at the classical point. -/
theorem qbeta_over_e0_numerator_at_one_eq_zero {R : Type u} [CommRing R] :
    (2 * (1 : R) + 1 - 1 ^ 2) * (1 ^ 2 - 1) = 0 := by
  ring

/-- The simplified closed form of `S(q) = Q_β(q) / E_0(q)` using the
    `N = 0` form of `E_0`.  The `m_e` mass scale cancels in the ratio,
    consequently the result is a pure rational function of `q`. -/
def S_N0 {R : Type u} [CommRing R] (q : R) (d : Rˣ)
    (_hd : (d : R) = 2 * q ^ 2) : R :=
  (2 * q + 1 - q ^ 2) * (q ^ 2 - 1) * (↑d⁻¹ : R)

/-- **$S(q) = Q_\beta(q) / E_0(q)$ vanishes at the classical point $q = 1$.**

    Direct consequence of the numerator-vanishing identity: at `q = 1`
    the rational function `S_N0` evaluates to `0 / 2 = 0`.

    *Consequence for the precision ladder.*  The shape-collapse audit
    `2026-06-03-qbeta-markov-trace-shape-collapse.md` states the `c_k`
    Taylor coefficients come from this `S(q)` — but `S(1) = 0` means
    the Taylor expansion of `S/S(1)` is degenerate (`0/0`).  Hence the
    `c_k` ladder normalization is not `Q_β / E_0` (which is the
    *SDP-constraint scalar*, evaluated at `q_0`); the actual ladder
    normalization is `Q_β / [Q_A · cos(α_eff)]` per
    `qbeta_1ppq_achieved.py`, and `Q_A` is the CODATA-free bare scale
    identified by the SDP strict-complementarity route in PR #1752. -/
theorem qbeta_over_e0_at_one_eq_zero {R : Type u} [CommRing R]
    (d : Rˣ) (hd : (d : R) = 2 * (1 : R) ^ 2) :
    S_N0 (1 : R) d hd = 0 := by
  unfold S_N0
  have h : (2 * (1 : R) + 1 - 1 ^ 2) * (1 ^ 2 - 1) = 0 :=
    qbeta_over_e0_numerator_at_one_eq_zero
  rw [h, zero_mul]

/-- The closed form `Q_β(q) = m_e · (2q + 1 − q²)(q + 1) / (2q³)` over `CommRing R`,
    carrying `2q³` as a unit `d3 : Rˣ`. -/
def Q_beta_closed {R : Type u} [CommRing R] (me q : R) (d3 : Rˣ)
    (_hd3 : (d3 : R) = 2 * q ^ 3) : R :=
  me * (2 * q + 1 - q ^ 2) * (q + 1) * (↑d3⁻¹ : R)

/-- The reciprocal `(E_0^{(N=0)}(q))⁻¹ = q(q − 1) / m_e` over `CommRing R`,
    carrying `m_e` as a unit `me : Rˣ`. -/
def inv_E0_N0 {R : Type u} [CommRing R] (me : Rˣ) (q : R) : R :=
  (↑me⁻¹ : R) * (q * (q - 1))

/-- **Ratio simplification `Q_β(q) / E_0^{(N=0)}(q) = S_N0(q)`.**
    Cancels `m_e` against `m_e⁻¹`, cancels one factor `q` against `2q³ = (2q²)·q`,
    and contracts `(q + 1)(q − 1) = q² − 1`, matching the first algebraic step of
    the narrative proof over any commutative ring. -/
theorem qbeta_mul_inv_e0_eq_S_N0 {R : Type u} [CommRing R]
    (me : Rˣ) (q : R) (d2 d3 : Rˣ)
    (hd2 : (d2 : R) = 2 * q ^ 2) (hd3 : (d3 : R) = 2 * q ^ 3) :
    Q_beta_closed (me : R) q d3 hd3 * inv_E0_N0 me q = S_N0 q d2 hd2 := by
  unfold Q_beta_closed inv_E0_N0 S_N0
  have hrel : (d3 : R) = (d2 : R) * q := by
    rw [hd3, hd2]
    ring
  have hqinv : q * (↑d3⁻¹ : R) = (↑d2⁻¹ : R) := by
    have h1 : (d2 : R) * (q * (↑d3⁻¹ : R)) = 1 := by
      calc
        (d2 : R) * (q * (↑d3⁻¹ : R)) = ((d2 : R) * q) * (↑d3⁻¹ : R) := by ring
        _ = (d3 : R) * (↑d3⁻¹ : R) := by rw [← hrel]
        _ = 1 := Units.mul_inv d3
    calc
      q * (↑d3⁻¹ : R) = ((↑d2⁻¹ : R) * (d2 : R)) * (q * (↑d3⁻¹ : R)) := by
        rw [Units.inv_mul, one_mul]
      _ = (↑d2⁻¹ : R) * ((d2 : R) * (q * (↑d3⁻¹ : R))) := by ring
      _ = (↑d2⁻¹ : R) * 1 := by rw [h1]
      _ = (↑d2⁻¹ : R) := mul_one _
  calc
    (me : R) * (2 * q + 1 - q ^ 2) * (q + 1) * (↑d3⁻¹ : R) * ((↑me⁻¹ : R) * (q * (q - 1)))
        = ((me : R) * (↑me⁻¹ : R)) * ((2 * q + 1 - q ^ 2) * ((q + 1) * (q - 1))) *
            (q * (↑d3⁻¹ : R)) := by ring
    _ = 1 * ((2 * q + 1 - q ^ 2) * (q ^ 2 - 1)) * (↑d2⁻¹ : R) := by
        rw [Units.mul_inv, hqinv]
        ring
    _ = (2 * q + 1 - q ^ 2) * (q ^ 2 - 1) * (↑d2⁻¹ : R) := by ring

/-- **Bundled proposition (`prop:q-beta-over-e0-classical-vanishing`).**
    Combines the ratio simplification `Q_β(q) · E_0(q)⁻¹ = S_N0(q)` with
    vanishing `S_N0(1) = 0` at the classical point `q = 1`. -/
theorem qbeta_over_e0_classical_vanishing {R : Type u} [CommRing R]
    (d1 : Rˣ) (hd1 : (d1 : R) = 2 * (1 : R) ^ 2) :
    (∀ (me : Rˣ) (q : R) (d2 d3 : Rˣ) (hd2 : (d2 : R) = 2 * q ^ 2)
        (hd3 : (d3 : R) = 2 * q ^ 3),
      Q_beta_closed (me : R) q d3 hd3 * inv_E0_N0 me q = S_N0 q d2 hd2) ∧
    S_N0 (1 : R) d1 hd1 = 0 :=
  ⟨fun me q d2 d3 hd2 hd3 => qbeta_mul_inv_e0_eq_S_N0 me q d2 d3 hd2 hd3,
   qbeta_over_e0_at_one_eq_zero d1 hd1⟩

end QOU.QBeta.OverE0ClassicalVanishing
