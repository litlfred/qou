import MathlibExt.OrbitCount
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Cast.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The four candidate words for the bond between two nucleons, over `[CommRing R]` & ordered fields

Owner, 2026-11-29: *"Explore all the options. See what we can derive formalize first"*.
Audit: `docs/audits/2026-11-29-bond-word-options-formalised.md`.

All algebraic, permutation-combinatorial, and ordered-field sign/window results live here with
**`0` `ℝ` imports** and **`0` `noncomputable` declarations**:

1. **Two-strand convention-D trace & `[CommRing A]` letter algebra** (§1): `tr2_cleared`, `tr2`,
   `tr2_one`, `tr2_sigma`, `tr2_cupcap`, `tr2_Tz`, `tr2_sigma_sq`, `tr2_cupcap_add_Tz`,
   `tr2_mirror`, and `cupcap_and_Tz_algebra`.
2. **Interface reduction** (§2): `OneStrandLaw`, `ratio_eq_tr2` over `[Field F]`.
3. **Rational `q = 1` limits & permutation combinatorics** (§3–§4): `tr2_at_one`,
   `classicalTraceQ`, `classicalTraceQ_transposition`, `orbitDefect_eq_zero_iff`,
   `merges_even_of_sign_one`, `optionA_excludes_V3`, `bondB10`, `bondB10rev`, `bondB10_merges_two`,
   `interface_crossing_merges_one`, `classicalTraceQ_bondB10`.
4. **Computable ordered-field Reading-3 certificate for `T` and `B10` window/tie** (§5–§6):
   `t1Factored`, `tzLevel4Block22`, `t1Factored_eq`, `tzLevel4Block22_eq`, `t1Factored_pos`,
   `tz_fails_reading3`, `tz_block22_pos_mirror`, `b10Block33`, `b10Block33_window`, `r2B10`,
   `r2B10rev`, `b10_tie` — proved computably over **every** `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`.

(The `Real.log` / `classicalLogBinding` corollaries live in
`QOU.Transcendental.Nuclear.BondWordOptionsReal`.)
-/

namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm QOU.MassTheory

set_option maxRecDepth 20000

/-! ## 1. The two-strand convention-D trace -/

/-- **Denominator-free `[CommRing R]` two-strand trace numerator**:
for `q * qi = 1`, `(q² + 1 + qi²) * (a + b * q) + (a - b * qi) = a * (q + qi)² + b * q² * (q + qi)`. -/
theorem tr2_cleared {R : Type*} [CommRing R] (q qi a b : R) (hq : q * qi = 1) :
    (q ^ 2 + 1 + qi ^ 2) * (a + b * q) + (a - b * qi) =
      a * (q + qi) ^ 2 + b * q ^ 2 * (q + qi) := by
  linear_combination (b * qi - 2 * a - b * q) * hq

section TwoStrand

variable {F : Type*} [CommRing F]

local notation "inv" => Ring.inverse

/-- Convention-D trace of `a·1 + b·σ` on two strands: `y_(2) χ_(2) + y_(1,1) χ_(1,1)` with
`y_(2) = [3]/[2]²`, `y_(1,1) = 1/[2]²`, `χ_(2)(σ) = q`, `χ_(1,1)(σ) = −q⁻¹`
(`⁻¹` and division are `Ring.inverse`, §7c). -/
noncomputable def tr2 (q a b : F) : F :=
  ((q ^ 2 + 1 + inv q ^ 2) * (a + b * q) + (a - b * inv q)) * inv ((q + inv q) ^ 2)

variable {q : F}

/-- `[2]_q = q + q⁻¹` is a unit when `q` and `q² + 1` are. -/
theorem qtwo_unit (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) : IsUnit (q + inv q) := by
  have : q + inv q = (q ^ 2 + 1) * inv q := by
    linear_combination (-q) * Ring.mul_inverse_cancel _ hq
  rw [this]; exact h2.mul hq.ringInverse

theorem tr2_linear (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (a b : F) :
    tr2 q a b = a * tr2 q 1 0 + b * tr2 q 0 1 := by
  unfold tr2
  ring

/-- `tr₂(1) = 1`. -/
theorem tr2_one (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) : tr2 q 1 0 = 1 := by
  have e := Ring.mul_inverse_cancel _ hq
  have es := Ring.mul_inverse_cancel _ ((qtwo_unit hq h2).pow 2)
  unfold tr2
  · linear_combination (-q^3*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 2*q^2*Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 2*q*Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q*Ring.inverse q - Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 2*Ring.inverse ((q + Ring.inverse q) ^ 2) + 1) * e
      + (q^2*Ring.inverse q^2) * es

/-- **`r₂(σ) = z_D = q³/(q²+1)`** (option B7, the bare crossing). -/
theorem tr2_sigma (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tr2 q 0 1 = q ^ 3 * inv (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have es := Ring.mul_inverse_cancel _ ((qtwo_unit hq h2).pow 2)
  unfold tr2
  · linear_combination (-2*q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^4*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^4*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^3*Ring.inverse (q ^ 2 + 1) - q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^2*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)) * e
      + (-q^2*Ring.inverse q^2*(q^5*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^3*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse (q ^ 2 + 1) + q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q*Ring.inverse ((q + Ring.inverse q) ^ 2) - Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2))) * e2 + (q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*(q^2
      + 1)) * es

/-- **`r₂(e) = 1/[2]_q`** for the cup–cap `e = q − σ` (option D). -/
theorem tr2_cupcap (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tr2 q q (-1) = inv (q + inv q) := by
  have e := Ring.mul_inverse_cancel _ hq
  have es1 := Ring.mul_inverse_cancel _ (qtwo_unit hq h2)
  have es := Ring.mul_inverse_cancel _ ((qtwo_unit hq h2).pow 2)
  unfold tr2
  · linear_combination (-q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + Ring.inverse (q + Ring.inverse q)) * e + (-q*Ring.inverse q*(q^2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q*Ring.inverse q*Ring.inverse (q + Ring.inverse q)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse (q + Ring.inverse q))) * es1
      + (q*Ring.inverse q*Ring.inverse (q + Ring.inverse q)^2*(q + Ring.inverse q)) * es

/-- **`r₂(σ − h/2) = z_D − h/2 = (q⁴+1)/(2q(q²+1))`** (option C). -/
theorem tr2_Tz (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h2' : IsUnit (2 : F)) :
    tr2 q (-(q - inv q) * inv 2) 1 = (q ^ 4 + 1) * (inv 2 * inv q * inv (q ^ 2 + 1)) ∧
    tr2 q (-(q - inv q) * inv 2) 1 = tr2 q 0 1 - (q - inv q) * inv 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have et := Ring.mul_inverse_cancel _ h2'
  have es := Ring.mul_inverse_cancel _ ((qtwo_unit hq h2).pow 2)
  unfold tr2
  constructor
  · linear_combination (-q^8*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 2*q^7*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^6*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^6*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2
      + q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2
      + q^5*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^5*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^4*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^4*Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2
      + q^4*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^4*Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse q^4*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse q^4*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2) - q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse q^5*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^2*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2 - q^2*Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse q^4*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2 - q*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2 - 2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)) * e
      + (-q^3*Ring.inverse q^3*(q^6*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^4*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^4*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2 - q^3*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse ((q + Ring.inverse q) ^ 2) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q*Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 2*q*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q*Ring.inverse ((q + Ring.inverse q) ^ 2) + Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2
      + 2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2))) * e2
      + (-q^3*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*(q^2
      + 1)*(q^6*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*q^5*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^4*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2
      + q^3*Ring.inverse ((q + Ring.inverse q) ^ 2) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q*Ring.inverse ((q + Ring.inverse q) ^ 2) + Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse 2 - Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2))) * et
      + (2*q^3*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse 2^2*(q^2 + 1)*(q^4
      + 1)) * es
  · linear_combination (Ring.inverse 2*(q
      - Ring.inverse q)*(q^4*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q^3*Ring.inverse q^3*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^2*Ring.inverse q^4*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 2*q^2*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2) - q^2*Ring.inverse q^2
      + q^2*Ring.inverse ((q + Ring.inverse q) ^ 2) + q*Ring.inverse q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*q*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse q + Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*Ring.inverse ((q + Ring.inverse q) ^ 2) - 1)) * e
      + (q^3*Ring.inverse q^3*Ring.inverse 2*(q - Ring.inverse q)*(q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*q*Ring.inverse q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2) - 1)) * et
      + (-2*q^3*Ring.inverse q^3*Ring.inverse 2^2*(q - Ring.inverse q)) * es

/-- `r₂(σ²) = 1 + h z_D` (option B5), from `σ² = hσ + 1`. -/
theorem tr2_sigma_sq (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tr2 q 1 (q - inv q) = 1 + (q - inv q) * (q ^ 3 * inv (q ^ 2 + 1)) := by
  rw [tr2_linear hq h2, tr2_one hq h2, tr2_sigma hq h2]; ring

/-- **Options C and D are affinely tied**: `e + T = [2]/2`, so `r₂(e) + r₂(T) = [2]/2`. -/
theorem tr2_cupcap_add_Tz (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h2' : IsUnit (2 : F)) :
    tr2 q q (-1) + tr2 q (-(q - inv q) * inv 2) 1 = (q + inv q) * inv 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  have et := Ring.mul_inverse_cancel _ h2'
  have es := Ring.mul_inverse_cancel _ ((qtwo_unit hq h2).pow 2)
  unfold tr2
  · linear_combination (q^5*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^5*Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 3*q^4*Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^4*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^4*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse q^4*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse q^4*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse q^2*Ring.inverse 2 - 2*q^3*Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse q^5*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q^2*Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2)
      + q^2*Ring.inverse q^3*Ring.inverse 2 - q^2*Ring.inverse q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + q^2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2)
      + q^2*Ring.inverse q*Ring.inverse 2 - 2*q^2*Ring.inverse q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse q^4*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - q*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2)
      + q*Ring.inverse q^2*Ring.inverse 2 - q*Ring.inverse q^2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + 2*q*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q*Ring.inverse 2 - 2*q*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - 2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) + Ring.inverse q*Ring.inverse 2) * e
      + (-q^3*Ring.inverse q^3*(q^3*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q^3*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 3*q^2*Ring.inverse q*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + 3*q*Ring.inverse q^2*Ring.inverse 2*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + q*Ring.inverse q^2*Ring.inverse ((q + Ring.inverse q) ^ 2) - q*Ring.inverse 2
      + 2*q*Ring.inverse ((q + Ring.inverse q) ^ 2)
      + Ring.inverse q^3*Ring.inverse 2*Ring.inverse ((q
      + Ring.inverse q) ^ 2) - Ring.inverse q*Ring.inverse 2)) * et
      + (2*q^3*Ring.inverse q^3*Ring.inverse 2^2*(q + Ring.inverse q)) * es

/-- Options C and D are mirror-invariant: unchanged under `q ↦ q⁻¹`. -/
theorem tr2_mirror (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h2' : IsUnit (2 : F)) :
    tr2 (inv q) (inv q) (-1) = tr2 q q (-1) ∧
    tr2 (inv q) (-(inv q - inv (inv q)) * inv 2) 1 = tr2 q (-(q - inv q) * inv 2) 1 ∧
    tr2 (inv q) 0 1 = tr2 q (-(q - inv q)) 1 := by
  have hii : inv (inv q) = q := by
    obtain ⟨v, rfl⟩ := hq; rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have hi : IsUnit (inv q) := hq.ringInverse
  have e := Ring.mul_inverse_cancel _ hq
  have hi2 : IsUnit (inv q ^ 2 + 1) := by
    have : inv q ^ 2 + 1 = (q ^ 2 + 1) * inv q ^ 2 := by
      linear_combination (-(inv q) * q - 1) * e
    rw [this]; exact h2.mul (hi.pow 2)
  have hs : IsUnit ((q + inv q) ^ 2) := (qtwo_unit hq h2).pow 2
  have hs' : IsUnit ((inv q + q) ^ 2) := by rw [add_comm]; exact hs
  have es := Ring.mul_inverse_cancel _ hs
  have es' := Ring.mul_inverse_cancel _ hs'
  have et := Ring.mul_inverse_cancel _ h2'
  unfold tr2
  rw [hii]
  refine ⟨?_, ?_, ?_⟩
  all_goals rw [show inv q + q = q + inv q by ring]
  · ring
  · linear_combination (-Ring.inverse ((q
      + Ring.inverse q) ^ 2)*(q - Ring.inverse q)*(2*Ring.inverse 2 - 1)*(q^2 + Ring.inverse q^2
      + 2)*(q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e
      + (-q^3*Ring.inverse q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2)*(q - Ring.inverse q)*(2*Ring.inverse 2 - 1)*(q^2 + Ring.inverse q^2
      + 2)) * es + (q^3*Ring.inverse q^3*Ring.inverse ((q
      + Ring.inverse q) ^ 2)^2*(q - Ring.inverse q)*(q + Ring.inverse q)^2*(q^2
      + Ring.inverse q^2 + 2)) * et
  · ring

end TwoStrand

/-- **The algebra of options C and D** over `[CommRing A]`. -/
theorem cupcap_and_Tz_algebra {A : Type*} [CommRing A] (Q Qi half s : A)
    (hQ : Q * Qi = 1) (hhalf : 2 * half = 1) (hs : s ^ 2 = (Q - Qi) * s + 1) :
    (Q - s) ^ 2 = (Q + Qi) * (Q - s) ∧
    (s - (Q - Qi) * half) ^ 2 = ((Q + Qi) * half) ^ 2 ∧
    (Q - s) + (s - (Q - Qi) * half) = (Q + Qi) * half := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hs - hQ
  · linear_combination hs - 4 * half ^ 2 * hQ - (2 * half + 1) * hhalf - (s * Q - s * Qi) * hhalf
  · linear_combination -Q * hhalf

/-! ## 2. The reduction `r₂ = tr₂(ℓ)` for an interface letter -/

/-- **Named hypothesis: the one-strand law.** -/
def OneStrandLaw {F A : Type*} [CommRing F] [Ring A] [Algebra F A] (τ : A →ₗ[F] F)
    (a b σ : A) (z : F) : Prop :=
  τ (a * b * σ) = z * τ (a * b)

/-- **`r₂ = tr₂(ℓ)` for every nucleon block.** -/
theorem ratio_eq_tr2 {F A : Type*} [CommRing F] [Ring A] [Algebra F A] (τ : A →ₗ[F] F)
    (a b σ : A) {q : F} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (hlaw : OneStrandLaw τ a b σ (tr2 q 0 1)) (hF : IsUnit (τ (a * b))) (α β : F) :
    τ (a * b * (algebraMap F A α + β • σ)) * Ring.inverse (τ (a * b)) = tr2 q α β := by
  unfold OneStrandLaw at hlaw
  have hc : a * b * algebraMap F A α = α • (a * b) := by
    rw [← Algebra.commutes, Algebra.smul_def]
  rw [mul_add, hc, Algebra.mul_smul_comm, map_add, map_smul, map_smul, hlaw, smul_eq_mul,
    smul_eq_mul, tr2_linear hq h2 α β, tr2_one hq h2]
  linear_combination (α + β * tr2 q 0 1) * Ring.mul_inverse_cancel _ hF

/-! ## 3. Rational `q = 1` limits and Schur–Weyl permutation trace -/

/-- At `q = 1` each interface letter (σ, T, e) has `r₂ = 1/2`. -/
theorem tr2_at_one :
    tr2 (1 : ℚ) 0 1 = 1 / 2 ∧ tr2 (1 : ℚ) (-(1 - 1⁻¹) / 2) 1 = 1 / 2 ∧
    tr2 (1 : ℚ) 1 (-1) = 1 / 2 := by
  unfold tr2; norm_num

/-- Computable rational Schur–Weyl trace `2^{c(σ)} / 2^n` of a permutation on `n` strands. -/
def classicalTraceQ {α : Type*} [Fintype α] [DecidableEq α] (σ : Perm α) : ℚ :=
  (2 : ℚ) ^ orbitCount σ / (2 : ℚ) ^ Fintype.card α

/-- The rational Schur–Weyl trace of a transposition on two strands is `1/2`. -/
theorem classicalTraceQ_transposition :
    classicalTraceQ (swap (0 : Fin 2) 1) = 1 / 2 := by
  unfold classicalTraceQ
  have : orbitCount (swap (0 : Fin 2) 1) = 1 := by decide
  rw [this]; norm_num

/-! ## 4. Option A combinatorics: orbit defect and `q = 1` bond permutations -/

section PermCombinatorics

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- The Cayley length (`orbitDefect`) vanishes exactly on the identity. -/
theorem orbitDefect_eq_zero_iff (π : Perm α) : orbitDefect π = 0 ↔ π = 1 := by
  constructor
  · intro h
    by_contra hne
    obtain ⟨x, hx⟩ : ∃ x, π x ≠ x := by
      by_contra hall
      push_neg at hall
      exact hne (by ext y; exact hall y)
    have hstep := orbitDefect_swap_apply_mul hx
    omega
  · rintro rfl; exact orbitDefect_one

/-- Even permutations merge an even number of components. -/
theorem merges_even_of_sign_one_perm (σ : Perm α) (h : sign σ = 1) : Even (orbitDefect σ) := by
  rw [sign_eq_neg_one_pow_orbitDefect] at h
  exact (neg_one_pow_eq_one_iff_even (by decide)).mp h

end PermCombinatorics

/-- Classical `q = 1` image of the chiral vertex `V(s) = σ_s σ_{s+1}⁻¹`. -/
def vertex {n : ℕ} (s : ℕ) (h : s + 2 < n) : Perm (Fin n) :=
  swap ⟨s, by omega⟩ ⟨s + 1, by omega⟩ * swap ⟨s + 1, by omega⟩ ⟨s + 2, by omega⟩

/-- Six-strand free deuteron `V(0)³ · V(3)³`. -/
def freeDeuteron : Perm (Fin 6) := vertex 0 (by omega) ^ 3 * vertex 3 (by omega) ^ 3

theorem selected_bond_merges_none_perm :
    orbitDefect ((vertex 2 (by omega) : Perm (Fin 6)) ^ 3 * freeDeuteron) = 0 := by decide

/-- **Rule A excludes the ruled bond `V(2)³`**: its deuteron permutation is the identity. -/
theorem optionA_excludes_V3 :
    (vertex 2 (by omega) : Perm (Fin 6)) ^ 3 * freeDeuteron = 1 :=
  (orbitDefect_eq_zero_iff _).mp selected_bond_merges_none_perm

/-- The `q = 1` image of `B10 = V(1)V(2)²V(1)V(2)²` (left-to-right product). -/
def bondB10 : Perm (Fin 6) :=
  vertex 1 (by omega) * vertex 2 (by omega) ^ 2 * vertex 1 (by omega) * vertex 2 (by omega) ^ 2

/-- The `q = 1` image of the reversed word `V(2)²V(1)V(2)²V(1)`. -/
def bondB10rev : Perm (Fin 6) :=
  vertex 2 (by omega) ^ 2 * vertex 1 (by omega) * vertex 2 (by omega) ^ 2 * vertex 1 (by omega)

/-- **Both tied words merge two components** (each is a 3-cycle, not a transposition). -/
theorem bondB10_merges_two :
    orbitDefect (bondB10 * freeDeuteron) = 2 ∧ orbitDefect (bondB10rev * freeDeuteron) = 2 := by
  constructor <;> decide

/-- The interface crossing `σ₂` (and so `T` at `q = 1`) merges one component of the deuteron. -/
theorem interface_crossing_merges_one :
    orbitDefect (swap (2 : Fin 6) 3 * freeDeuteron) = 1 := by decide

/-- Computable rational Schur–Weyl trace of the `B10` deuteron permutation is `1/4`. -/
theorem classicalTraceQ_bondB10 :
    classicalTraceQ (bondB10 * freeDeuteron) = 1 / 4 ∧
    classicalTraceQ (bondB10rev * freeDeuteron) = 1 / 4 := by
  unfold classicalTraceQ
  have h1 : orbitCount (bondB10 * freeDeuteron) = 4 := by decide
  have h2 : orbitCount (bondB10rev * freeDeuteron) = 4 := by decide
  rw [h1, h2]; norm_num

/-! ## 5. Computable ordered-field Reading-3 certificate for option C -/

/-- `t₁ = tr₃(V³)` in the factored form the seminormal script returns, over any `[Field K]`. -/
def t1Factored {K : Type*} [Field K] (q : K) : K :=
  -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) /
    (q ^ 4 * (q ^ 2 + 1) ^ 2)

/-- Closed form `t₁ = 1 − x²(3+x)/(4+x)`, `x = h²`, over any strict linearly ordered field `K`. -/
theorem t1Factored_eq {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : q ≠ 0) :
    t1Factored q = 1 - ((q - q⁻¹) ^ 2) ^ 2 * (3 + (q - q⁻¹) ^ 2) / (4 + (q - q⁻¹) ^ 2) := by
  have h4 : 4 + (q - q⁻¹) ^ 2 ≠ 0 := by positivity
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  unfold t1Factored
  field_simp
  ring

/-- The level-4 `(2,2)` character `χ_(2,2)(E_{6→4}(F·T))` of the `T`-bonded deuteron, computable
over any `[Field K]`. -/
def tzLevel4Block22 {K : Type*} [Field K] (q : K) : K :=
  (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) /
    (2 * q ^ 11 * (q ^ 2 + 1) ^ 2)

/-- **Closed form**: `χ_(2,2) = −(h³/2)(2+h²)(3+h²)·t₁` over any strict linearly ordered field `K`. -/
theorem tzLevel4Block22_eq {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : q ≠ 0) :
    tzLevel4Block22 q =
      -((q - q⁻¹) ^ 3 / 2) * (2 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) * t1Factored q := by
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  unfold tzLevel4Block22 t1Factored
  field_simp
  ring

/-- `t₁ > 0` whenever `0 ≤ h² ≤ 1/4` over any strict linearly ordered field `K`. -/
theorem t1Factored_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : q ≠ 0) (hx : (q - q⁻¹) ^ 2 ≤ 1 / 4) : 0 < t1Factored q := by
  rw [t1Factored_eq hq]
  set x := (q - q⁻¹) ^ 2
  have hx0 : 0 ≤ x := sq_nonneg _
  have h4 : 0 < 4 + x := by linarith
  rw [sub_pos, div_lt_one h4]
  nlinarith

/-- **Option C fails reading 3 at level 4 for every `q > 1` with `h² ≤ 1/4`** over any strict
linearly ordered field `K`. -/
theorem tz_fails_reading3 {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (hx : (q - q⁻¹) ^ 2 ≤ 1 / 4) :
    tzLevel4Block22 q < 0 := by
  have hq0 : q ≠ 0 := by positivity
  rw [tzLevel4Block22_eq hq0]
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have ht := t1Factored_pos hq0 hx
  have h3 : 0 < (q - q⁻¹) ^ 3 / 2 := by positivity
  have : 0 < (q - q⁻¹) ^ 3 / 2 * (2 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) * t1Factored q := by
    have h5 : 0 < 2 + (q - q⁻¹) ^ 2 := by positivity
    have h6 : 0 < 3 + (q - q⁻¹) ^ 2 := by positivity
    exact mul_pos (mul_pos (mul_pos h3 h5) h6) ht
  linarith

/-- **…and passes that block for the mirror `0 < q < 1`** over any strict ordered field `K`. -/
theorem tz_block22_pos_mirror {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq0 : 0 < q) (hq : q < 1) (hx : (q - q⁻¹) ^ 2 ≤ 1 / 4) :
    0 < tzLevel4Block22 q := by
  rw [tzLevel4Block22_eq hq0.ne']
  have hh : q - q⁻¹ < 0 := by
    have : 1 < q⁻¹ := one_lt_inv₀ hq0 |>.mpr hq
    linarith
  have ht := t1Factored_pos hq0.ne' hx
  have h3 : (q - q⁻¹) ^ 3 < 0 := by
    have : (q - q⁻¹) ^ 3 = (q - q⁻¹) * (q - q⁻¹) ^ 2 := by ring
    rw [this]; exact mul_neg_of_neg_of_pos hh (pow_pos (neg_pos.mpr hh) 2 |>.trans_eq (by ring))
  have : 0 < (-(q - q⁻¹) ^ 3) / 2 * (2 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) *
      t1Factored q := by
    have h7 : 0 < -(q - q⁻¹) ^ 3 / 2 := by linarith
    have h5 : 0 < 2 + (q - q⁻¹) ^ 2 := by positivity
    have h6 : 0 < 3 + (q - q⁻¹) ^ 2 := by positivity
    exact mul_pos (mul_pos (mul_pos h7 h5) h6) ht
  linarith [show -((q - q⁻¹) ^ 3 / 2) = (-(q - q⁻¹) ^ 3) / 2 by ring]

/-! ## 6. Option A's word `B10`: computable reading-3 window, and the tie -/

/-- Level-6 `(3,3)` character of the `B10` deuteron over any `[Field K]`. -/
def b10Block33 {K : Type*} [Field K] (q : K) : K :=
  (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) /
    q ^ 6

/-- **`B10` passes reading 3 in a window only**, over any strict linearly ordered field `K`. -/
theorem b10Block33_window {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    b10Block33 (1 : K) = -1 ∧ b10Block33 (11 / 10 : K) < 0 ∧ 0 < b10Block33 (111 / 100 : K) := by
  unfold b10Block33; norm_num

/-- Exact deuteron ratio `r₂(B10)` over any `[Field K]`. -/
def r2B10 {K : Type*} [Field K] (q : K) : K :=
  q ^ 4 * (q ^ 22 - 3 * q ^ 20 + 9 * q ^ 18 - 13 * q ^ 16 + 21 * q ^ 14 - 19 * q ^ 12 +
      22 * q ^ 10 - 17 * q ^ 8 + 13 * q ^ 6 - 7 * q ^ 4 + 2 * q ^ 2 - 1) /
    ((q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) ^ 2)

/-- Exact deuteron ratio `r₂` of the reversed word over any `[Field K]`. -/
def r2B10rev {K : Type*} [Field K] (q : K) : K :=
  (q ^ 36 - 8 * q ^ 34 + 29 * q ^ 32 - 70 * q ^ 30 + 128 * q ^ 28 - 187 * q ^ 26 +
      235 * q ^ 24 - 245 * q ^ 22 + 224 * q ^ 20 - 162 * q ^ 18 + 86 * q ^ 16 - 11 * q ^ 14 -
      41 * q ^ 12 + 63 * q ^ 10 - 60 * q ^ 8 + 41 * q ^ 6 - 21 * q ^ 4 + 7 * q ^ 2 - 1) /
    (q ^ 4 * (q ^ 2 + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) ^ 2)

/-- **The tie** over any `[Field K] [CharZero K]`: both equal `1/4` at `q = 1`, yet differ at `q = 2`. -/
theorem b10_tie {K : Type*} [Field K] [CharZero K] :
    r2B10 (1 : K) = 1 / 4 ∧ r2B10rev (1 : K) = 1 / 4 ∧ r2B10 (2 : K) ≠ r2B10rev (2 : K) := by
  unfold r2B10 r2B10rev; norm_num

end QOU.Nuclear.BondWordOptions
