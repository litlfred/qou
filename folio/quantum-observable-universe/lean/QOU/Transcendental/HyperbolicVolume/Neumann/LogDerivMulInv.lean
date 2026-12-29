import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.MaurerCartan

/-!
# The logarithmic derivative of `β u⁻¹`

Archimedean step: T3 logDeriv_mul_inv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

theorem logDeriv_mul_inv {β u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (hu : ∀ i j, ContDiffAt ℝ 2 (fun q => u q i j) p) (k : Fin 3) : logDeriv (fun q => β q * (u q)⁻¹) p k =
      conj (u p 1 1) (-u p 0 1) (-u p 1 0) (u p 0 0) (logDeriv β p k - logDeriv u p k) := by
  have hdet : ∀ g : SL2C, g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := fun g => sl_det g
  have ht : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ k, β p 0 0 * partialDeriv β p k 1 1 +
      β p 1 1 * partialDeriv β p k 0 0 - β p 0 1 * partialDeriv β p k 1 0 - β p 1 0 * partialDeriv β p k 0 1 = 0 := fun {β} hβ k =>
    trace_logDeriv (fun a b => (hβ a b).differentiableAt (by norm_num)) k
  have b1 : ∀ a b, HasFDerivAt (fun q => β q a b) (fderiv ℝ (fun q => β q a b) p) p := fun a b =>
    ((hβ a b).differentiableAt (by norm_num)).hasFDerivAt
  have u1 : ∀ a b, HasFDerivAt (fun q => u q a b) (fderiv ℝ (fun q => u q a b) p) p := fun a b =>
    ((hu a b).differentiableAt (by norm_num)).hasFDerivAt
  have e0 : ∀ q a, (β q * (u q)⁻¹) a 0 = β q a 0 * u q 1 1 - β q a 1 * u q 1 0 := fun q a => by
    simp [mul_entry, inv_entries]; ring
  have e1 : ∀ q a, (β q * (u q)⁻¹) a 1 = β q a 1 * u q 0 0 - β q a 0 * u q 0 1 := fun q a => by
    simp [mul_entry, inv_entries]; ring
  have d : ∀ (a b c e a' b' c' : Fin 2) (k : Fin 3), fderiv ℝ (fun q => β q a b * u q c e - β q a a' * u q b' c') p (Pi.single k 1) =
      partialDeriv β p k a b * u p c e + β p a b * partialDeriv u p k c e -
        (partialDeriv β p k a a' * u p b' c' + β p a a' * partialDeriv u p k b' c') := fun a b c e a' b' c' k => by
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1))
      (((b1 a b).mul (u1 c e)).sub ((b1 a a').mul (u1 b' c'))).fderiv).trans ?_
    simp [partialDeriv]
    ring
  rw [logDeriv_eq_left, logDeriv_eq_left, logDeriv_eq_left, ← left_mul_inv (hdet _) (ht hβ k) (hdet _) (ht hu k)]
  simp only [partialDeriv, e0, e1]
  have := d
  simp only [partialDeriv] at this
  simp only [this]

end QOU.HyperbolicVolume.Neumann
