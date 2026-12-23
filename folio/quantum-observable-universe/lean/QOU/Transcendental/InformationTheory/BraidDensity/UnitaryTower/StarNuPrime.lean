import QOU.Transcendental.InformationTheory.BraidDensity.UnitaryTower.ToAlgExtR

/-!
# star ν'

One step of `UnitaryTower.lean`.

Archimedean step: T3 `star_ν'`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (D : Data ℂ V)

variable {D}

variable (hν : ∀ a, star (D.ν a) = D.ν a)

include hν

theorem star_ν' (a : V) : star (D.ν' a) = D.ν' a := by
  have h := congrArg star (D.inv a)
  rw [star_mul, hν, star_one] at h
  calc star (D.ν' a) = star (D.ν' a) * (D.ν a * D.ν' a) := by rw [D.inv, mul_one]
    _ = D.ν' a := by rw [← mul_assoc, h, one_mul]

end QOU.PathTower
