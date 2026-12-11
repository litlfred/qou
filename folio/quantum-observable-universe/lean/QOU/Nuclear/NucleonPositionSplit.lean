import QOU.Nuclear.FlavourC1LabelledTrace

/-!
# Four, six or eight nucleon observables: the position-resolved split

Owner questions (Dec 4 2026, 23:43Z): "Don't we need six observables not four", "Or eight
observables?", "prove what you can". Front G, thread "Research flavour C1 from the labelled trace".

## Human-readable statement

On `(C²)^{⊗3}` the tensor basis has `8 = 2³` states: `uuu`, `uud, udu, duu` (`W_p`),
`udd, dud, ddu` (`W_n`), `ddd`. Three ways to read a word `M` on them:

* **4 (weight sectors).** Sector traces `tr_{uuu}, tr_{W_p}, tr_{W_n}, tr_{ddd}`. These are traces,
  so they only see the two `H₃` blocks: on `V^⊗3` every trace is `y₃χ₍₃₎ + y₂₁χ₍₂,₁₎`
  (`FlavourC1LabelledTrace.refined_equal_blocks`). Two independent numbers per word, and
  `tr_{W_p} = tr_{W_n}` (flavour-blind).
* **6 (position-resolved nucleon states).** The six diagonal entries of `V³` on `W_p ⊕ W_n`, one
  per state, i.e. per (flavour of the odd quark, position of the odd quark). These are not traces:
  they are invariant under the torus (`K`-weights, diagonal conjugation) but not under all of `H₃`.
  They are **new flavour observables**: pairing p and n states with the odd quark at the same
  position, the plain differences are non-zero, `q⁶·(n − p) = (q² − 1)⁴·(1, −(q⁴ + 1), q⁴)` at
  positions 1, 2, 3 (`posDiff₁`, `posDiff₂`, `posDiff₃`), and they **sum to zero**
  (`posDiff_sum_zero`), which is why the four-sector traces cannot see them. So 3 − 1 = 2 new
  independent numbers on `V³` beyond the two block weights.
* **8 (all basis states).** The two extra states `uuu`, `ddd` are one-dimensional (the `(3)`
  block, Δ⁺⁺ and Δ⁻ charges); every γγ word `V^k` acts on them by `1` (`deltaSector_V_pow`). They
  add only `χ₍₃₎ = 1`, no new information on γγ words.

Bar involution `q ↔ q⁻¹` reverses positions: `uud ↔ duu`, `udd ↔ ddu`, and fixes `udu`, `dud`
(`bar_uud_duu`, `bar_udd_ddu`, `bar_dud`, `bar_udu`).

Nothing is wired; no definition or content block changes here. Over a commutative ring with `q` a
unit (`qi = q⁻¹`), certificates by sympy Gröbner reduction. No `sorry`, no axiom, no `ℝ`.

-- Ref: [leitner2026] docs/audits/2026-12-04-flavour-c1-labelled-trace.md
-/

namespace QOU.QBeta.NucleonPositionSplit

open Matrix
open QOU.QBeta.FlavourC1LabelledTrace

variable {R : Type*} [CommRing R]

/-! ## Diagonal entries of `V³` on `W_p = ⟨uud, udu, duu⟩` and `W_n = ⟨udd, dud, ddu⟩` -/

theorem uud_poly (q qi : R) : (V3A q qi) 0 0 = -q^6 + 3*q^5*qi - 3*q^4*qi^2 + q^3*qi^3 + q*qi := by
  simp [V3A, VA, Ap1, Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- Diagonal entry of `V³` at `uud`: `q^0·⟨uud|V³|uud⟩ = -q^6 + 3*q^4 - 3*q^2 + 2`. -/
theorem uud_eq (q qi : R) (hq : q * qi = 1) : q ^ 0 * (V3A q qi) 0 0 = -q^6 + 3*q^4 - 3*q^2 + 2 := by
  rw [uud_poly]
  linear_combination (3*q^4 - 3*q^3*qi + q^2*qi^2 - 3*q^2 + q*qi + 2) * hq

theorem udu_poly (q qi : R) : (V3A q qi) 1 1 = q*qi := by
  simp [V3A, VA, Ap1, Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- Diagonal entry of `V³` at `udu`: `q^0·⟨udu|V³|udu⟩ = 1`. -/
theorem udu_eq (q qi : R) (hq : q * qi = 1) : q ^ 0 * (V3A q qi) 1 1 = 1 := by
  rw [udu_poly]
  linear_combination (1) * hq

theorem duu_poly (q qi : R) : (V3A q qi) 2 2 = q^3*qi^3 - 3*q^2*qi^4 + 3*q*qi^5 + q*qi - qi^6 := by
  simp [V3A, VA, Ap1, Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- Diagonal entry of `V³` at `duu`: `q^6·⟨duu|V³|duu⟩ = 2*q^6 - 3*q^4 + 3*q^2 - 1`. -/
theorem duu_eq (q qi : R) (hq : q * qi = 1) : q ^ 6 * (V3A q qi) 2 2 = 2*q^6 - 3*q^4 + 3*q^2 - 1 := by
  rw [duu_poly]
  linear_combination (q^8*qi^2 - 3*q^7*qi^3 + q^7*qi + 3*q^6*qi^4 - 3*q^6*qi^2 + 2*q^6 - q^5*qi^5 + 3*q^5*qi^3 - 3*q^5*qi - q^4*qi^4 + 3*q^4*qi^2 - 3*q^4 - q^3*qi^3 + 3*q^3*qi - q^2*qi^2 + 3*q^2 - q*qi - 1) * hq

theorem udd_poly (q qi : R) : (V3B q qi) 0 0 = q^3*qi - 3*q^2*qi^2 + 3*q*qi^3 + q*qi - qi^4 := by
  simp [V3B, VB, Bn1, Bn2Inv, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- Diagonal entry of `V³` at `udd`: `q^4·⟨udd|V³|udd⟩ = q^6 - 2*q^4 + 3*q^2 - 1`. -/
theorem udd_eq (q qi : R) (hq : q * qi = 1) : q ^ 4 * (V3B q qi) 0 0 = q^6 - 2*q^4 + 3*q^2 - 1 := by
  rw [udd_poly]
  linear_combination (q^6 - 3*q^5*qi + 3*q^4*qi^2 - 2*q^4 - q^3*qi^3 + 3*q^3*qi - q^2*qi^2 + 3*q^2 - q*qi - 1) * hq

theorem dud_poly (q qi : R) : (V3B q qi) 1 1 = -q^6 + 6*q^5*qi - 15*q^4*qi^2 - 2*q^4 + 20*q^3*qi^3 + 8*q^3*qi - 15*q^2*qi^4 - 12*q^2*qi^2 + 6*q*qi^5 + 8*q*qi^3 + q*qi - qi^6 - 2*qi^4 := by
  simp [V3B, VB, Bn1, Bn2Inv, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- Diagonal entry of `V³` at `dud`: `q^6·⟨dud|V³|dud⟩ = -q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1`. -/
theorem dud_eq (q qi : R) (hq : q * qi = 1) : q ^ 6 * (V3B q qi) 1 1 = -q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1 := by
  rw [dud_poly]
  linear_combination (6*q^10 - 15*q^9*qi + 20*q^8*qi^2 - 7*q^8 - 15*q^7*qi^3 + 8*q^7*qi + 6*q^6*qi^4 - 7*q^6*qi^2 + 9*q^6 - q^5*qi^5 + 4*q^5*qi^3 - 7*q^5*qi - q^4*qi^4 + 4*q^4*qi^2 - 7*q^4 - q^3*qi^3 + 4*q^3*qi - q^2*qi^2 + 4*q^2 - q*qi - 1) * hq

theorem ddu_poly (q qi : R) : (V3B q qi) 2 2 = -q^4 + 3*q^3*qi - 3*q^2*qi^2 + q*qi^3 + q*qi := by
  simp [V3B, VB, Bn1, Bn2Inv, Matrix.mul_apply, Fin.sum_univ_three]
  ring

/-- Diagonal entry of `V³` at `ddu`: `q^2·⟨ddu|V³|ddu⟩ = -q^6 + 3*q^4 - 2*q^2 + 1`. -/
theorem ddu_eq (q qi : R) (hq : q * qi = 1) : q ^ 2 * (V3B q qi) 2 2 = -q^6 + 3*q^4 - 2*q^2 + 1 := by
  rw [ddu_poly]
  linear_combination (3*q^4 - 3*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1) * hq

/-! ## Six: position-resolved flavour differences -/

/-- Odd quark at position 1 (`duu` vs `udd`): `q⁶·(udd − duu) = (q² − 1)⁴`. -/
theorem posDiff₁ (q qi : R) (hq : q * qi = 1) :
    q ^ 6 * ((V3B q qi) 0 0 - (V3A q qi) 2 2) = (q ^ 2 - 1) ^ 4 := by
  linear_combination q ^ 2 * udd_eq q qi hq - duu_eq q qi hq

/-- Odd quark at position 2 (`udu` vs `dud`): `q⁶·(dud − udu) = −(q² − 1)⁴(q⁴ + 1)`. -/
theorem posDiff₂ (q qi : R) (hq : q * qi = 1) :
    q ^ 6 * ((V3B q qi) 1 1 - (V3A q qi) 1 1) = -(q ^ 2 - 1) ^ 4 * (q ^ 4 + 1) := by
  linear_combination dud_eq q qi hq - q ^ 6 * udu_eq q qi hq

/-- Odd quark at position 3 (`uud` vs `ddu`): `q⁶·(ddu − uud) = q⁴(q² − 1)⁴`. -/
theorem posDiff₃ (q qi : R) (hq : q * qi = 1) :
    q ^ 6 * ((V3B q qi) 2 2 - (V3A q qi) 0 0) = q ^ 4 * (q ^ 2 - 1) ^ 4 := by
  linear_combination q ^ 4 * ddu_eq q qi hq - q ^ 6 * uud_eq q qi hq

/-- **The three position differences sum to zero**, which is the flavour-blindness of the
sector traces (`tr_{W_n}(V³) = tr_{W_p}(V³)`), seen position by position. -/
theorem posDiff_sum_zero (q qi : R) (hq : q * qi = 1) :
    ((V3B q qi) 0 0 - (V3A q qi) 2 2) + ((V3B q qi) 1 1 - (V3A q qi) 1 1) +
      ((V3B q qi) 2 2 - (V3A q qi) 0 0) = 0 := by
  have h := trace_V3B_eq_V3A q qi hq
  simp only [Matrix.trace_fin_three] at h
  linear_combination h

/-- **The six carry information beyond the traces**: the position-1 difference vanishes only
if `(q² − 1)⁴ = 0` (so never for `q² ≠ 1` over a domain). -/
theorem posDiff₁_ne_zero (q qi : R) (hq : q * qi = 1)
    (h : (V3B q qi) 0 0 - (V3A q qi) 2 2 = 0) : (q ^ 2 - 1) ^ 4 = 0 := by
  rw [← posDiff₁ q qi hq, h, mul_zero]

/-! ## Eight: the Δ sectors add nothing on γγ words -/

/-- On the one-dimensional sectors `uuu`, `ddd` every generator acts by `q` and its inverse by
`qi`, so `V = σ₀σ₁⁻¹` acts by `q·qi = 1` and every γγ word `V^k` by `1`. -/
theorem deltaSector_V_pow (q qi : R) (hq : q * qi = 1) (k : ℕ) : (q * qi) ^ k = 1 := by
  rw [hq, one_pow]

/-! ## Bar involution reverses positions -/

theorem bar_uud_duu (q qi : R) : (V3A qi q) 0 0 = (V3A q qi) 2 2 := by
  rw [uud_poly, duu_poly]; ring

theorem bar_udu (q qi : R) : (V3A qi q) 1 1 = (V3A q qi) 1 1 := by
  rw [udu_poly, udu_poly]; ring

theorem bar_udd_ddu (q qi : R) : (V3B qi q) 0 0 = (V3B q qi) 2 2 := by
  rw [udd_poly, ddu_poly]; ring

theorem bar_dud (q qi : R) : (V3B qi q) 1 1 = (V3B q qi) 1 1 := by
  rw [dud_poly, dud_poly]; ring

end QOU.QBeta.NucleonPositionSplit
