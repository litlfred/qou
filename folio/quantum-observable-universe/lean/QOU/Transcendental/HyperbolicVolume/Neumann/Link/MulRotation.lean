import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle

/-!
# The logarithmic derivative of a frame that turns around an axis

`β` is a smooth map to `SL(2, ℂ)` and `ε` is half of the angle around the first axis. The formulas compare `β · rotation ε` with `β`.

Archimedean step: T3 logDeriv_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem rotation_entries (u : Circle) : rotation u 0 0 = u ∧ rotation u 0 1 = 0 ∧ rotation u 1 0 = 0 ∧ rotation u 1 1 = star (u : ℂ) :=
  slMk_entries _ _ _ _ _

theorem mul_rotation_entry (g : SL2C) (u : Circle) (i : Fin 2) : (g * rotation u) i 0 = g i 0 * u ∧ (g * rotation u) i 1 = g i 1 * star (u : ℂ) := by
  obtain ⟨h1, h2, h3, h4⟩ := rotation_entries u
  constructor
  · rw [mul_entry, h1, h3, mul_zero, add_zero]
  · rw [mul_entry, h2, h4, mul_zero, zero_add]

theorem star_mul_circle (u : Circle) : star (u : ℂ) * u = 1 := by
  have := Complex.mul_conj (u : ℂ)
  rw [mul_comm]; simpa [Complex.normSq_eq_norm_sq] using this

/-- `ε` is differentiable at `y`, with the logarithmic derivative `i/2 φ`. -/
def HasHalfAngle (ε : (Fin 3 → ℝ) → Circle) (y : Fin 3 → ℝ) (φ : Fin 3 → ℝ) : Prop :=
  DifferentiableAt ℝ (fun y => (ε y : ℂ)) y ∧ ∀ k, fderiv ℝ (fun y => (ε y : ℂ)) y (Pi.single k 1) = Complex.I / 2 * φ k * ε y

/-- **The logarithmic derivative.** -/
theorem logDeriv_mul_rotation {β : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y) (hε : HasHalfAngle ε y φ) (k : Fin 3) :
    logDeriv (fun q => β q * rotation (ε q)) y k =
      ![logDeriv β y k 0 + Complex.I / 2 * φ k, star (ε y : ℂ) ^ 2 * logDeriv β y k 1, (ε y : ℂ) ^ 2 * logDeriv β y k 2] := by
  have h1 := hε.1.hasFDerivAt
  have h1' : HasFDerivAt (fun q => star (ε q : ℂ)) (Complex.conjCLE.toContinuousLinearMap.comp (fderiv ℝ (fun y => (ε y : ℂ)) y)) y :=
    Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp y h1
  have h2 : ∀ i, partialDeriv (fun q => β q * rotation (ε q)) y k i 0 = partialDeriv β y k i 0 * ε y + β y i 0 * (Complex.I / 2 * φ k * ε y) := fun i => by
    have h3 : HasFDerivAt (fun q => (β q * rotation (ε q)) i 0) _ y := ((hβ i 0).hasFDerivAt.mul h1).congr_of_eventuallyEq
      (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).1)
    rw [partialDeriv, h3.fderiv]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, hε.2 k, partialDeriv]
    ring
  have h2' : ∀ i, partialDeriv (fun q => β q * rotation (ε q)) y k i 1 =
      partialDeriv β y k i 1 * star (ε y : ℂ) - β y i 1 * (Complex.I / 2 * φ k * star (ε y : ℂ)) := fun i => by
    have h3 : HasFDerivAt (fun q => (β q * rotation (ε q)) i 1) _ y := ((hβ i 1).hasFDerivAt.mul h1').congr_of_eventuallyEq
      (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).2)
    rw [partialDeriv, h3.fderiv]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, partialDeriv, ContinuousLinearMap.comp_apply, hε.2 k]
    simp
    rw [show (starRingEnd ℂ) (2 : ℂ) = 2 from map_ofNat _ 2]
    ring
  have hs := star_mul_circle (ε y)
  have hdet : β y 0 0 * β y 1 1 - β y 0 1 * β y 1 0 = 1 := sl_det (β y)
  have e0 := fun i => (mul_rotation_entry (β y) (ε y) i).1
  have e1 := fun i => (mul_rotation_entry (β y) (ε y) i).2
  funext m
  fin_cases m
  · show formH _ _ = formH _ _ + _
    simp only [formH, h2, e1]
    linear_combination (β y 1 1 * partialDeriv β y k 0 0 - β y 0 1 * partialDeriv β y k 1 0 + Complex.I / 2 * φ k) * hs +
      Complex.I / 2 * φ k * (star (ε y : ℂ) * ε y) * hdet
  · show formE _ _ = _ * formE _ _
    simp only [formE, h2', e1]
    ring
  · show formF _ _ = _ * formF _ _
    simp only [formF, h2, e0]
    ring

/-- The mixed form of `β · rotation ε` and `g · rotation ε`. -/
theorem mixed_mul_rotation {β g : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y) (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y) (hε : HasHalfAngle ε y φ)
    (k l : Fin 3) : mixed (fun q => β q * rotation (ε q)) (fun q => g q * rotation (ε q)) k l y = mixed β g k l y +
      Complex.I * (φ l * (logDeriv β y k 0 - logDeriv g y k 0) - φ k * (logDeriv β y l 0 - logDeriv g y l 0)) := by
  have hs := star_mul_circle (ε y)
  have hs2 : star (ε y : ℂ) ^ 2 * (ε y : ℂ) ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  simp only [mixed, logDeriv_mul_rotation hβ hε, logDeriv_mul_rotation hg hε, tr, vec_zero, vec_one, vec_two]
  linear_combination (logDeriv β y k 1 * logDeriv g y l 2 + logDeriv β y k 2 * logDeriv g y l 1 - logDeriv β y l 1 * logDeriv g y k 2 -
    logDeriv β y l 2 * logDeriv g y k 1) * hs2

/-- The density of `β · rotation ε`. -/
theorem density_mul_rotation {β : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y) (hε : HasHalfAngle ε y φ) :
    density (fun q => β q * rotation (ε q)) y = density β y + Complex.I / 2 *
      (φ 0 * (logDeriv β y 1 1 * logDeriv β y 2 2 - logDeriv β y 1 2 * logDeriv β y 2 1) -
        φ 1 * (logDeriv β y 0 1 * logDeriv β y 2 2 - logDeriv β y 0 2 * logDeriv β y 2 1) +
          φ 2 * (logDeriv β y 0 1 * logDeriv β y 1 2 - logDeriv β y 0 2 * logDeriv β y 1 1)) := by
  have hs := star_mul_circle (ε y)
  have hs2 : star (ε y : ℂ) ^ 2 * (ε y : ℂ) ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  rw [density_eq_tri, density_eq_tri]
  simp only [logDeriv_mul_rotation hβ hε, tri, vec_zero, vec_one, vec_two]
  linear_combination ((logDeriv β y 0 0 + Complex.I / 2 * φ 0) * (logDeriv β y 1 1 * logDeriv β y 2 2 - logDeriv β y 1 2 * logDeriv β y 2 1) -
    (logDeriv β y 1 0 + Complex.I / 2 * φ 1) * (logDeriv β y 0 1 * logDeriv β y 2 2 - logDeriv β y 0 2 * logDeriv β y 2 1) +
      (logDeriv β y 2 0 + Complex.I / 2 * φ 2) * (logDeriv β y 0 1 * logDeriv β y 1 2 - logDeriv β y 0 2 * logDeriv β y 1 1)) * hs2

end QOU.HyperbolicVolume.Neumann
