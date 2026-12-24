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
2. **Interface reduction** (§2): `OneStrandLaw`, `ratio_eq_tr2` over `[CommRing F]` with a unit denominator.
3. **Rational `q = 1` limits & permutation combinatorics** (§3–§4): `tr2_at_one`,
   `classicalTraceQ`, `classicalTraceQ_transposition`, `orbitDefect_eq_zero_iff`,
   `merges_even_of_sign_one`, `optionA_excludes_V3`, `bondB10`, `bondB10rev`, `bondB10_merges_two`,
   `interface_crossing_merges_one`, `classicalTraceQ_bondB10`.
4. **Ordered-ring Reading-3 certificate for `T` and `B10` window/tie** (§5–§6):
   `t1Factored`, `tzLevel4Block22`, `t1Factored_eq`, `tzLevel4Block22_eq`, `t1Factored_pos`,
   `tz_fails_reading3`, `tz_block22_pos_mirror`, `b10Block33`, `b10Block33_window`, `r2B10`,
   `r2B10rev`, `b10_tie` — proved over **every** `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
   with `q` and the fixed integer denominators units (`Ring.inverse`, §7c).

(The `Real.log` / `classicalLogBinding` corollaries live in
`QOU.Transcendental.Nuclear.BondWordOptionsReal`.)
-/

namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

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

/-! ## 5. Computable ordered-ring Reading-3 certificate for option C -/

section ReadingThree

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- `t₁ = tr₃(V³)` in the factored form the seminormal script returns, over any commutative
ring (division as `Ring.inverse`). -/
noncomputable def t1Factored (q : K) : K :=
  -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) *
    inv (q ^ 4 * (q ^ 2 + 1) ^ 2)

/-- The level-4 `(2,2)` character `χ_(2,2)(E_{6→4}(F·T))` of the `T`-bonded deuteron. -/
noncomputable def tzLevel4Block22 (q : K) : K :=
  (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) *
    inv (2 * q ^ 11 * (q ^ 2 + 1) ^ 2)

variable {q : K}

private lemma four_add_hsq_eq (hq : IsUnit q) :
    4 + (q - inv q) ^ 2 = (q ^ 2 + 1) ^ 2 * inv q ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  · linear_combination (-q^3*Ring.inverse q - q^2 - 2*q*Ring.inverse q - 4) * e

private lemma four_add_hsq_unit (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (4 + (q - inv q) ^ 2) := by
  rw [four_add_hsq_eq hq]; exact (hq2.pow 2).mul (hq.ringInverse.pow 2)

/-- Closed form `t₁ = 1 − x²(3+x)/(4+x)`, `x = h²`. -/
theorem t1Factored_eq (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    t1Factored q =
      1 - ((q - inv q) ^ 2) ^ 2 * (3 + (q - inv q) ^ 2) * inv (4 + (q - inv q) ^ 2) := by
  have hii : inv (inv q) = q := by
    obtain ⟨v, rfl⟩ := hq; rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have e := Ring.mul_inverse_cancel _ hq
  have e1 := Ring.mul_inverse_cancel _ hq2
  have key : (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) *
      inv q ^ 4 = ((q - inv q) ^ 2) ^ 2 * (3 + (q - inv q) ^ 2) * q ^ 2 - (q ^ 2 + 1) ^ 2 := by
    · linear_combination (q^11*Ring.inverse q^3 + q^10*Ring.inverse q^2 - 3*q^9*Ring.inverse q^3
        + q^9*Ring.inverse q - 3*q^8*Ring.inverse q^2 + q^8
        + 2*q^7*Ring.inverse q^3 - 3*q^7*Ring.inverse q + 2*q^6*Ring.inverse q^2
        + 3*q^6 - 4*q^5*Ring.inverse q^3 - 13*q^5*Ring.inverse q
        + 16*q^4*Ring.inverse q^2 - q^4 - 13*q^3*Ring.inverse q^3 - 2*q^3*Ring.inverse q
        + 6*q^2*Ring.inverse q^4 - q^2*Ring.inverse q^2 - 2*q^2 - q*Ring.inverse q^5
        - q*Ring.inverse q - Ring.inverse q^4 - 1) * e
  unfold t1Factored
  rw [four_add_hsq_eq hq]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow, hii]
  linear_combination (-(inv (q ^ 2 + 1) ^ 2)) * key + ((q ^ 2 + 1) * inv (q ^ 2 + 1) + 1) * e1

/-- **Closed form**: `χ_(2,2) = −(h³/2)(2+h²)(3+h²)·t₁`. -/
theorem tzLevel4Block22_eq (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : K)) :
    tzLevel4Block22 q =
      -((q - inv q) ^ 3 * inv 2) * (2 + (q - inv q) ^ 2) * (3 + (q - inv q) ^ 2) *
        t1Factored q := by
  have e := Ring.mul_inverse_cancel _ hq
  have e1 := Ring.mul_inverse_cancel _ hq2
  have e2 := Ring.mul_inverse_cancel _ h2
  have key : (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1) *
      inv q ^ 7 = (q - inv q) ^ 3 * (2 + (q - inv q) ^ 2) * (3 + (q - inv q) ^ 2) := by
    · linear_combination (q^13*Ring.inverse q^6 + q^12*Ring.inverse q^5 - 2*q^11*Ring.inverse q^6
        + q^11*Ring.inverse q^4 - 2*q^10*Ring.inverse q^5 + q^10*Ring.inverse q^3
        + 2*q^9*Ring.inverse q^6 - 2*q^9*Ring.inverse q^4 + q^9*Ring.inverse q^2
        + 2*q^8*Ring.inverse q^5 - 2*q^8*Ring.inverse q^3
        + q^8*Ring.inverse q - 3*q^7*Ring.inverse q^6
        + 2*q^7*Ring.inverse q^4 - 2*q^7*Ring.inverse q^2 + q^7 - 3*q^6*Ring.inverse q^5
        + 2*q^6*Ring.inverse q^3 - 2*q^6*Ring.inverse q
        + 3*q^5*Ring.inverse q^6 - 3*q^5*Ring.inverse q^4 + 2*q^5*Ring.inverse q^2 + 5*q^5
        + 3*q^4*Ring.inverse q^5 - 3*q^4*Ring.inverse q^3 - 19*q^4*Ring.inverse q
        - 2*q^3*Ring.inverse q^6 + 3*q^3*Ring.inverse q^4 + 32*q^3*Ring.inverse q^2
        + 6*q^3 - 2*q^2*Ring.inverse q^5 - 32*q^2*Ring.inverse q^3 - 18*q^2*Ring.inverse q
        + 2*q*Ring.inverse q^6 + 19*q*Ring.inverse q^4
        + 18*q*Ring.inverse q^2 - 5*Ring.inverse q^5 - 6*Ring.inverse q^3) * e
  unfold tzLevel4Block22 t1Factored
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination ((q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) *
    inv 2 * inv (q ^ 2 + 1) ^ 2 * inv q ^ 4) * key

variable [LinearOrder K] [IsStrictOrderedRing K]

private lemma inverse_pos' {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < inv x :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos) hx.le

/-- `t₁ > 0` whenever `0 ≤ h² ≤ 1/4` (stated as `4h² ≤ 1`). -/
theorem t1Factored_pos (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hx : 4 * (q - inv q) ^ 2 ≤ 1) : 0 < t1Factored q := by
  have hDu := four_add_hsq_unit hq hq2
  have eD := Ring.mul_inverse_cancel _ hDu
  rw [t1Factored_eq hq hq2]
  set x := (q - inv q) ^ 2
  have hx0 : 0 ≤ x := sq_nonneg _
  have h4 : 0 < 4 + x := by linarith
  have hi := inverse_pos' h4 hDu
  have hlt : x ^ 2 * (3 + x) < 4 + x := by nlinarith
  have : x ^ 2 * (3 + x) * inv (4 + x) < (4 + x) * inv (4 + x) :=
    mul_lt_mul_of_pos_right hlt hi
  rw [eD] at this
  linarith

/-- **Option C fails reading 3 at level 4 for every `q > 1` with `h² ≤ 1/4`.** -/
theorem tz_fails_reading3 (hq : 1 < q) (hu : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (h2 : IsUnit (2 : K)) (hx : 4 * (q - inv q) ^ 2 ≤ 1) :
    tzLevel4Block22 q < 0 := by
  rw [tzLevel4Block22_eq hu hq2 h2]
  have e := Ring.mul_inverse_cancel _ hu
  have hiq := inverse_pos' (by linarith : (0 : K) < q) hu
  have hh : 0 < q - inv q := by nlinarith
  have ht := t1Factored_pos hu hq2 hx
  have hi2 := inverse_pos' (by norm_num : (0 : K) < 2) h2
  have h3 : 0 < (q - inv q) ^ 3 * inv 2 := by positivity
  have h5 : 0 < 2 + (q - inv q) ^ 2 := by positivity
  have h6 : 0 < 3 + (q - inv q) ^ 2 := by positivity
  have := mul_pos (mul_pos (mul_pos h3 h5) h6) ht
  linarith

/-- **…and passes that block for the mirror `0 < q < 1`.** -/
theorem tz_block22_pos_mirror (hq0 : 0 < q) (hq : q < 1) (hu : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : K)) (hx : 4 * (q - inv q) ^ 2 ≤ 1) :
    0 < tzLevel4Block22 q := by
  rw [tzLevel4Block22_eq hu hq2 h2]
  have e := Ring.mul_inverse_cancel _ hu
  have hiq := inverse_pos' hq0 hu
  have hh : q - inv q < 0 := by nlinarith
  have ht := t1Factored_pos hu hq2 hx
  have hi2 := inverse_pos' (by norm_num : (0 : K) < 2) h2
  have h7 : 0 < -((q - inv q) ^ 3 * inv 2) := by
    have : 0 < (-(q - inv q)) ^ 3 * inv 2 := by
      have := neg_pos.mpr hh; positivity
    linarith [show (-(q - inv q)) ^ 3 * inv 2 = -((q - inv q) ^ 3 * inv 2) by ring]
  have h5 : 0 < 2 + (q - inv q) ^ 2 := by positivity
  have h6 : 0 < 3 + (q - inv q) ^ 2 := by positivity
  exact mul_pos (mul_pos (mul_pos h7 h5) h6) ht

end ReadingThree

/-! ## 6. Option A's word `B10`: computable reading-3 window, and the tie -/

section B10

local notation "inv" => Ring.inverse

/-- Level-6 `(3,3)` character of the `B10` deuteron over any commutative ring
(division as `Ring.inverse`). -/
noncomputable def b10Block33 {K : Type*} [CommRing K] (q : K) : K :=
  (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) *
    inv (q ^ 6)

/-- **`B10` passes reading 3 in a window only**, over any ordered commutative ring: `-1` at
`q = 1`, negative at the unit `q = 11/10` (`10q = 11`), positive at the unit `q = 111/100`. -/
theorem b10Block33_window {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    b10Block33 (1 : K) = -1 ∧
      (∀ q : K, 10 * q = 11 → IsUnit q → b10Block33 q < 0) ∧
      (∀ q : K, 100 * q = 111 → IsUnit q → 0 < b10Block33 q) := by
  refine ⟨by unfold b10Block33; norm_num [Ring.inverse_one], ?_, ?_⟩
  · intro q hq hu
    have hN : (10 : K) ^ 14 * (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) = -14387002746118 := by
      linear_combination (20000000000000*q^13 + 22000000000000*q^12 - 35800000000000*q^11 - 39380000000000*q^10 +
      76682000000000*q^9 + 84350200000000*q^8 - 67214780000000*q^7 - 73936258000000*q^6 +
      68670116200000*q^5 + 75537127820000*q^4 - 36909159398000*q^3 - 40600075337800*q^2 +
      15339917128420*q + 16873908841262) * hq
    have hneg : (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) < 0 :=
      neg_of_mul_neg_right (by rw [hN]; norm_num) (by positivity)
    have hq0 : 0 < q := by linarith
    have hi : 0 < inv (q ^ 6) :=
      pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ (hu.pow 6)]; exact one_pos)
        (by positivity)
    exact mul_neg_of_neg_of_pos hneg hi
  · intro q hq hu
    have hN : (100 : K) ^ 14 * (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) = 625992591170829039315133282 := by
      linear_combination (200000000000000000000000000*q^13 + 222000000000000000000000000*q^12 -
      353580000000000000000000000*q^11 - 392473800000000000000000000*q^10 +
      764354082000000000000000000*q^9 + 848433031020000000000000000*q^8 -
      658239335567800000000000000*q^7 - 730645662480258000000000000*q^6 +
      688983314646913620000000000*q^5 + 764771479258074118200000000*q^4 -
      351103658023537728798000000*q^3 - 389725060406126878965780000*q^2 +
      167405182949199164347984200*q + 185819753073611072426262462) * hq
    have hpos : 0 < (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) :=
      pos_of_mul_pos_right (by rw [hN]; norm_num) (by positivity)
    have hq0 : 0 < q := by linarith
    have hi : 0 < inv (q ^ 6) :=
      pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ (hu.pow 6)]; exact one_pos)
        (by positivity)
    exact mul_pos hpos hi

/-- Exact deuteron ratio `r₂(B10)` over any commutative ring. -/
noncomputable def r2B10 {K : Type*} [CommRing K] (q : K) : K :=
  q ^ 4 * (q ^ 22 - 3 * q ^ 20 + 9 * q ^ 18 - 13 * q ^ 16 + 21 * q ^ 14 - 19 * q ^ 12 +
      22 * q ^ 10 - 17 * q ^ 8 + 13 * q ^ 6 - 7 * q ^ 4 + 2 * q ^ 2 - 1) *
    inv ((q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) ^ 2)

/-- Exact deuteron ratio `r₂` of the reversed word over any commutative ring. -/
noncomputable def r2B10rev {K : Type*} [CommRing K] (q : K) : K :=
  (q ^ 36 - 8 * q ^ 34 + 29 * q ^ 32 - 70 * q ^ 30 + 128 * q ^ 28 - 187 * q ^ 26 +
      235 * q ^ 24 - 245 * q ^ 22 + 224 * q ^ 20 - 162 * q ^ 18 + 86 * q ^ 16 - 11 * q ^ 14 -
      41 * q ^ 12 + 63 * q ^ 10 - 60 * q ^ 8 + 41 * q ^ 6 - 21 * q ^ 4 + 7 * q ^ 2 - 1) *
    inv (q ^ 4 * (q ^ 2 + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) ^ 2)

/-- **The tie** over any characteristic-zero commutative ring in which `2`, `5` and `1301` are
units: both equal `1/4` at `q = 1`, yet differ at `q = 2`. -/
theorem b10_tie {K : Type*} [CommRing K] [CharZero K] (h2 : IsUnit (2 : K))
    (h5 : IsUnit (5 : K)) (h1301 : IsUnit (1301 : K)) :
    r2B10 (1 : K) = inv 4 ∧ r2B10rev (1 : K) = inv 4 ∧ r2B10 (2 : K) ≠ r2B10rev (2 : K) := by
  have h4 : IsUnit (4 : K) := by rw [show (4 : K) = 2 * 2 by norm_num]; exact h2.mul h2
  have h8 : IsUnit (8 : K) := by rw [show (8 : K) = 2 * 4 by norm_num]; exact h2.mul h4
  have h32 : (32 : K) = 8 * 4 := by norm_num
  have hd1 : (8463005 : K) = 5 * 1301 ^ 2 := by norm_num
  have hd2 : (135408080 : K) = 16 * 8463005 := by norm_num
  have hu1 : IsUnit (8463005 : K) := by rw [hd1]; exact h5.mul (h1301.pow 2)
  have h16 : IsUnit (16 : K) := by rw [show (16 : K) = 4 * 4 by norm_num]; exact h4.mul h4
  have hu2 : IsUnit (135408080 : K) := by rw [hd2]; exact h16.mul hu1
  refine ⟨?_, ?_, ?_⟩
  · unfold r2B10; norm_num
    rw [h32, Ring.mul_inverse_rev]
    linear_combination (inv 4) * Ring.mul_inverse_cancel _ h8
  · unfold r2B10rev; norm_num
    rw [h32, Ring.mul_inverse_rev]
    linear_combination (inv 4) * Ring.mul_inverse_cancel _ h8
  · unfold r2B10 r2B10rev; norm_num
    intro h
    have e1 := Ring.mul_inverse_cancel _ hu1
    have e2 := Ring.mul_inverse_cancel _ hu2
    have hc : ((727308032 : ℤ) : K) = ((5595822347 : ℤ) : K) := by
      push_cast
      linear_combination (135408080 : K) * h + (-(727308032 : K)) * e1 + (5595822347 : K) * e2
    exact absurd (Int.cast_injective hc) (by norm_num)

end B10

end QOU.Nuclear.BondWordOptions
