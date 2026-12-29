import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs

/-!
# Interior points of the tetrahedra are not glued

A point of a tetrahedron with positive barycentric coordinates is the only point in its class: only faces are glued.

Archimedean step: T1 eq_of_mk_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open QOU.Core.IdealGluingCombinatorics

theorem eq_of_mk_eq {n : ℕ} {G : Gluing n} {a b : Fin n × IdealSimplex} (hb : ∀ k, 0 < b.2.1 k)
    (h : (Quot.mk _ a : GluedSimplices G) = Quot.mk _ b) : a = b := by
  let f : GluedSimplices G → Prop := Quot.lift (fun c => c = b) fun c d hcd => by
    obtain ⟨k, h1, -, h2⟩ := hcd
    refine propext ⟨?_, ?_⟩
    · rintro rfl; exact absurd h1 (hb k).ne'
    · rintro rfl
      exact absurd ((h2 k).trans h1) (hb _).ne'
  exact (congrArg f h).mpr rfl

end QOU.HyperbolicVolume.TopologicalGluing
