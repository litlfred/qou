import QOU.Transcendental.MassTheory.OrthoschemeTiling
import QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle
import QOU.Transcendental.MassTheory.IdealTetEqChimney

/-!
# `MostowIdealTetVolume`, step 1 of 4: `idealTetVolume_eq_lambda_sum`

Split from `QOU.Transcendental.MassTheory.MostowIdealTetVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MostowIdealTetVolume.lean`.

Archimedean step: T3 idealTetVolume_eq_lambda_sum
-/

set_option linter.dupNamespace false
namespace QOU.Archimedean.MostowIdealTetVolume

open MeasureTheory
open QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky
open QOU.Archimedean.HyperbolicVolume

-- @conjecture: primary  (T2 geometric input — depends on no other conjecture class)

/-- **The ideal-tetrahedron region + its dihedral angles, as a §3b conditional
class.**

A datum supplies, for every acute admissible dihedral-angle triple `(α, β, γ)`,
the region `tetRegion α β γ` that a genuine ideal tetrahedron of those dihedral
angles occupies in Milnor's normalized position, together with:

* `region_eq_chimney`: the region IS a vertical chimney over the inscribed
  triangle (Milnor's normalization — the cited geometric input); and
* `tetDihedralAngles`: the region's **three ∞-edge dihedral angles are
  `(α, β, γ)`** — the real geometric content, PROVED in File 4 for the chimney
  (`chimney_infedge_dihedral_eq_vertexAngle`).  This field carries the dihedral
  angles, not the volume conclusion, and cannot be met by an arbitrary chimney
  over the wrong triangle. -/
class MostowIdealTetVolume where
  /-- The region an ideal tetrahedron of dihedral angles `(α, β, γ)` occupies in
  the upper half-space `H³`, in Milnor's normalized position. -/
  tetRegion : ℝ → ℝ → ℝ → Set (Fin 3 → ℝ)
  /-- **Milnor's normalization (cited geometric input).**  For an acute admissible
  triple, the region equals the vertical chimney over the inscribed triangle. -/
  region_eq_chimney : ∀ {α β γ : ℝ}, 0 < α → 0 < β → 0 < γ →
    α < Real.pi / 2 → β < Real.pi / 2 → γ < Real.pi / 2 → α + β + γ = Real.pi →
    ∃ t : ℝ, tetRegion α β γ = chimney (inscribedTriangle 1 t α β γ) 1
  /-- **The dihedral-angle content (PROVED in File 4 for the realizing chimney).**
  There is a normalized position `t` in which the region is the chimney over the
  inscribed triangle AND the three ∞-edge dihedral angles — the hyperbolic angles
  between the interior edge-perpendicular in-face vectors of the pairs of vertical
  faces — are exactly `(α, β, γ)`.  This is the real geometric content the class
  requires of an instance; it is discharged by
  `chimney_infedge_dihedral_eq_vertexAngle`. -/
  tetDihedralAngles : ∀ {α β γ : ℝ}, 0 < α → 0 < β → 0 < γ →
    α < Real.pi / 2 → β < Real.pi / 2 → γ < Real.pi / 2 → α + β + γ = Real.pi →
    ∃ t : ℝ, tetRegion α β γ = chimney (inscribedTriangle 1 t α β γ) 1
      ∧ dihedralAngle 1 (edgePerp (chordNormal (t + γ)) 1)
          (edgePerp (chordNormal (t + 2 * γ + 2 * α + β)) (-1)) = α
      ∧ dihedralAngle 1 (edgePerp (chordNormal (t + γ)) (-1))
          (edgePerp (chordNormal (t + 2 * γ + α)) 1) = β
      ∧ dihedralAngle 1 (edgePerp (chordNormal (t + 2 * γ + α)) (-1))
          (edgePerp (chordNormal (t + 2 * γ + 2 * α + β)) 1) = γ

/-- **T2, on the class (§3b-cond).**  The genuine hyperbolic volume
`dx dy dz / z³` of the ideal-tetrahedron region of acute dihedral angles
`(α, β, γ)` equals `Λ(α) + Λ(β) + Λ(γ)`.

**Derived, not assumed**: the class supplies only that the region is a chimney
(`region_eq_chimney`); the volume value comes from the already-PROVED, sorry-free
`hypVolume_chimney_inscribedTriangle`.  The proof does real work — `rw` the region
identity, then discharge with the proved analytic theorem. -/
theorem idealTetVolume_eq_lambda_sum [MostowIdealTetVolume]
    {α β γ : ℝ} (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < Real.pi / 2) (hβ : β < Real.pi / 2) (hγ : γ < Real.pi / 2)
    (hsum : α + β + γ = Real.pi) :
    hypVolume (MostowIdealTetVolume.tetRegion α β γ)
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  obtain ⟨t, ht⟩ :=
    MostowIdealTetVolume.region_eq_chimney hα0 hβ0 hγ0 hα hβ hγ hsum
  rw [ht]
  exact hypVolume_chimney_inscribedTriangle (by norm_num) hα0 hβ0 hγ0 hα hβ hγ hsum

end QOU.Archimedean.MostowIdealTetVolume
