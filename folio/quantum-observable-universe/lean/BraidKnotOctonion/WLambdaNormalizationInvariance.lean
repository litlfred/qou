import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring

/-!
# W_λ normalization invariance — the geometric `d_q²/D²` vs keystone `d_q²/[n]_q!` fork

Formalize-first companion to the C1-normalization question raised on PR #2524
(Beasley–Witten Seifert–CS localization gives `W_λ = d_q²/D²`, whereas the keystone
consumer uses `d_q²/[n]_q!`). The two families differ only by the **single, λ-independent**
global factor `F · D⁻²` (`F = [n]_q!`, `D² = Σ_λ d_q²`). Proved over any `[CommRing R]` (§7c):

* `wPlanch_eq_global_factor` — `wPlanch = (F · D⁻²) · wKey`.
* `wPlanch_sum_one` — `Σ_λ wPlanch = 1`.
* `wKey_sum_eq_Z` — `Σ_λ wKey = D² · F⁻¹`.
* `ratio_invariant` — same-`n` block ratios are normalization-invariant.
* `ratio_eq_qdim_ratio` — both ratios equal `d_l² · d_m⁻²`.

LaTeX label: `prop:wlambda-normalization-invariance`
-/

namespace QOU.BraidKnot.WLambdaNorm

variable {R : Type*} [CommRing R] {ι : Type*}

/-- Global quantum dimension `D² = Σ_{λ∈s} d_q(λ)²` of an `n`-block. -/
def D2 (s : Finset ι) (d : ι → R) : R := ∑ l ∈ s, (d l) ^ 2

/-- Geometric / RT–Verlinde Plancherel weight `w_λ = d_q(λ)² · D⁻²` for unit `D = D2 s d`. -/
def wPlanch (d : ι → R) (D : Rˣ) (l : ι) : R := (d l) ^ 2 * (↑D⁻¹ : R)

/-- Keystone weight `W_λ = d_q(λ)² · F⁻¹` for unit `F = [n]_q!`. -/
def wKey (d : ι → R) (F : Rˣ) (l : ι) : R := (d l) ^ 2 * (↑F⁻¹ : R)

/-- **The normalization change is one λ-independent global factor:**
`wPlanch = (F · D⁻²) · wKey`. -/
theorem wPlanch_eq_global_factor (d : ι → R) (F D : Rˣ) (l : ι) :
    wPlanch d D l = ((F : R) * (↑D⁻¹ : R)) * wKey d F l := by
  unfold wPlanch wKey
  calc (d l) ^ 2 * (↑D⁻¹ : R)
      = (d l) ^ 2 * (↑D⁻¹ : R) * ((F : R) * (↑F⁻¹ : R)) := by rw [F.mul_inv, mul_one]
    _ = ((F : R) * (↑D⁻¹ : R)) * ((d l) ^ 2 * (↑F⁻¹ : R)) := by ring

/-- **Geometric weight is a probability measure:** `Σ_{λ∈s} d_q² · D⁻² = 1`. -/
theorem wPlanch_sum_one (s : Finset ι) (d : ι → R) (D : Rˣ) (hD : (D : R) = D2 s d) :
    ∑ l ∈ s, wPlanch d D l = 1 := by
  unfold wPlanch
  rw [← Finset.sum_mul, ← D2, ← hD, D.mul_inv]

/-- **Keystone weight sums to the defect `Z = D² · F⁻¹`.** -/
theorem wKey_sum_eq_Z (s : Finset ι) (d : ι → R) (F : Rˣ) :
    ∑ l ∈ s, wKey d F l = D2 s d * (↑F⁻¹ : R) := by
  unfold wKey D2
  rw [← Finset.sum_mul]

/-- **Pruning result: same-block ratios are normalization-invariant.** -/
theorem ratio_invariant {m : ι} (d : ι → R) (F D dm : Rˣ) (hdm : (dm : R) = d m) (l : ι) :
    wPlanch d D l * ((D : R) * (↑dm⁻¹ : R) ^ 2) =
      wKey d F l * ((F : R) * (↑dm⁻¹ : R) ^ 2) := by
  have _ := hdm
  unfold wPlanch wKey
  calc (d l) ^ 2 * (↑D⁻¹ : R) * ((D : R) * (↑dm⁻¹ : R) ^ 2)
      = (d l) ^ 2 * ((↑D⁻¹ : R) * (D : R)) * (↑dm⁻¹ : R) ^ 2 := by ring
    _ = (d l) ^ 2 * ((↑F⁻¹ : R) * (F : R)) * (↑dm⁻¹ : R) ^ 2 := by rw [D.inv_mul, F.inv_mul]
    _ = (d l) ^ 2 * (↑F⁻¹ : R) * ((F : R) * (↑dm⁻¹ : R) ^ 2) := by ring

/-- **Both ratios equal the bare q-dimension ratio `d_l² · d_m⁻²`.** -/
theorem ratio_eq_qdim_ratio (d : ι → R) (D dm : Rˣ) (l : ι) :
    wPlanch d D l * ((D : R) * (↑dm⁻¹ : R) ^ 2) = (d l) ^ 2 * (↑dm⁻¹ : R) ^ 2 := by
  unfold wPlanch
  calc (d l) ^ 2 * (↑D⁻¹ : R) * ((D : R) * (↑dm⁻¹ : R) ^ 2)
      = (d l) ^ 2 * ((↑D⁻¹ : R) * (D : R)) * (↑dm⁻¹ : R) ^ 2 := by ring
    _ = (d l) ^ 2 * (↑dm⁻¹ : R) ^ 2 := by rw [D.inv_mul, mul_one]

end QOU.BraidKnot.WLambdaNorm
