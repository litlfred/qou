import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.MaurerCartan

/-!
# The Chern–Simons density of two frame fields

Let `β` and `u` be maps to `SL(2, ℂ)`. The pullback of `h ∧ e ∧ f` by `β u⁻¹` is the pullback by `β` minus the pullback by `u`, up to the
exact form `½ d tr(β⁻¹dβ ∧ u⁻¹du)`. For two frame fields `s`, `s'` this is used with `u = s'⁻¹ s`, which is invariant under `Γ`.

Archimedean step: T3 density_mul_inv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The coefficient of `dxᵢ ∧ dxⱼ` in `tr(β⁻¹dβ ∧ u⁻¹du)`. -/
noncomputable def mixed (β u : (Fin 3 → ℝ) → SL2C) (i j : Fin 3) (p : Fin 3 → ℝ) : ℂ :=
  tr (logDeriv β p i) (logDeriv u p j) - tr (logDeriv β p j) (logDeriv u p i)

/-- **The density of `β u⁻¹`.** -/
theorem density_mul_inv {β u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (hu : ∀ i j, ContDiffAt ℝ 2 (fun q => u q i j) p) : 2 * density (fun q => β q * (u q)⁻¹) p = 2 * density β p - 2 * density u p +
      (fderiv ℝ (mixed β u 1 2) p (Pi.single 0 1) + fderiv ℝ (mixed β u 2 0) p (Pi.single 1 1) +
        fderiv ℝ (mixed β u 0 1) p (Pi.single 2 1)) := by
  have hdet : ∀ g : SL2C, g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := fun g => sl_det g
  have hl := logDeriv_mul_inv hβ hu
  have hd1 : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ i m,
      HasFDerivAt (fun q => logDeriv β q i m) (fderiv ℝ (fun q => logDeriv β q i m) p) p := fun {β} hβ i m =>
    (differentiableAt_logDeriv hβ i m).hasFDerivAt
  have hm : ∀ i j k, fderiv ℝ (mixed β u i j) p (Pi.single k 1) = tr (dLogDeriv β p k i) (logDeriv u p j) +
      tr (logDeriv β p i) (dLogDeriv u p k j) - (tr (dLogDeriv β p k j) (logDeriv u p i) + tr (logDeriv β p j) (dLogDeriv u p k i)) :=
    fun i j k => by
    have t1 : ∀ i j, HasFDerivAt (fun q => tr (logDeriv β q i) (logDeriv u q j)) _ p := fun i j =>
      ((((hd1 hβ i 0).mul (hd1 hu j 0)).const_mul 2).add ((hd1 hβ i 1).mul (hd1 hu j 2))).add ((hd1 hβ i 2).mul (hd1 hu j 1))
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) ((t1 i j).sub (t1 j i)).fderiv).trans ?_
    simp [tr, dLogDeriv]
    ring
  have key := tri_add (A := fun i => logDeriv β p i) (B := fun i => -logDeriv u p i) (dA := dLogDeriv β p) (dB := fun k i => -dLogDeriv u p k i)
    (maurerCartan hβ) (fun k i => by
      rw [show -dLogDeriv u p k i - -dLogDeriv u p i k = -(dLogDeriv u p k i - dLogDeriv u p i k) by abel, maurerCartan hu k i]
      funext m
      fin_cases m <;> simp [br] <;> ring)
  rw [density_eq_tri, hl, hl, hl, tri_conj (by linear_combination hdet (u p)), density_eq_tri, density_eq_tri, hm, hm, hm]
  simp only [← sub_eq_add_neg] at key
  rw [key]
  simp only [tri, tr, Pi.neg_apply]
  ring

end QOU.HyperbolicVolume.Neumann
