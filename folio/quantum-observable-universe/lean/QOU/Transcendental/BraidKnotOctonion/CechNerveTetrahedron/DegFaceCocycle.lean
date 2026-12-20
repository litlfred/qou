import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegMap
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 3 of 9: `deg_faceCocycle`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deg_faceCocycle
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)
variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

/-- The tetrahedral family as a cover of `X` (indices `Fin 4`). -/
def tetCover (U : Fin 4 → Opens X) : Cover.{0} (⊤ : Opens X) :=
  ⟨Fin 4, U, fun _ => homOfLE le_top⟩

/-! ### Surjectivity when no point lies in all four sets -/

omit [IsTopologicalGroup G] [DiscreteTopology G] in
/-- The 2-cocycle with value `g` on the oriented face `(1,2,3)` and `1` elsewhere,
when no point of `X` lies in all four sets. -/
def faceCocycle (hE : ∀ x : X, ∃ m : Fin 4, x ∉ U m) (g : G) :
    TwoCocycle U (contPresheaf X G) where
  ev i j k T _ _ _ := (ContinuousMap.const T (g ^ tri i j k) : C(T, G))
  ev_precomp _ _ _ _ _ _ _ _ _ := rfl
  cocycle i j k l T a b c d := by
    by_cases h : AllDistinct i j k l
    · refine ContinuousMap.ext fun x => (?_ : False).elim
      obtain ⟨m, hm⟩ := hE x.1
      rcases cover_of_allDistinct i j k l h m with rfl | rfl | rfl | rfl
      · exact hm (leOfHom a x.2)
      · exact hm (leOfHom b x.2)
      · exact hm (leOfHom c x.2)
      · exact hm (leOfHom d x.2)
    · refine ContinuousMap.ext fun x => ?_
      change g ^ tri i j k * g ^ tri i k l = g ^ tri j k l * g ^ tri i j l
      rw [← zpow_add, ← zpow_add, tri_cocycle i j k l h]

/-- **The degree is onto** when no point lies in all four sets. -/
theorem deg_faceCocycle (hE : ∀ x : X, ∃ m : Fin 4, x ∉ U m) (g : G) :
    deg hU (faceCocycle hE g).toTwoCochain = g := by
  change g ^ tri 1 2 3 * (g ^ tri 0 2 3)⁻¹ * g ^ tri 0 1 3 * (g ^ tri 0 1 2)⁻¹ = g
  simp [tri]
end CentralExtension.Cech
