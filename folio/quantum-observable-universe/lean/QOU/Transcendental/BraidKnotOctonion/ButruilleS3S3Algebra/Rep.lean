import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.QdotC

/-!
# The exponential of a vector of `ℝ³` in the unit quaternions

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.exists_exp_one`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open NormedSpace

/-- **The exponential of a vector is a unit quaternion.** -/
theorem exists_exp_one (v : Fin 3 → ℝ) : ∃ p, rep1 p = exp ℝ (lmulC (0, v)) := by
  let S : Subalgebra ℝ EndQ :=
    { carrier := Set.range lmulC
      mul_mem' := by
        rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
        exact ⟨lmul x y, ContinuousLinearMap.ext (lmul_lmul x y)⟩
      add_mem' := by
        rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
        exact ⟨x + y, map_add _ _ _⟩
      algebraMap_mem' := fun r => ⟨r • (1, 0), by
        rw [map_smul, Algebra.algebraMap_eq_smul_one]
        congr 1
        exact ContinuousLinearMap.ext lmul_one⟩ }
  obtain ⟨x, hx⟩ : exp ℝ (lmulC (0, v)) ∈ S := MathlibExt.exp_mem_subalgebra S ⟨_, rfl⟩
  have ev : IsBoundedLinearMap ℝ fun A : EndQ => A (1, 0) :=
    (ContinuousLinearMap.apply ℝ Quat ((1, 0) : Quat)).isBoundedLinearMap
  have h := MathlibExt.exp_invariant (F := fun A : EndQ => qdotC (A (1, 0)) (A (1, 0)))
    (a := lmulC (0, v)) (fun A => (qdotC.hasFDerivAt.comp A ev.hasFDerivAt).clm_apply
      ev.hasFDerivAt) fun A => by
      have k := lmul_skew v (A (1, 0)) (A (1, 0))
      rw [add_comm] at k
      exact k
  obtain ⟨p, hp⟩ := exists_quat (x := x) (by
    have e : exp ℝ (lmulC (0, v)) (1, 0) = x := by rw [← hx]; exact lmul_apply_one x
    have h' : qdot (exp ℝ (lmulC (0, v)) (1, 0)) (exp ℝ (lmulC (0, v)) (1, 0)) =
      qdot (1, 0) (1, 0) := h
    rw [e] at h'
    refine h'.trans ?_
    change qdot (1, 0) (1, 0) = 1
    simp [qdot])
  exact ⟨p, by rw [← hx, ← hp]; rfl⟩

end QOU.Eightfold.ButruilleNK.SU2
