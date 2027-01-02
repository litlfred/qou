import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.Inv

/-!
# restrictsU gate

One step of `RegisterCompile.lean`.

Archimedean step: T3 `restrictsU_gate`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

theorem restrictsU_gate {N s : ℕ} {c d : V} {Φ : P B.toData (s + 1) c → P B.toData (N + 1) d}
    {J : Fin N} {j : Fin s} (h : Restricts Φ (gen (D := B.toData) N J) (gen s j)) :
    RestrictsU Φ (gate B N J) (gate B s j) := fun v => by
  refine PiLp.ext fun u => ?_
  exact ((Restricts.one Φ).smul B.a |>.add ((h.smul B.δ⁻¹).smul (B.b - B.a))) v u

end Words

end QOU.PathTower
