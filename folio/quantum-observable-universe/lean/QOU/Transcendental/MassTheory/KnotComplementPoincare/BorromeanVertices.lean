import QOU.Core.BorromeanGluing
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanPlacement
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanShapeAngles

/-!
# `KnotComplementPoincare`: the two ideal octahedra of the Borromean rings, placed

Eight ideal tetrahedra of shape `i`, four around the axis of each octahedron, each with a vertex
at `∞`. The gluing, the pairing words and the vertices in `ℤ[i]` are in
`QOU.Core.BorromeanGluing`; this module places them in the upper half space.

Archimedean step: T2 DBor_vertex_spec
Ref: [thurston1978] Ch. 6
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.BorromeanGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.IdealPoincare
open _root_.BlochWignerLobachevsky

/-- **The Borromean rings as a placed ideal gluing** of eight tetrahedra of shape `i`. -/
noncomputable def DBor : PlacedIdealGluing 8 where
  toGluing := bGluing
  g := fun i => affinePlacement (z := Complex.I) (by simp) (borCentre i) (borCorner i)
    (by bor_corner_ne i)
  t := fun _ => 0
  α := fun _ => Real.pi / 2
  β := fun _ => Real.pi / 4
  γ := fun _ => Real.pi / 4
  pair := fun i k => slMap GaussianInt.toComplex (bPair i k)
  V := bVOver GaussianInt.toComplex

/-- **The vertices over `ℤ[i]` are the ideal vertices of the placed chimneys.** -/
theorem DBor_vertex_spec (i : Fin 8) (m : Fin 4) :
    ∃ κ : ℂ, κ ≠ 0 ∧ DBor.V i m = κ • DBor.stdVertex i m := by
  have hI : (1 - Complex.I : ℂ) ≠ 0 := fun h => by simpa using congrArg Complex.re h
  obtain ⟨κ, hκ, h⟩ := exists_affine_placement (z := Complex.I) (by simp) (borCentre i)
    (borCorner i) (by bor_corner_ne i) m
  rw [tetAngles_I.1, tetAngles_I.2.2] at h
  refine ⟨(![1, 1 - Complex.I, 1, 1] : Fin 4 → ℂ) m * κ, mul_ne_zero ?_ hκ, ?_⟩
  · fin_cases m <;> simp [hI]
  · rw [mul_smul]
    refine Eq.trans ?_ (congrArg (fun v => (![1, 1 - Complex.I, 1, 1] : Fin 4 → ℂ) m • v) h)
    show bVOver GaussianInt.toComplex i m = _
    funext e
    fin_cases i <;> fin_cases m <;> fin_cases e <;> apply Complex.ext <;>
      norm_num [bVOver, bV, borCentre, borCorner, GaussianInt.toComplex_def₂]

end QOU.Archimedean.KnotComplementPoincare
