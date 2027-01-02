import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Rep
import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3

/-!
# The Lie algebra of `SU(2) × SU(2)`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.exists_exp`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open NormedSpace

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The algebra that contains `SU(2) × SU(2)`. -/
abbrev EndQQ := EndQ × EndQ

/-- The representation of `SU(2) × SU(2)`. -/
noncomputable def rep2 : SS →* EndQQ := rep1.prodMap rep1

/-- The infinitesimal left multiplications. -/
noncomputable def lmulCC : V3 × V3 →ₗ[ℝ] EndQQ :=
  (lmulC ∘ₗ LinearMap.inr ℝ ℝ V3).prodMap (lmulC ∘ₗ LinearMap.inr ℝ ℝ V3)

/-- The Lie algebra of `SU(2) × SU(2)`. -/
noncomputable def lieSS : LieSubalgebra ℝ EndQQ where
  toSubmodule := LinearMap.range lmulCC
  lie_mem' := by
    rintro _ _ ⟨v, rfl⟩ ⟨w, rfl⟩
    exact ⟨((2 : ℝ) • crossProduct v.1 w.1, (2 : ℝ) • crossProduct v.2 w.2), Prod.ext
      (ContinuousLinearMap.ext fun z => (lmul_bracket v.1 w.1 z).symm)
      (ContinuousLinearMap.ext fun z => (lmul_bracket v.2 w.2 z).symm)⟩

instance : FiniteDimensional ℝ lieSS :=
  FiniteDimensional.finiteDimensional_submodule lieSS.toSubmodule

/-- **The exponentials of the Lie algebra lie in the group.** -/
theorem exists_exp {a : EndQQ} (ha : a ∈ lieSS) : ∃ g, rep2 g = exp a := by
  let _ : NormedAlgebra ℚ EndQ := NormedAlgebra.restrictScalars ℚ ℝ EndQ
  obtain ⟨v, rfl⟩ := ha
  obtain ⟨p, hp⟩ := exists_exp_one v.1
  obtain ⟨q, hq⟩ := exists_exp_one v.2
  have k1 : (exp (lmulCC v)).1 = exp (lmulC (0, v.1)) := Prod.fst_exp (lmulCC v)
  have k2 : (exp (lmulCC v)).2 = exp (lmulC (0, v.2)) := Prod.snd_exp (lmulCC v)
  refine ⟨(p, q), Prod.ext ?_ ?_⟩
  · rw [k1, ← hp]; rfl
  · rw [k2, ← hq]; rfl

end QOU.Eightfold.ButruilleNK.SU2
