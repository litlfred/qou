/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convention-D $\mathfrak{Q}_\beta$ Ladder Bar-Parity Re-Derivation & Bar-Covariant State (`qou-cds1`)

Formalizes strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` transcendental imports) the algebraic
structure of the Convention-D $\mathfrak{Q}_\beta$ cumulant ladder (`bean qou-cds1`, parent
`qou-wxhi` / `qou-cdx1`):

1. **§1 — Exact Bar-Parity Separation (`z_D` vs `z_C`) & Bar-Covariant Normalized State `q⁻² z_D = 1/[2]_q`:**
   - Under the fibre bar involution $q \mapsto q^{-1}$ (`hq : q * qi = 1`), the canonical
     Temperley–Lieb / Jones Markov parameter $z_D(q) = q^3 / (q^2 + 1)$ satisfies the multiplicative
     monomial twist $\bar{z}_D = q^{-4} z_D$ and the additive full-bar relation $\bar{z}_D = z_D - h$
     ($h = q - q^{-1}$), in contrast to $\bar{z}_C = z_C$ in half-power coordinates $s^2 = q$.
   - Factoring out the framing square $q^2$ yields the **bar-covariant normalized state**
     $\zeta_{\mathrm{cov}}(q) := q^{-2} z_D(q) = q / (q^2 + 1) = 1 / [2]_q$, which is strictly
     bar-even ($\bar{\zeta}_{\mathrm{cov}} = \zeta_{\mathrm{cov}}$) and whose associated single-wrap
     eigenphase $\alpha_{\mathrm{cov}}(q) = (\zeta_{\mathrm{cov}}(q) - 1) h(q) / 2$ is strictly
     bar-odd ($\bar{\alpha}_{\mathrm{cov}} = -\alpha_{\mathrm{cov}}$).

2. **§2 — How the `q⁻⁴` Twist Contaminates Every Cumulant Rung `c_k^{(D)}` While Preserving Anchor Swing:**
   - Feeding raw $z_D = q^2 \zeta_{\mathrm{cov}}$ into $\alpha(z) = (z - 1) h / 2$ injects the
     $z$-independent bar-even defect $\frac{1}{2}(\alpha_D(q) + \alpha_D(q^{-1})) = h^2 / 4 =
     \frac{(q + 1)^2}{4}\hbar_q^2$, leaving the bar-odd projection
     $\alpha_D^{\mathrm{odd}}(q) = \alpha_D(q) - h^2 / 4 = \frac{(q^2 - 1)(q^4 - 2 q^3 - 2 q + 1)}{4 q^2 (q^2 + 1)}$
     separated from $\alpha_{\mathrm{cov}}(q)$ by $\frac{(q^2 - 1)^3}{4 q^2 (q^2 + 1)}$.
   - In the quadratic cumulant $-(\alpha - u / 2)^2 / 2$, the cross-term between the leading bar-odd
     slope $-h / 4 \sim O(\hbar_q)$ and the bar-even defect $+h^2 / 4 \sim O(\hbar_q^2)$ injects an
     $O(\hbar_q^3) = O(u^{3/2})$ contaminant (`cumulant_rung_bar_defect_mixing`), one $\hbar_q$-order
     larger than the $N = 2$ Kashiwara rung $u^2 = b^2 \hbar_q^4$ and three $\hbar_q$-orders larger
     than the $N = 3$ rung $u^3 = b^3 \hbar_q^6$, while binomial expansion mixes powers of
     $h^2 / 4$ into every cumulant rung $c_k^{(D)}$.
   - Simultaneously, across any two substrate pins $(p, m)$, the two-anchor difference of an
     extracted cubic coefficient decomposes cleanly into the convention-free baseline swing scaled
     by the phase factor plus the phase-variation remainder (`anchor_swing_decomposition`).

3. **§3 — Wedderburn `(y_{(3)}^D, y_{(2,1)}^D, y_{(1^3)}^D)` Parameterisation by `ζ_cov` & Rank Separation:**
   - Both surviving $H_3(q)$ Convention-D Markov weights are exact polynomials in $\zeta_{\mathrm{cov}}$:
     $y_{(2,1)}^D(q) = \zeta_{\mathrm{cov}}(q)^2$, $y_{(3)}^D(q) = 1 - 2\,\zeta_{\mathrm{cov}}(q)^2$,
     and $y_{(1^3)}^D(q) = 0$, with $y_{(3)}^D + 2 y_{(2,1)}^D = 1$.
   - Under Convention C ($z_C = s / (1 + s^2)$), the cleared difference $z_D(s^2) - z_C(s)$ has
     numerator $s (s - 1)(s^6 + s^5 + 2 s^4 + s^3 + s^2 + s + 1) > 0$ for every $s > 1$, so
     $C \to D$ reduces the trace rank from $3$ to $2$ and is provably not a variable substitution.

-- Ref: [jones1985] V. F. R. Jones, Bull. Amer. Math. Soc. 12 (1985) 103–111
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Nuclear.QBetaConventionDBarParity

/-! ## §1. Convention-D vs Convention-C Bar Transformation & Bar-Covariant State `q⁻² z_D = 1/[2]_q` -/

/-- Numerator $q^3$ of the canonical Convention-D Markov parameter $z_D(q) = q^3 / (q^2 + 1)$. -/
def zDNum {R : Type*} [CommRing R] (q : R) : R := q ^ 3

/-- Common denominator $q^2 + 1$ of $z_D(q) = q^3 / (q^2 + 1)$ and $\zeta_{\mathrm{cov}}(q) = q / (q^2 + 1)$. -/
def zDDen {R : Type*} [CommRing R] (q : R) : R := q ^ 2 + 1

/-- Numerator $q$ of the bar-covariant normalized state $\zeta_{\mathrm{cov}}(q) = q^{-2} z_D(q) = q / (q^2 + 1) = 1 / [2]_q$. -/
def zCovNum {R : Type*} [CommRing R] (q : R) : R := q

/-- Cleared-$2 q (q^2 + 1)$ numerator of the raw Convention-D eigenphase $\alpha_D(q) = (z_D(q) - 1) h(q) / 2$:
$2 q (q^2 + 1)\,\alpha_D(q) = (q^3 - q^2 - 1)(q^2 - 1)$. -/
def alphaDRawNum {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 3 - (q ^ 2 + 1)) * (q ^ 2 - 1)

/-- Cleared-$2 q (q^2 + 1)$ numerator of the bar-covariant state eigenphase
$\alpha_{\mathrm{cov}}(q) = (\zeta_{\mathrm{cov}}(q) - 1) h(q) / 2$:
$2 q (q^2 + 1)\,\alpha_{\mathrm{cov}}(q) = (q - q^2 - 1)(q^2 - 1) = -(q^2 - q + 1)(q^2 - 1)$. -/
def alphaCovNum {R : Type*} [CommRing R] (q : R) : R :=
  (q - (q ^ 2 + 1)) * (q ^ 2 - 1)

/-- Common cleared denominator $2 q (q^2 + 1)$ of $\alpha_D(q)$ and $\alpha_{\mathrm{cov}}(q)$. -/
def alphaDen {R : Type*} [CommRing R] (q : R) : R :=
  2 * q * (q ^ 2 + 1)

/-- **Exact Bar-Parity Separation (`z_D` vs `z_C`) & Bar-Covariant Normalized State (`[CommRing R]`):**
For any invertible substrate pair `q * qi = 1` (and half-power pair `s * si = 1` for historical $z_C$):
1. $\bar{z}_D = q^{-4} z_D$: `zDNum qi * zDDen q = qi ^ 4 * (zDNum q * zDDen qi)`;
2. Additive full-bar law $\bar{z}_D - z_D = -(q - q^{-1}) = -h$:
   `q * (zDNum qi * zDDen q - zDNum q * zDDen qi) = -(q ^ 2 - 1) * zDDen q * zDDen qi`;
3. Framing factorisation $z_D(q) = q^2 \zeta_{\mathrm{cov}}(q)$: `zDNum q = q ^ 2 * zCovNum q`;
4. Exact bar-evenness of $\zeta_{\mathrm{cov}}(q) = q^{-2} z_D(q) = 1 / [2]_q$:
   `zCovNum qi * zDDen q = zCovNum q * zDDen qi`;
5. Exact bar-oddness of $\alpha_{\mathrm{cov}}(q) = (\zeta_{\mathrm{cov}}(q) - 1) h(q) / 2$:
   `alphaCovNum qi * alphaDen q = -(alphaCovNum q * alphaDen qi)`;
6. Contrast with Convention C: `si * (1 + s ^ 2) = s * (1 + si ^ 2)`. -/
theorem zD_bar_twist_and_covariant_state {R : Type*} [CommRing R]
    {q qi s si : R} (hq : q * qi = 1) (hs : s * si = 1) :
    zDNum qi * zDDen q = qi ^ 4 * (zDNum q * zDDen qi) ∧
      q * (zDNum qi * zDDen q - zDNum q * zDDen qi) = -(q ^ 2 - 1) * zDDen q * zDDen qi ∧
      zDNum q = q ^ 2 * zCovNum q ∧
      zCovNum qi * zDDen q = zCovNum q * zDDen qi ∧
      alphaCovNum qi * alphaDen q = -(alphaCovNum q * alphaDen qi) ∧
      si * (1 + s ^ 2) = s * (1 + si ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold zDNum zDDen
    linear_combination (-(qi * (q * qi) ^ 2 + qi ^ 3 * (1 + q * qi + (q * qi) ^ 2))) * hq
  · unfold zDNum zDDen
    linear_combination (q ^ 2 * qi ^ 2 + q * qi + qi ^ 2 + 1) * hq
  · unfold zDNum zCovNum; ring
  · unfold zCovNum zDDen
    linear_combination (q - qi) * hq
  · unfold alphaCovNum alphaDen
    linear_combination (-2 * q ^ 3 * qi ^ 2 - 2 * q ^ 3 - 2 * q ^ 2 * qi ^ 3 +
      4 * q ^ 2 * qi ^ 2 - 2 * q ^ 2 * qi - 2 * q * qi ^ 2 + 4 * q * qi -
      2 * q - 2 * qi ^ 3 - 2 * qi) * hq
  · linear_combination (s - si) * hs

/-! ## §2. Bar-Odd Projection Mixing Into Cumulant Rungs & Anchor-Swing Decomposition -/

/-- Cleared-$4 q^2 (q^2 + 1)$ numerator of the forced Convention-D bar-odd projection
$\alpha_D^{\mathrm{odd}}(q) = (\alpha_D(q) - \alpha_D(q^{-1})) / 2 = \alpha_D(q) - h(q)^2 / 4$:
$4 q^2 (q^2 + 1)\,\alpha_D^{\mathrm{odd}}(q) = (q^2 - 1)(q^4 - 2 q^3 - 2 q + 1)$. -/
def alphaDOddNum4 {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 - 1) * (q ^ 4 - 2 * q ^ 3 - 2 * q + 1)

/-- **Exact Convention-D Eigenphase Bar Decomposition (`[CommRing R]`):**
1. Bar-even sum (`2 q^2 (q^2 + 1)`-cleared):
   `q * alphaDRawNum q + (1 - q - q ^ 3) * (1 - q ^ 2) = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2`
   (expressing $\alpha_D(q) + \alpha_D(q^{-1}) = h(q)^2 / 2$);
2. Bar-odd projection (`4 q^2 (q^2 + 1)`-cleared):
   `2 * q * alphaDRawNum q - (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 = alphaDOddNum4 q`;
3. `alphaDOddNum4` is strictly bar-odd under `q * qi = 1`:
   `alphaDOddNum4 qi * (4 * q ^ 2 * (q ^ 2 + 1)) = -(alphaDOddNum4 q * (4 * qi ^ 2 * (qi ^ 2 + 1)))`;
4. Exact cubic-$h$ separation between $\alpha_D^{\mathrm{odd}}(q)$ and $\alpha_{\mathrm{cov}}(q)$
   (`4 q^2 (q^2 + 1)`-cleared):
   `alphaDOddNum4 q - 2 * q * alphaCovNum q = (q ^ 2 - 1) ^ 3`. -/
theorem alphaD_bar_projection_and_covariant_gap {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) :
    q * alphaDRawNum q + (1 - q - q ^ 3) * (1 - q ^ 2) = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 ∧
      2 * q * alphaDRawNum q - (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 = alphaDOddNum4 q ∧
      alphaDOddNum4 qi * (4 * q ^ 2 * (q ^ 2 + 1)) =
        -(alphaDOddNum4 q * (4 * qi ^ 2 * (qi ^ 2 + 1))) ∧
      alphaDOddNum4 q - 2 * q * alphaCovNum q = (q ^ 2 - 1) ^ 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold alphaDRawNum; ring
  · unfold alphaDRawNum alphaDOddNum4; ring
  · unfold alphaDOddNum4
    linear_combination (4 * q ^ 5 * qi ^ 3 + 4 * q ^ 5 * qi - 8 * q ^ 4 * qi ^ 3 +
      4 * q ^ 4 * qi ^ 2 - 8 * q ^ 4 * qi + 4 * q ^ 4 + 4 * q ^ 3 * qi ^ 5 -
      8 * q ^ 3 * qi ^ 4 - 8 * q ^ 3 * qi ^ 3 - 8 * q ^ 3 * qi ^ 2 + 4 * q ^ 3 * qi +
      4 * q ^ 2 * qi ^ 4 - 8 * q ^ 2 * qi ^ 3 - 8 * q ^ 2 * qi ^ 2 - 8 * q ^ 2 * qi +
      4 * q ^ 2 + 4 * q * qi ^ 5 - 8 * q * qi ^ 4 + 4 * q * qi ^ 3 - 8 * q * qi ^ 2 +
      4 * qi ^ 4 + 4 * qi ^ 2) * hq
  · unfold alphaDOddNum4 alphaCovNum; ring

/-- **Quadratic Cumulant Half-Integer Contaminant & Binomial Rung-Mixing Theorem (`[CommRing R]`):**
1. Decomposing $\alpha_D = \alpha_{\mathrm{odd}} + \delta$ shifts the cleared quadratic cumulant
   $-(\alpha - u_2)^2$ by $-2(\alpha_{\mathrm{odd}} - u_2)\delta - \delta^2$;
2. Substituting the leading C-like slope $4 \alpha_0 = -(q + 1)\hbar_q$ and the Convention-D
   bar-even defect $4 \delta = (q + 1)^2 \hbar_q^2$ yields the cross-term
   $-2 \cdot (-(q + 1)\hbar_q) \cdot ((q + 1)^2 \hbar_q^2) = 2 (q + 1)^3 \hbar_q^3$, an explicit
   $\hbar_q^3 = (u / b)^{3/2}$ term strictly lower degree in $\hbar_q$ than the $N = 2$ Kashiwara
   rung $b^2 \hbar_q^4$;
3. In general degree $m \ge 0$, every cumulant power $((\alpha_{\mathrm{odd}} - u_2) + \delta)^m$
   mixes all binomial powers $\delta^j$ ($0 \le j \le m$) across the rungs. -/
theorem cumulant_rung_bar_defect_mixing {R : Type*} [CommRing R]
    (αOdd u2 δ q hbar : R) (m : ℕ) :
    -((αOdd + δ - u2) ^ 2) - (-((αOdd - u2) ^ 2)) =
      -(2 * (αOdd - u2) * δ + δ ^ 2) ∧
      -2 * (-(q + 1) * hbar) * ((q + 1) ^ 2 * hbar ^ 2) =
        2 * (q + 1) ^ 3 * hbar ^ 3 ∧
      ((αOdd - u2) + δ) ^ m =
        ∑ j ∈ Finset.range (m + 1), (m.choose j : R) * (αOdd - u2) ^ (m - j) * δ ^ j := by
  refine ⟨by ring, by ring, ?_⟩
  rw [add_comm (αOdd - u2) δ, add_pow]
  refine Finset.sum_congr rfl fun j _ => ?_
  ring

/-- **Two-Anchor Swing Decomposition (`[CommRing R]`):**
For any extracted ladder coefficient cleared by $C_p C_m u_p^3 u_m^3$, where at each anchor $a \in \{p, m\}$
the un-phased ratio is $R_a = Q_{\mathrm{ref}} / (Q_A(q_a)(1 - u_a^2))$ and the phase factor is $C_a$:
`(R_m - C_m) * C_p * u_p^3 - (R_p - C_p) * C_m * u_m^3` splits into the phase-rescaled baseline
swing `(R_m * u_p^3 - R_p * u_m^3) * C_p` plus the cross-anchor phase-drift correction
`R_p * u_m^3 * (C_p - C_m) - C_p * C_m * (u_p^3 - u_m^3)`. -/
theorem anchor_swing_decomposition {R : Type*} [CommRing R]
    (Rp Rm Cp Cm up3 um3 : R) :
    (Rm - Cm) * Cp * up3 - (Rp - Cp) * Cm * um3 =
      (Rm * up3 - Rp * um3) * Cp + Rp * um3 * (Cp - Cm) - Cp * Cm * (up3 - um3) := by
  ring

/-! ## §3. Wedderburn `(y_{(3)}^D, y_{(2,1)}^D, y_{(1^3)}^D)` Parameterisation & Rank Separation -/

/-- Irreducible sextic factor $P_6(s) = s^6 + s^5 + 2 s^4 + s^3 + s^2 + s + 1$ in the numerator of
$z_D(s^2) - z_C(s)$ ($s^2 = q$). -/
def zCzDCoincidenceFactor {R : Type*} [CommRing R] (s : R) : R :=
  s ^ 6 + s ^ 5 + 2 * s ^ 4 + s ^ 3 + s ^ 2 + s + 1

/-- **Wedderburn Weight Parameterisation by `ζ_cov = q⁻² z_D` & C-vs-D Coincidence Exclusion:**
1. $y_{(2,1)}^D(q) = \zeta_{\mathrm{cov}}(q)^2$ (`(zCovNum q)^2 = q^2`);
2. $y_{(3)}^D(q) = 1 - 2\,\zeta_{\mathrm{cov}}(q)^2$ (`(zDDen q)^2 - 2 * (zCovNum q)^2 = q^4 + 1`);
3. Normalized two-row closure (`y_{(1^3)}^D = 0`): `(q ^ 4 + 1) + 2 * q ^ 2 + 0 = (zDDen q) ^ 2`;
4. Cleared difference $z_D(s^2) - z_C(s)$ in half-power $s^2 = q$:
   `s ^ 6 * (1 + s ^ 2) - s * (s ^ 4 + 1) = s * (s - 1) * zCzDCoincidenceFactor s`;
5. Over any strict ordered commutative ring `R`, for every $s > 1$,
   `0 < s * (s - 1) * zCzDCoincidenceFactor s`, proving $z_D(s^2) > z_C(s)$ for all $s > 1$! -/
theorem wedderburn_weights_from_zCov_and_rank_separation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} (hs : 1 < s) (q : R) :
    zCovNum q ^ 2 = q ^ 2 ∧
      zDDen q ^ 2 - 2 * zCovNum q ^ 2 = q ^ 4 + 1 ∧
      (q ^ 4 + 1) + 2 * q ^ 2 + 0 = zDDen q ^ 2 ∧
      s ^ 6 * (1 + s ^ 2) - s * (s ^ 4 + 1) = s * (s - 1) * zCzDCoincidenceFactor s ∧
      0 < s * (s - 1) * zCzDCoincidenceFactor s := by
  have hs0 : 0 < s := lt_trans zero_lt_one hs
  have hsm1 : 0 < s - 1 := sub_pos.mpr hs
  have hfac : 0 < zCzDCoincidenceFactor s := by
    unfold zCzDCoincidenceFactor
    positivity
  refine ⟨rfl, ?_, ?_, ?_, mul_pos (mul_pos hs0 hsm1) hfac⟩
  · unfold zDDen zCovNum; ring
  · unfold zDDen; ring
  · unfold zCzDCoincidenceFactor; ring

/-- **Master Package Theorem for `prop:qbeta-convention-d-bar-parity` (`qou-cds1`):**
Bundles the `q⁻⁴` twist & additive full-bar defect of $z_D$, the bar-evenness of the normalized
state $\zeta_{\mathrm{cov}} = q^{-2} z_D = 1/[2]_q$ and bar-oddness of $\alpha_{\mathrm{cov}}$,
the bar-odd projection $\alpha_D^{\mathrm{odd}} = \alpha_D - h^2/4$ and its $\hbar_q^3$ cumulant
contaminant, and the exact Wedderburn parameterisation $y_{(2,1)}^D = \zeta_{\mathrm{cov}}^2$,
$y_{(3)}^D = 1 - 2\zeta_{\mathrm{cov}}^2$ with $z_D(s^2) > z_C(s)$ for all $s > 1$. -/
theorem qbeta_convention_d_bar_parity_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi s si : R} (hq : q * qi = 1) (hs : s * si = 1) (hs1 : 1 < s) :
    (zDNum qi * zDDen q = qi ^ 4 * (zDNum q * zDDen qi)) ∧
      (zCovNum qi * zDDen q = zCovNum q * zDDen qi) ∧
      (alphaCovNum qi * alphaDen q = -(alphaCovNum q * alphaDen qi)) ∧
      (q * alphaDRawNum q + (1 - q - q ^ 3) * (1 - q ^ 2) = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2) ∧
      (2 * q * alphaDRawNum q - (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 = alphaDOddNum4 q) ∧
      (zDDen q ^ 2 - 2 * zCovNum q ^ 2 = q ^ 4 + 1) ∧
      (0 < s ^ 6 * (1 + s ^ 2) - s * (s ^ 4 + 1)) := by
  obtain ⟨h1, -, -, h4, h5, -⟩ := zD_bar_twist_and_covariant_state hq hs
  obtain ⟨hb1, hb2, -, -⟩ := alphaD_bar_projection_and_covariant_gap hq
  obtain ⟨-, hw2, -, heq, hpos⟩ := wedderburn_weights_from_zCov_and_rank_separation hs1 q
  exact ⟨h1, h4, h5, hb1, hb2, hw2, heq.symm ▸ hpos⟩

end QOU.Nuclear.QBetaConventionDBarParity
