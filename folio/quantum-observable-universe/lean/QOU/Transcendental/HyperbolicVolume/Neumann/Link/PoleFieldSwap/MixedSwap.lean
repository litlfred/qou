import QOU.Core.SphereRotate
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap.TrConj

/-!
# `mixed_swap`

The mixed form in the other order.

Archimedean step: T1 mixed_swap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The mixed form in the other order. -/
theorem mixed_swap {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : IsLift s p β) (hσ : IsLift s' p σ) (i j : Fin 3) :
    mixed σ (fun q => (β q)⁻¹ * σ q) i j p = -mixed β (fun q => (σ q)⁻¹ * β q) i j p := by
  have hu := (hβ.inv_mul hσ).contDiffAt
  have h1 : (fun q => β q * ((σ q)⁻¹ * β q)⁻¹) = σ := funext fun q => by group
  have h2 : (fun q => (1 : SL2C) * ((σ q)⁻¹ * β q)⁻¹) = fun q => (β q)⁻¹ * σ q := funext fun q => by group
  have e1 := logDeriv_mul_inv hβ.contDiffAt hu
  have e2 := logDeriv_mul_inv (β := fun _ => 1) (p := p) (fun i j => contDiffAt_const) hu
  rw [h1] at e1
  rw [h2, logDeriv_const] at e2
  have hdet := sl_det ((σ p)⁻¹ * β p)
  have ht := fun x y => tr_conj (x := x) (y := y) (a := ((σ p)⁻¹ * β p) 1 1) (b := -((σ p)⁻¹ * β p) 0 1) (c := -((σ p)⁻¹ * β p) 1 0)
    (d := ((σ p)⁻¹ * β p) 0 0) (by linear_combination hdet)
  simp only [mixed, e1, e2, ht]
  simp only [tr, Pi.sub_apply, Pi.zero_apply]
  ring

end QOU.HyperbolicVolume.Neumann
