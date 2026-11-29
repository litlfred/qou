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

variable {K : Type*} [Field K] [CharZero K]

/-- A cubic IMME in `T_z`. -/
def immeCubic (a b c d Tz : K) : K := a + b * Tz + c * Tz ^ 2 + d * Tz ^ 3

/-- **Four-point formula**: the quartet combination isolates `c`; `a`, `b`, `d` cancel. -/
theorem fourPoint_c (a b c d : K) :
    (immeCubic a b c d (3 / 2) + immeCubic a b c d (-3 / 2)
      - immeCubic a b c d (1 / 2) - immeCubic a b c d (-1 / 2)) / 4 = c := by
  unfold immeCubic
  ring

/-- The pair-count energy is a quadratic IMME with `c = ε/2` (`emEnergy_imme`), so the
four-point formula returns `ε/2` on it, for any `A`. -/
theorem fourPoint_emEnergy (ε A : K) :
    (emEnergy ε ((A + 3) / 2) + emEnergy ε ((A - 3) / 2)
      - emEnergy ε ((A + 1) / 2) - emEnergy ε ((A - 1) / 2)) / 4 = ε / 2 := by
  unfold emEnergy
  ring

/-- **Mirror difference** at odd `A = 2m+1`: `E(m+1) − E(m) = ε·m = ε(A−1)/2`. -/
theorem mirror_diff (ε m : K) : emEnergy ε (m + 1) - emEnergy ε m = ε * m := by
  unfold emEnergy
  ring

/-- **The `ρ_A = 1` identity**: `(A − 1)·(ε/2) / (E(m+1) − E(m)) = 1` at `A = 2m + 1`, for every
scale `ε ≠ 0` and `m ≠ 0`. The scale cancels. -/
theorem rho_eq_one (ε m : K) (hε : ε ≠ 0) (hm : m ≠ 0) :
    ((2 * m + 1) - 1) * (ε / 2) / (emEnergy ε (m + 1) - emEnergy ε m) = 1 := by
  rw [mirror_diff]
  field_simp
  ring

/-- The uncorrected form `2(A−1)c/ΔE` equals `2`. -/
theorem rho_uncorrected_eq_two (ε m : K) (hε : ε ≠ 0) (hm : m ≠ 0) :
    2 * ((2 * m + 1) - 1) * (ε / 2) / (emEnergy ε (m + 1) - emEnergy ε m) = 2 := by
  rw [mirror_diff]
  field_simp
  ring

/-- With the size law `ε = ε₁·L` for any length factor `L ≠ 0` (e.g. `L = A^{−1/3}` over a cell
radius), `ρ_A` does not depend on `ε₁` or `L`. -/
theorem rho_scale_free (ε₁ L m : K) (hε : ε₁ ≠ 0) (hL : L ≠ 0) (hm : m ≠ 0) :
    ((2 * m + 1) - 1) * ((ε₁ * L) / 2) / (emEnergy (ε₁ * L) (m + 1) - emEnergy (ε₁ * L) m) = 1 :=
  rho_eq_one _ _ (mul_ne_zero hε hL) hm

end QOU.Nuclear.CoulombPairCountRho
