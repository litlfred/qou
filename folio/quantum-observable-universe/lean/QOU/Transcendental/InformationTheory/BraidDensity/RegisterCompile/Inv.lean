import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.InvApplyApply

/-!
# RestrictsU.inv

One step of `RegisterCompile.lean`.

Archimedean step: T3 `RestrictsU.inv`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

theorem RestrictsU.inv {n s : ℕ} {c d : V} {Φ : P B.toData s c → P B.toData n d}
    {g : unitary (Lev B.toData n)} {g₀ : unitary (Lev B.toData s)} (h : RestrictsU Φ g g₀) :
    RestrictsU Φ g⁻¹ g₀⁻¹ := fun v => by
  have h1 := h ((g⁻¹).1 d v)
  have h2 : g.1 d ((g⁻¹).1 d v) = v := by
    have := inv_apply_apply g⁻¹ d v
    rwa [inv_inv] at this
  rw [h2] at h1
  rw [h1, inv_apply_apply]

end Words

end QOU.PathTower
