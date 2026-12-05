import QOU.Transcendental.MassTheory.KZMonodromyTowerLevel

/-!
# The global KZ Step-2 class gives the level-wise one

`KZMonodromyTower` (maps `φ m` on the whole tower) and `KZMonodromyTowerLevel` (maps on `T.H m`
only) are the two forms of the KZ Step-2 class. `ofGlobal` restricts each `φ m` to `T.H m`: every
instance of the old class is one of the new, so nothing the old class proved is lost. The old class
has no instance at level `m ≥ 2` (see `KZMonodromyTowerLevel`); this comparison is kept so that
statements made against it still transfer.

Archimedean step: T2 `KZMonodromyTowerLevel.ofGlobal` (the comparison of the two analytic classes;
every field is copied, and the separation field is re-read inside each level).
-/

namespace QOU.Mass.KZGeom

open QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.MathlibExt.SeparatedLevel

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

namespace KZMonodromyTowerLevel

variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

/-- **The old class gives the new one.** Restrict each `φ m : A →+* Mat m` to `T.H m`. -/
theorem ofGlobal {φ' : ∀ m : ℕ, A →+* Mat m}
    [h : KZMonodromyTower T q ε χ κ c φ' U] :
    KZMonodromyTowerLevel T q ε χ κ c (fun m => (φ' m).comp (T.H m).val.toRingHom) U where
  transport := h.transport
  gen m j := h.gen m j
  scalar m r := h.scalar m r
  χ_q := h.χ_q
  separating n a b ha hb hab := by
    obtain ⟨N, hN⟩ := hab
    exact h.separating a b ⟨max N n, fun m hm =>
      hN m (le_of_max_le_right hm) (le_of_max_le_left hm)⟩
  shadow_at_one := h.shadow_at_one

end KZMonodromyTowerLevel

end QOU.Mass.KZGeom
