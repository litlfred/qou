import QOU.Transcendental.InformationTheory.BraidDensity.UnitaryTower
import Mathlib.GroupTheory.Commutator.Basic

/-!
# star δ

One step of `ClosedTower.lean`.

Archimedean step: T3 `star_δ`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

/-- Real amplitudes, a nonzero loop value, and two eigenvalues of absolute value one. -/
structure Braiding (V : Type u) [Fintype V] [DecidableEq V] extends Data ℂ V where
  real : ∀ a, star (ν a) = ν a
  δ_ne : δ ≠ 0
  /-- the eigenvalue off the image of the generator -/
  a : ℂ
  /-- the eigenvalue on the image of the generator -/
  b : ℂ
  ha : star a * a = 1
  hb : star b * b = 1
  hab : a ≠ b
  hab' : a ≠ -b
  /-- every level is nonzero -/
  nontriv : ∀ n, Nontrivial (Lev toData n)

variable (B : Braiding V)

instance (n : ℕ) : Nontrivial (Lev B.toData n) := B.nontriv n

theorem star_δ : star B.δ = B.δ := by
  have h := B.eig B.base
  have h' := congrArg star h
  rw [star_sum, star_mul', star_pow, B.real] at h'
  simp only [star_pow, B.real] at h'
  rw [h] at h'
  have hu : B.ν B.base ^ 2 ≠ 0 := pow_ne_zero _ fun h0 => by
    have := B.inv B.base; rw [h0, zero_mul] at this; exact zero_ne_one this
  exact (mul_right_cancel₀ hu h').symm

end QOU.PathTower
