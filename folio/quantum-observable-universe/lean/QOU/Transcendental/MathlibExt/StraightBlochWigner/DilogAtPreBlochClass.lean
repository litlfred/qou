import MathlibExt.PlaneFrames
import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm
import QOU.Transcendental.MathlibExt.StraightTraceClass
import MathlibExt.PlaneBlochMap
import MathlibExt.HomologicalStability

/-!
# The straight class on two by two matrices, step 1 of 9: `dilogAt_preBlochClass`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.dilogAt_preBlochClass`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

/-- **The Bloch–Wigner function at a complex place**, as a homomorphism on the pre-Bloch group of a commutative ring. -/
noncomputable def dilogAt (σ : R →+* ℂ) : PreBlochGroup₂ R →+ ℝ :=
  QuotientAddGroup.lift _ (FreeAbelianGroup.lift fun a : AdmissibleUnit R => FiveTermProof.blochD (σ a.u)) (by
    rw [fiveTermSubgroup, AddSubgroup.closure_le]
    rintro _ ⟨p, rfl⟩
    have u (a : Rˣ) : σ a ≠ 0 := (a.isUnit.map σ).ne_zero
    have ui (a : Rˣ) : σ ((a⁻¹ : Rˣ) : R) = (σ a)⁻¹ := by
      refine eq_inv_of_mul_eq_one_left ?_
      rw [← map_mul, Units.inv_mul, map_one]
    have x1 := u p.oneSubX
    have y1 := u p.oneSubY
    have xy := u p.xSubY
    rw [p.val_oneSubX, map_sub, map_one] at x1
    rw [p.val_oneSubY, map_sub, map_one] at y1
    rw [p.val_xSubY, map_sub] at xy
    have h := blochWignerFiveTerm_blochD.five_term (σ p.x) (σ p.y) (u _) (sub_ne_zero.1 x1).symm (u _) (sub_ne_zero.1 y1).symm
      (sub_ne_zero.1 xy)
    have e : (1 - (σ p.x)⁻¹) / (1 - (σ p.y)⁻¹) = σ p.y * (1 - σ p.x) * (σ p.x * (1 - σ p.y))⁻¹ := by
      have hx := u p.x
      have hy := u p.y
      have hy' : σ p.y - 1 ≠ 0 := fun h => y1 (by linear_combination -h)
      have : 1 - (σ p.y)⁻¹ ≠ 0 := fun h => hy' (by field_simp at h; linear_combination h)
      field_simp
      ring
    rw [e] at h
    change FreeAbelianGroup.lift _ (fiveTermRel p) = 0
    simp only [fiveTermRel, map_add, map_sub, gen₂, FreeAbelianGroup.lift_apply_of, RogersUnitPair.entry₁, RogersUnitPair.entry₂,
      RogersUnitPair.entry₃, RogersUnitPair.entry₄, RogersUnitPair.entry₅, Units.val_mul, map_mul, ui, p.val_oneSubX,
      p.val_oneSubY, map_one, mul_inv_rev]
    simp only [div_eq_mul_inv, mul_inv_rev] at h
    exact h)

/-- The value on a generator of the pre-Bloch group. -/
theorem dilogAt_preBlochClass (σ : R →+* ℂ) (a : AdmissibleUnit R) : dilogAt σ (preBlochClass a) = FiveTermProof.blochD (σ a.u) :=
  FreeAbelianGroup.lift_apply_of _ a

end MathlibExt.GeneralLinear
