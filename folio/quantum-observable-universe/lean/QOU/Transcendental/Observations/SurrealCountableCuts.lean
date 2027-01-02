import QOU.Transcendental.Observations.ConwaySurrealField
import QOU.Observations.SurrealPowerSeries

/-!
# Conway's surreal numbers have countable cuts

The instance `CountableCuts Surreal`: between two sequences of surreal numbers, the first below the
second, lies a surreal number that is born before every other number between them. With it the
theorems of `QOU.Observations.SurrealPowerSeries` hold for Conway's surreal numbers.

Archimedean step: the embedding of `ℝ` (T3, `MathlibExt.SurrealNumbers.ofReal`).

-- Ref: [conway1976] Ch. 0 and Theorem 11.
-/

set_option autoImplicit false

open MathlibExt

universe u

namespace QOU.AppendixSurreals

/-- **Conway's surreal numbers have countable cuts**, by Conway's construction of `{L | R}` and the
simplicity theorem. -/
instance countableCutsConway : CountableCuts Surreal.{u} where
  exists_simplest L R h := by
    obtain ⟨x, hx⟩ := SurrealNumbers.exists_isCut (fun m : ULift.{u} ℕ => L m.down)
      (fun n : ULift.{u} ℕ => R n.down) fun m n => h m.down n.down
    exact ⟨x, fun m => hx.left_lt ⟨m⟩, fun n => hx.lt_right ⟨n⟩, fun z h1 h2 hne =>
      hx.birthday_lt_of_ne (fun i => h1 i.down) (fun j => h2 j.down) hne⟩

example (a : ℕ → ℝ) : ∃ x : Surreal.{u}, IsExpansion a x :=
  (exists_simplest_expansion a).imp fun _ h => h.1

end QOU.AppendixSurreals
