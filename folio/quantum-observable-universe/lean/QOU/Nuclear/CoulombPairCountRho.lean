import Mathlib.Tactic
import QOU.Nuclear.CoulombIsospinChannel

/-!
# QOU.Nuclear.CoulombPairCountRho — the pair count and the `ρ_A = 1` identity

Route A of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`).

* `pairCount_eq`: the unordered pairs of `Z` protons number `C(Z, 2) = Z(Z−1)/2`.
* `fourPoint_c`: for any cubic IMME `f(T_z) = a + bT_z + cT_z² + dT_z³` on a `T = 3/2` quartet,
  `[f(3/2) + f(−3/2) − f(1/2) − f(−1/2)]/4 = c`: the odd terms (so any `T_z`-odd mass splitting and
  any `d`-term) cancel.
* `rho_eq_one`: for the pair-count energy `E(Z) = ε·Z(Z−1)/2` at **any** scale `ε ≠ 0` and odd
  `A = 2m + 1 ≥ 3`, `(A − 1)·c_IMME / ΔE_mirror = 1`, where `c_IMME = ε/2` is the rank-2
  coefficient and `ΔE_mirror = E(m+1) − E(m) = ε·m` the `T = 1/2` mirror difference. The scale `ε`
  (and so the radius constant of the size law `ε = ε₁A^{−1/3}`, `CoulombBlockSize.size_law`)
  cancels.

The probe's first form `2(A−1)c/ΔE` equals `2`, not `1` (`rho_uncorrected_eq_two`); the
addendum of `PREREG-route-A.md` corrected it before any comparison. Whether a measured
`ρ_A` equals `1` is a comparison and is not in this file.
-/

namespace QOU.Nuclear.CoulombPairCountRho

open Finset QOU.Nuclear.CoulombIsospinChannel

/-- **Pair count**: `|{pairs of distinct protons}| = C(Z,2)`, and `2·C(Z,2) = Z(Z−1)`. -/
theorem pairCount_eq {ι : Type*} [DecidableEq ι] (s : Finset ι) :
    (s.powersetCard 2).card = s.card.choose 2 ∧ 2 * s.card.choose 2 = s.card * (s.card - 1) := by
  refine ⟨Finset.card_powersetCard 2 s, ?_⟩
  rw [Nat.choose_two_right]
  exact Nat.mul_div_cancel' (Nat.even_mul_pred_self _).two_dvd

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- A cubic IMME in `T_z`. -/
def immeCubic (a b c d Tz : K) : K := a + b * Tz + c * Tz ^ 2 + d * Tz ^ 3

/-- **Four-point formula**: the quartet combination isolates `c`; `a`, `b`, `d` cancel
(`2` a unit; `x / n` is `x * inv n`). -/
theorem fourPoint_c (h2 : IsUnit (2 : K)) (a b c d : K) :
    (immeCubic a b c d (3 * inv 2) + immeCubic a b c d (-3 * inv 2)
      - immeCubic a b c d (inv 2) - immeCubic a b c d (-inv 2)) * inv 4 = c := by
  unfold immeCubic
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ (show IsUnit (4 : K) by
    simpa [show (4 : K) = 2 ^ 2 by norm_num] using h2.pow 2)
  · linear_combination (c*(2*Ring.inverse 2 + 1)) * e2 + (4*c*Ring.inverse 2^2) * e4

/-- The pair-count energy is a quadratic IMME with `c = ε/2` (`emEnergy_imme`), so the
four-point formula returns `ε/2` on it, for any `A`. -/
theorem fourPoint_emEnergy (h2 : IsUnit (2 : K)) (ε A : K) :
    (emEnergy ε ((A + 3) * inv 2) + emEnergy ε ((A - 3) * inv 2)
      - emEnergy ε ((A + 1) * inv 2) - emEnergy ε ((A - 1) * inv 2)) * inv 4 = ε * inv 2 := by
  unfold emEnergy
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ (show IsUnit (4 : K) by
    simpa [show (4 : K) = 2 ^ 2 by norm_num] using h2.pow 2)
  · linear_combination (-ε*Ring.inverse 2*(16*Ring.inverse 2^2*Ring.inverse 4
      - 4*Ring.inverse 2^2 - 2*Ring.inverse 2 - 1)) * e2 + (8*ε*Ring.inverse 2^4) * e4

/-- **Mirror difference** at odd `A = 2m+1`: `E(m+1) − E(m) = ε·m = ε(A−1)/2`. -/
theorem mirror_diff (h2 : IsUnit (2 : K)) (ε m : K) :
    emEnergy ε (m + 1) - emEnergy ε m = ε * m := by
  unfold emEnergy
  have e2 := Ring.mul_inverse_cancel _ h2
  · linear_combination (ε*m) * e2

/-- **The `ρ_A = 1` identity**: `(A − 1)·(ε/2) / (E(m+1) − E(m)) = 1` at `A = 2m + 1`, for every
unit scale `ε` and unit `m`. The scale cancels. -/
theorem rho_eq_one (h2 : IsUnit (2 : K)) (ε m : K) (hε : IsUnit ε) (hm : IsUnit m) :
    ((2 * m + 1) - 1) * (ε * inv 2) * inv (emEnergy ε (m + 1) - emEnergy ε m) = 1 := by
  rw [mirror_diff h2]
  have e2 := Ring.mul_inverse_cancel _ h2
  have em := Ring.mul_inverse_cancel _ (hε.mul hm)
  · linear_combination (1) * e2 + (2*Ring.inverse 2) * em

/-- The uncorrected form `2(A−1)c/ΔE` equals `2`. -/
theorem rho_uncorrected_eq_two (h2 : IsUnit (2 : K)) (ε m : K) (hε : IsUnit ε) (hm : IsUnit m) :
    2 * ((2 * m + 1) - 1) * (ε * inv 2) * inv (emEnergy ε (m + 1) - emEnergy ε m) = 2 := by
  linear_combination 2 * rho_eq_one h2 ε m hε hm

/-- With the size law `ε = ε₁·L` for any unit length factor `L` (e.g. `L = A^{−1/3}` over a cell
radius), `ρ_A` does not depend on `ε₁` or `L`. -/
theorem rho_scale_free (h2 : IsUnit (2 : K)) (ε₁ L m : K) (hε : IsUnit ε₁) (hL : IsUnit L)
    (hm : IsUnit m) :
    ((2 * m + 1) - 1) * ((ε₁ * L) * inv 2) *
      inv (emEnergy (ε₁ * L) (m + 1) - emEnergy (ε₁ * L) m) = 1 :=
  rho_eq_one h2 _ _ (hε.mul hL) hm

end QOU.Nuclear.CoulombPairCountRho
