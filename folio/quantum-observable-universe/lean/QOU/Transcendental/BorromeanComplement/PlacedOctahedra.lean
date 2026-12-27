import QOU.Core.BorromeanComplement.PlacedGluing
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanShapeAngles
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron

/-!
# The two octahedra of the Borromean complement as a placed gluing

The eight tetrahedra of `octGluing` have the shape `i`, so their dihedral angles are `π/2, π/4, π/4`. They are placed over the Gaussian
integers by `octPlace` (`QOU.Core.BorromeanComplement.PlacedGluing`). Here the vertices over `ℤ[i]` are compared with the ideal vertices of
the placed tetrahedra.

Archimedean step: T3 `DOct_vertex_spec`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.4.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.BorromeanGluing QOU.Core.MobiusDivisionRing QOU.Archimedean.IdealPoincare QOU.Archimedean.HyperbolicManifoldVolume

/-- **The two octahedra as a placed ideal gluing** of eight tetrahedra of shape `i`. -/
noncomputable def DOct : PlacedIdealGluing 8 where
  toGluing := octGluing
  g i := slMap GaussianInt.toComplex (octPlace i) * affinePlacement (z := Complex.I) (by simp) 0 (GaussianInt.toComplex (octSide i))
    (by rw [sub_zero, Ne, GaussianInt.toComplex_eq_zero]; exact octSide_ne i)
  t _ := 0
  α _ := Real.pi / 2
  β _ := Real.pi / 4
  γ _ := Real.pi / 4
  pair i k := slMap GaussianInt.toComplex (octPair i k)
  V i m e := GaussianInt.toComplex (octVertex i m e)

/-- **The vertices over `ℤ[i]` are the ideal vertices of the placed tetrahedra.** -/
theorem DOct_vertex_spec (i : Fin 8) (m : Fin 4) : ∃ κ : ℂ, κ ≠ 0 ∧ DOct.V i m = κ • DOct.stdVertex i m := by
  have hd : GaussianInt.toComplex (octSide i) - 0 ≠ 0 := by
    rw [sub_zero, Ne, GaussianInt.toComplex_eq_zero]; exact octSide_ne i
  obtain ⟨κ, hκ, h⟩ := exists_affine_placement (z := Complex.I) (by simp) 0 (GaussianInt.toComplex (octSide i)) hd m
  rw [QOU.Archimedean.KnotComplementPoincare.tetAngles_I.1, QOU.Archimedean.KnotComplementPoincare.tetAngles_I.2.2] at h
  refine ⟨κ, hκ, ?_⟩
  have hI : GaussianInt.toComplex ⟨0, 1⟩ = Complex.I := by apply Complex.ext <;> simp
  -- the vertices `∞, 0, d, i d` over `ℂ`
  have hc : (fun e => GaussianInt.toComplex (cornerVec ⟨0, 1⟩ (octSide i) m e)) =
      κ • stdVertexOf (affinePlacement (z := Complex.I) (by simp) 0 (GaussianInt.toComplex (octSide i)) hd) 0 (Real.pi / 2) (Real.pi / 4)
        m := by
    rw [← h]
    funext e
    fin_cases m <;> fin_cases e <;> simp [cornerVec, hI]
  have act : ∀ (A B : SL2C) x, (A * B).1.mulVec x = A.1.mulVec (B.1.mulVec x) := by
    intro A B x
    obtain ⟨e1, e2, e3, e4⟩ := sl_mul_entries A B
    ext j
    fin_cases j
    · change (_ : Fin 2 → ℂ) 0 = (_ : Fin 2 → ℂ) 0
      rw [sl_mulVec_zero, sl_mulVec_zero, sl_mulVec_zero, sl_mulVec_one, e1, e2]
      ring
    · change (_ : Fin 2 → ℂ) 1 = (_ : Fin 2 → ℂ) 1
      rw [sl_mulVec_one, sl_mulVec_one, sl_mulVec_zero, sl_mulVec_one, e3, e4]
      ring
  have hv : DOct.V i m = (slMap GaussianInt.toComplex (octPlace i)).1.mulVec
      (fun e => GaussianInt.toComplex (cornerVec ⟨0, 1⟩ (octSide i) m e)) :=
    funext fun e => RingHom.map_mulVec GaussianInt.toComplex _ _ e
  have hs : DOct.stdVertex i m = (slMap GaussianInt.toComplex (octPlace i)).1.mulVec
      (stdVertexOf (affinePlacement (z := Complex.I) (by simp) 0 (GaussianInt.toComplex (octSide i)) hd) 0 (Real.pi / 2) (Real.pi / 4) m) :=
    act _ _ _
  rw [hv, hc, hs]
  exact (slMap GaussianInt.toComplex (octPlace i)).1.mulVec_smul κ _

end QOU.Core.BorromeanComplement
