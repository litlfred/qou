import QOU.Core.RileyMappingTorusLetterGluing
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVertices
import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterGroups

/-!
# The four regular ideal tetrahedra of `M_V = m203`, placed

The gluing, face pairings, vertex vectors and cusp potential are exact data over `ℤ[ω]` in
`QOU.Core.RileyMappingTorusLetterGluing`. Here they are placed in `ℍ³`: tetrahedron `i` is
Riley's tetrahedron `T₁` (`i = 0, 2`) or `T₂` (`i = 1, 3`) of `4₁` translated by the Eisenstein
integer `zV i`, so it is placed by `placeAt (m + zV i)` where `placeAt m` places the `4₁`
tetrahedron. The face pairings are `φC (pairQ i k)`.

**Theorem (`DV_vertex_spec`).** The vertex vectors are the ideal vertices of the placed
tetrahedra. The proof translates `D41_vertex_spec`: `placeAt (m + z) = T(z) · placeAt m` and the
vertex vectors of `DV` are those of `D41` moved by `T(z)`.

Archimedean step: T2 DV_vertex_spec

-- Ref: [thurston1978] Ch. 4 (ideal triangulations)
-/

set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.RileyMappingTorusLetterGluing
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyParabolicRepresentation
open QOU.Core.MobiusDivisionRing QOU.Archimedean.IdealPoincare QOU.Archimedean.KnotComplementPoincare
open QOU.Core.QuaternionPoincare

/-- The Eisenstein translation of tetrahedron `i`. -/
def zV : Fin 4 → Eis := ![⟨-1, 0⟩, ⟨-1, -1⟩, ⟨-2, -1⟩, ⟨-1, -2⟩]

/-- Which of Riley's two `4₁` tetrahedra tetrahedron `i` translates. -/
def kV : Fin 4 → Fin 2 := ![0, 1, 0, 1]

/-- The `4₁` placement centres. -/
noncomputable def mV : Fin 2 → ℂ := ![⟨1 / 2, -(Real.sqrt 3 / 6)⟩, ⟨-(1 / 2), Real.sqrt 3 / 6⟩]

/-- **`M_V` as a placed ideal gluing**: four regular ideal tetrahedra, translates of Riley's. -/
noncomputable def DV : PlacedIdealGluing 4 where
  toGluing := vlGluing
  g i := placeAt (mV (kV i) + ιC (zV i))
  t i := ![Real.pi / 6, Real.pi / 2] (kV i)
  α := fun _ => Real.pi / 3
  β := fun _ => Real.pi / 3
  γ := fun _ => Real.pi / 3
  pair i k := φC (pairQ i k)
  V i m := ![ιC (vlV i m).1, ιC (vlV i m).2]

/-- **The vertex vectors of `DV` are the ideal vertices of the placed tetrahedra.** -/
theorem DV_vertex_spec (i : Fin 4) (m : Fin 4) :
    ∃ κ : ℂ, κ ≠ 0 ∧ DV.V i m = κ • DV.stdVertex i m := by
  obtain ⟨κ, hκ, h⟩ := D41_vertex_spec (kV i) m
  refine ⟨κ, hκ, ?_⟩
  -- the translation by `s`, as an element of `SL(2, ℂ)`
  let tSL : ℂ → SL2C := fun s => ⟨translation s, det_translation s⟩
  have ext : ∀ g h : SL2C, (∀ a b, g a b = h a b) → g = h := fun g h e =>
    Subtype.ext (funext fun a => funext fun b => e a b)
  have tmul : ∀ s r : ℂ, tSL s * tSL r = tSL (r + s) := fun s r => by
    refine ext _ _ fun a b => ?_
    show (translation s * translation r) a b = translation (r + s) a b
    fin_cases a <;> fin_cases b <;> simp [translation, add_comm]
  have hg : DV.g i = tSL (ιC (zV i)) * D41.g (kV i) := by
    have hD : D41.g (kV i) = placeAt (mV (kV i)) := by fin_cases i <;> rfl
    rw [hD]
    apply Subtype.ext
    show translation (mV (kV i) + ιC (zV i)) * _ = translation (ιC (zV i)) * (translation (mV (kV i)) * _)
    rw [← mul_assoc]
    congr 1
    exact (congrArg Subtype.val (tmul (ιC (zV i)) (mV (kV i)))).symm
  set T := (tSL (ιC (zV i))).1
  have hstd : DV.stdVertex i m = T.mulVec (D41.stdVertex (kV i) m) := by
    have ht : DV.t i = D41.t (kV i) := by fin_cases i <;> rfl
    show (DV.g i).1.mulVec _ = T.mulVec ((D41.g (kV i)).1.mulVec _)
    rw [hg, T.mulVec_mulVec, ht]
    rfl
  have hV : DV.V i m = T.mulVec (D41.V (kV i) m) := by
    have hw : ∀ (x y : ℤ), ιC ⟨x, y⟩ = (x : ℂ) + y * omega := fun _ _ => rfl
    fin_cases i <;> fin_cases m <;> ext a <;> fin_cases a <;>
      simp [T, tSL, DV, D41, vlV, zV, kV, figV, pt, ptInf, hw, translation] <;> ring
  rw [hV, h, T.mulVec_smul, hstd]

end QOU.Archimedean.KnotComplementVolume
