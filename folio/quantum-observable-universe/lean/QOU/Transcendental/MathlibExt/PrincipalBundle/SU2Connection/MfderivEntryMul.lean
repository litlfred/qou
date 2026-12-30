import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.DEntryEq

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The derivative of `h ↦ g h k` on matrix entries

Archimedean step: T3 SU2Sphere.mfderiv_entry_mul
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- The derivative of `h ↦ g h k`, on matrix entries. -/
theorem mfderiv_entry_mul (g k u : SU₂) (ζ : TangentSpace (𝓡 3) u) (i j : Fin 2) :
    mfderiv (𝓡 3) 𝓘(ℝ, ℂ) (fun h : SU₂ => (g * h * k).1 i j) u ζ =
      ∑ q, (∑ p, g.1 i p * dEntry u p q ζ) * k.1 q j := by
  let L : ℂ² →L[ℝ] ℂ := ∑ q, ∑ p, (g.1 i p * k.1 q j) • entryMap p q
  have hL : ∀ z, L z = ∑ q, (∑ p, g.1 i p * entryMap p q z) * k.1 q j := fun z => by
    simp only [L, Fin.sum_univ_two, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
      smul_eq_mul]
    ring
  have e : (fun h : SU₂ => (g * h * k).1 i j) = fun h => L (homeo h) := funext fun h => by
    rw [hL]
    simp only [← entry_eq]
    rfl
  rw [e]
  refine ((mfderiv_clm_row L u ζ).trans (hL _)).trans ?_
  simp only [dEntry_eq]

end SU2Sphere
