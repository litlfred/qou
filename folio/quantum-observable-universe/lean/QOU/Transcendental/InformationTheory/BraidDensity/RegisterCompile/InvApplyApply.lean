import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords
import QOU.Transcendental.InformationTheory.BraidDensity.QubitCircuits
import HeckeTemperleyLieb.PathTowerRegister
import Mathlib.Analysis.SpecialFunctions.Log.Base

/-!
# inv apply apply

One step of `RegisterCompile.lean`.

Archimedean step: T3 `inv_apply_apply`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

/-- The unitary `g` acts on the paths `Φ u` as `g₀` acts on the paths `u`. -/
def RestrictsU {n s : ℕ} {c d : V} (Φ : P B.toData s c → P B.toData n d)
    (g : unitary (Lev B.toData n)) (g₀ : unitary (Lev B.toData s)) : Prop :=
  ∀ v, restr Φ (g.1 d v) = g₀.1 c (restr Φ v)

theorem inv_apply_apply {n : ℕ} (g : unitary (Lev B.toData n)) (d : V)
    (v : EuclideanSpace ℂ (P B.toData n d)) : (g⁻¹).1 d (g.1 d v) = v := by
  have h : (g⁻¹).1 * g.1 = 1 := congrArg Subtype.val (inv_mul_cancel g)
  exact congrArg (fun f : Lev B.toData n => f d v) h

end Words

end QOU.PathTower
