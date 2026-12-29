/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.DualNumber

/-!
# A natural evaluation on the constant lift through the tangent tower

A point of the `n`-fold tangent group `Tⁿ G` over an algebra `S` is a point of `G` over
`S[ε₁, …, εₙ]`, with `εᵢ² = 0`. So a flat `G`-connection lifts through the tangent tower as a flat
connection over these algebras, and any evaluation that is natural in the algebra gives a value in
`S[ε₁, …, εₙ]`. The contribution of level `n` is its coefficient at `ε₁ ⋯ εₙ`.

* `TangentTower.level`: the algebra `S[ε₁, …, εₙ]`.
* `TangentTower.const`: the constants `S → S[ε₁, …, εₙ]`, which give the zero section `G → Tⁿ G`.
* `TangentTower.top`: the coefficient at `ε₁ ⋯ εₙ`.
* `TangentTower.contribution_const`: on the constant lift the contribution of level `0` is the value
  itself and the contribution of every level `n ≥ 1` is zero.
-/

open CategoryTheory

universe u v w

namespace TangentTower

variable (R : Type u) [CommRing R] (S : CommAlgCat.{v} R)

/-- The algebra `S[ε₁, …, εₙ]` with `εᵢ² = 0`. -/
def level : ℕ → CommAlgCat.{v} R
  | 0 => S
  | n + 1 => .of R (DualNumber (level n))

/-- The inclusion of the constants. -/
def const : ∀ n, S ⟶ level R S n
  | 0 => 𝟙 S
  | n + 1 => const n ≫ CommAlgCat.ofHom (TrivSqZeroExt.inlAlgHom R (level R S n) (level R S n))

/-- The coefficient at `ε₁ ⋯ εₙ`. -/
def top : ∀ n, level R S n →+ S
  | 0 => AddMonoidHom.id S
  | n + 1 => (top n).comp (TrivSqZeroExt.sndHom (level R S n) (level R S n)).toAddMonoidHom

theorem top_const_succ (n : ℕ) (s : S) : top R S (n + 1) (const R S (n + 1) s) = 0 :=
  map_zero (top R S n)

variable {R S}

/-- **The level contributions of a constant lift.** Let `F` send an algebra to a set, for instance to
the flat `G`-connections over it, and let `E` be an evaluation natural in the algebra. For the constant
lift of `x ∈ F(S)`, level `0` contributes `E(x)` and every level `n ≥ 1` contributes `0`. -/
theorem contribution_const {F : CommAlgCat.{v} R ⥤ Type v} (E : F ⟶ forget (CommAlgCat.{v} R))
    (x : F.obj S) (n : ℕ) :
    top R S n (E.app (level R S n) (F.map (const R S n) x)) = if n = 0 then E.app S x else 0 := by
  have h : E.app (level R S n) (F.map (const R S n) x) = const R S n (E.app S x) :=
    ConcreteCategory.congr_hom (E.naturality (const R S n)) x
  rw [h]
  cases n with
  | zero => rfl
  | succ n => exact top_const_succ R S n _

end TangentTower
