import QOU.Core.AngledGluing
import QOU.Core.CuspWalk

/-!
# The cusps of a gluing

The triangles of the vertex links, one for each corner of a tetrahedron, are glued along their sides. `Cusp G` is the set of the
components of the links. For an ideal triangulation of a manifold with torus cusps there is one component for each torus.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.3, 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkCusp

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk

variable {n : ℕ} {H : Type*} [Group H]

/-- **The components of the vertex links.** -/
def Cusp (G : Gluing n) : Type :=
  Quot fun c c' : Fin n × Fin 4 => ∃ k, k ≠ c.2 ∧ c' = ((G.partner c.1 k).1, G.perm c.1 k c.2)

/-- The component that contains the triangle of a corner. -/
def cuspOf (G : Gluing n) (c : Fin n × Fin 4) : Cusp G := Quot.mk _ c

variable {G : Gluing n} {pair : Fin n → Fin 4 → H} {c c' : Fin n × Fin 4}

/-- A walk stays in its component. -/
theorem cuspOf_eq_of_reach {h : H} (r : CuspReach G pair c c' h) : cuspOf G c' = cuspOf G c := by
  induction r with
  | base => rfl
  | step k hk _ ih => exact (Quot.sound ⟨k, hk, rfl⟩).symm.trans ih

/-- **Two triangles of a component are joined by a walk.** -/
theorem exists_reach (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (h : cuspOf G c = cuspOf G c') : ∃ h, CuspReach G pair c c' h := by
  have h1 := Quot.eqvGen_exact h
  clear h
  induction h1 with
  | rel _ _ h =>
    obtain ⟨k, hk, rfl⟩ := h
    exact ⟨_, .step k hk .base⟩
  | refl => exact ⟨1, .base⟩
  | symm _ _ _ ih =>
    obtain ⟨_, a⟩ := ih
    exact ⟨_, a.symm hwf hpp⟩
  | trans _ _ _ _ _ i1 i2 =>
    obtain ⟨_, a⟩ := i1
    obtain ⟨_, b⟩ := i2
    exact ⟨_, a.trans b⟩

end QOU.Core.CuspLinkCusp
