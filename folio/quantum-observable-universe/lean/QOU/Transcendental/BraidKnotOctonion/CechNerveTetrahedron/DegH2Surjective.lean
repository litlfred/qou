import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegCechEqOneIff
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 8 of 9: `degH2_surjective`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degH2_surjective
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)
variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

omit [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G] in
/-- **`KummerSurfaceData` at the level of one cover.** On any space carrying a
`TetCover`, with the tetrahedral cover as the only admissible cover, the degree
maps exist and have the required properties. This is a statement about the
cover, NOT about the colimit over all open covers (step C2). -/
noncomputable def kummerSurfaceData_tet (n : ℕ) [NeZero n] :
    KummerSurfaceData X n (· = tetCover U) where
  deg x := Multiplicative.toAdd (degCech hU x)
  degN x := ((Multiplicative.toAdd (kappaSection n (degCech hU x)) : ℤ) : ZMod n)
  degN_eq_zero_iff 𝒰 h𝒰 x := by
    subst h𝒰
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd, ← kappa_eq_one_iff, kappa_kappaSection,
      degCech_eq_one_iff]
  degN_map x := by
    rw [degCech_map hU (kappa n) (continuous_kappa n)]
    set d := degCech hU x
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
    have h1 : kappa n (d * (kappaSection n (kappa n d))⁻¹) = 1 := by
      rw [map_mul, map_inv, kappa_kappaSection, mul_inv_cancel]
    rw [kappa_eq_one_iff] at h1
    simpa [toAdd_mul, toAdd_inv, sub_eq_add_neg] using h1

theorem degH2_surjective (hE : ∀ x : X, ∃ m : Fin 4, x ∉ U m) :
    Function.Surjective (degH2 (G := G) hU) :=
  fun g => ⟨(faceCocycle hE g).class, deg_faceCocycle hU hE g⟩
end CentralExtension.Cech
