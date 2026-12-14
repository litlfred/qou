import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `QOU.QBeta.YoungChannelVertexAlgebraic` — Matrix-Free `[CommRing R]` Young-Channel `H₂(q)` Algebra

Stage-`T2` (`[CommRing R]`, zero `Matrix`, zero `[Field]`, zero `field_simp`, zero `ℝ`/`ℂ`)
algebraic core extracted from `QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertex`
(`qou-dk7p` / `qou-tnz0`).

Models the Jimbo `Ř` action on the weight-zero pair `(ud, du) ∈ R × R` by
`rCheckAct h (u, v) = (v, u + h * v)` and the `[2]_q`-cleared symmetric and antisymmetric
idempotent numerators `pSymClearedAct` (`Ř + q⁻¹`) and `pAntiClearedAct` (`q - Ř`), proving:
1. The Hecke quadratic relation `Ř² = h · Ř + 1` on `R × R`;
2. Cleared partition of unity `pSymCleared + pAntiCleared = (q + q⁻¹) · id`;
3. Diagonal entries and cleared state Gibbs weights `W_cleared(ud) = 2` and
   `W_cleared(du) = q² + q⁻²` whenever `q * q⁻¹ = 1`;
4. Cleared ratio-excess polynomial identities `(q² + q⁻²) - 2 = (q - q⁻¹)²` and
   `2 * q² - (q² + q⁻²) = (q - q⁻¹)(q + q⁻¹)`.
-/

namespace QOU.QBeta.YoungChannelVertex

section CommRingCore

variable {R : Type*} [CommRing R]

/-- Matrix-free Jimbo `Ř` endomorphism on `(ud, du) ∈ R × R`: `(u, v) ↦ (v, u + h * v)`. -/
def rCheckAct (h : R) (p : R × R) : R × R :=
  (p.2, p.1 + h * p.2)

/-- `[2]_q`-cleared symmetric projector numerator `(Ř + q⁻¹) (u, v)`. -/
def pSymClearedAct (q q_inv : R) (p : R × R) : R × R :=
  let r := rCheckAct (q - q_inv) p
  (r.1 + q_inv * p.1, r.2 + q_inv * p.2)

/-- `[2]_q`-cleared antisymmetric projector numerator `(q - Ř) (u, v)`. -/
def pAntiClearedAct (q q_inv : R) (p : R × R) : R × R :=
  let r := rCheckAct (q - q_inv) p
  (q * p.1 - r.1, q * p.2 - r.2)

/-- `rCheckAct h` satisfies the quadratic Hecke relation `Ř²(u, v) = h · Ř(u, v) + (u, v)`. -/
theorem rCheckAct_hecke (h u v : R) :
    rCheckAct h (rCheckAct h (u, v)) =
      (h * (rCheckAct h (u, v)).1 + u, h * (rCheckAct h (u, v)).2 + v) := by
  dsimp only [rCheckAct]
  exact Prod.ext (by ring) (by ring)

/-- Cleared partition of unity `(Ř + q⁻¹) + (q - Ř) = (q + q⁻¹) · id` on `R × R`. -/
theorem pSymCleared_add_pAntiCleared (q q_inv u v : R) :
    (pSymClearedAct q q_inv (u, v)).1 + (pAntiClearedAct q q_inv (u, v)).1 = (q + q_inv) * u ∧
      (pSymClearedAct q q_inv (u, v)).2 + (pAntiClearedAct q q_inv (u, v)).2 = (q + q_inv) * v := by
  dsimp only [pSymClearedAct, pAntiClearedAct, rCheckAct]
  exact ⟨by ring, by ring⟩

/-- Diagonal channel weights of `ud = (1, 0)` and `du = (0, 1)`. -/
theorem diag_ud_du_cleared (q q_inv : R) :
    (pSymClearedAct q q_inv (1, 0)).1 = q_inv ∧
      (pAntiClearedAct q q_inv (1, 0)).1 = q ∧
      (pSymClearedAct q q_inv (0, 1)).2 = q ∧
      (pAntiClearedAct q q_inv (0, 1)).2 = q_inv := by
  dsimp only [pSymClearedAct, pAntiClearedAct, rCheckAct]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- `[2]_q`-cleared channel Gibbs weights `q · P_sym(s, s) + q⁻¹ · P_anti(s, s)`:
`2` on `ud` and `q² + q⁻²` on `du` whenever `q * q_inv = 1`. -/
theorem weights_ud_du_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    q * (pSymClearedAct q q_inv (1, 0)).1 + q_inv * (pAntiClearedAct q q_inv (1, 0)).1 = 2 ∧
      q * (pSymClearedAct q q_inv (0, 1)).2 + q_inv * (pAntiClearedAct q q_inv (0, 1)).2 =
        q ^ 2 + q_inv ^ 2 := by
  dsimp only [pSymClearedAct, pAntiClearedAct, rCheckAct]
  refine ⟨?_, by ring⟩
  linear_combination 2 * hq

/-- Polynomial excess identities underlying `0 < ln((q² + q⁻²)/2) < 2 ln q` and
`ln((q² + q⁻²)/2) ≤ (q - q⁻¹)²/2`:
`(q² + q⁻²) - 2 = (q - q⁻¹)²` and `2 q² - (q² + q⁻²) = (q - q⁻¹)(q + q⁻¹)`. -/
theorem young_channel_excess_identities (q q_inv : R) (hq : q * q_inv = 1) :
    (q ^ 2 + q_inv ^ 2) - 2 = (q - q_inv) ^ 2 ∧
      2 * q ^ 2 - (q ^ 2 + q_inv ^ 2) = (q - q_inv) * (q + q_inv) := by
  refine ⟨?_, by ring⟩
  linear_combination 2 * hq

end CommRingCore

end QOU.QBeta.YoungChannelVertex
