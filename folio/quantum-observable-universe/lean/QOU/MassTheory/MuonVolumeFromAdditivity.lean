/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Which additivity makes a mass a multiple of the volume

The undressed muon mass is a multiple of the volume of its connector when it is a linear sum over ideal tetrahedra. This file separates the
kinds of additivity that force a multiple of the volume from those that do not.

* `exists_extensive_mass`: additivity over prime pieces leaves the value on each prime piece free. The figure-eight knot is prime.
* `cover_multiplicative_rescale`: multiplicativity under finite covers survives multiplication by any function that is constant along covers, so it
  leaves one free constant for each class of manifolds linked by covers.
* `mass_proportional_volume`: if the mass is additive and never decreases when the volume increases, then masses are in the ratio of volumes.

No measured value enters.
-/

namespace QOU.MassTheory.MuonVolumeFromAdditivity

/-- Every assignment of masses to prime pieces extends to a mass that is additive over collections of pieces. -/
theorem exists_extensive_mass {P R : Type*} [CommRing R] (f : P → R) :
    ∃ m : Multiset P →+ R, ∀ x, m {x} = f x :=
  ⟨{ toFun := fun s => (s.map f).sum
     map_zero' := by simp
     map_add' := fun s t => by simp }, fun x => by simp⟩

/-- `covers d N M` says that `N` is a `d`-fold cover of `M`. If `m` is multiplied by `d` on `d`-fold covers, so is `c · m` for every `c` that
takes the same value on a manifold and on its covers. -/
theorem cover_multiplicative_rescale {X R : Type*} [CommRing R] (covers : ℕ → X → X → Prop) (m c : X → R)
    (hm : ∀ d N M, covers d N M → m N = d * m M) (hc : ∀ d N M, covers d N M → c N = c M) :
    ∀ d N M, covers d N M → c N * m N = d * (c M * m M) := by
  intro d N M h
  rw [hm d N M h, hc d N M h]
  ring

section Proportional

variable {G R : Type*} [AddCommGroup G] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Archimedean R]

private theorem mul_le_of_monotone (vol m : G →+ R) (hmono : ∀ x y, vol x ≤ vol y → m x ≤ m y) (x : G) {y : G}
    (hy : 0 < vol y) : m x * vol y ≤ m y * vol x := by
  by_contra hlt
  have hd : 0 < m x * vol y - m y * vol x := sub_pos.mpr (not_le.mp hlt)
  have hmy : 0 ≤ m y := by
    have := hmono 0 y (by rw [map_zero]; exact hy.le)
    rwa [map_zero] at this
  obtain ⟨a, ha⟩ := Archimedean.arch (m y * vol y + 1) hd
  rw [nsmul_eq_mul] at ha
  obtain ⟨b, ⟨hb1, hb2⟩, _⟩ := existsUnique_zsmul_near_of_pos hy ((a : R) * vol x)
  rw [zsmul_eq_mul] at hb1 hb2
  push_cast at hb2
  have hle : m (a • x) ≤ m ((b + 1) • y) := by
    apply hmono
    rw [map_nsmul, map_zsmul, nsmul_eq_mul, zsmul_eq_mul]
    push_cast
    exact hb2.le
  rw [map_nsmul, map_zsmul, nsmul_eq_mul, zsmul_eq_mul] at hle
  push_cast at hle
  have h1 := mul_le_mul_of_nonneg_right hle hy.le
  have h2 := mul_le_mul_of_nonneg_left hb1 hmy
  linarith [h1, h2, ha, mul_comm (m y) (vol y)]

/-- **Additive and never decreasing with the volume means proportional to the volume.** -/
theorem mass_proportional_volume (vol m : G →+ R) (hmono : ∀ x y, vol x ≤ vol y → m x ≤ m y) {x y : G}
    (hx : 0 < vol x) (hy : 0 < vol y) : m x * vol y = m y * vol x :=
  le_antisymm (mul_le_of_monotone vol m hmono x hy) (mul_le_of_monotone vol m hmono y hx)

omit [IsStrictOrderedRing R] [Archimedean R] in
/-- A piece without volume then has no mass. -/
theorem mass_eq_zero_of_volume_eq_zero (vol m : G →+ R) (hmono : ∀ x y, vol x ≤ vol y → m x ≤ m y) {x : G} (hx : vol x = 0) :
    m x = 0 := by
  apply le_antisymm
  · have := hmono x 0 (by rw [map_zero, hx])
    rwa [map_zero] at this
  · have := hmono 0 x (by rw [map_zero, hx])
    rwa [map_zero] at this

end Proportional

end QOU.MassTheory.MuonVolumeFromAdditivity
