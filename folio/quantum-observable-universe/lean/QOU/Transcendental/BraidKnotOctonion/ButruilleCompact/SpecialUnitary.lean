import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Instances.Matrix

/-!
# The special unitary groups are compact

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleCompact`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.compactSpace_SU`
-/

namespace QOU.Eightfold.ButruilleNK

/-- **The special unitary groups are compact.** They are closed, and the entries of a unitary matrix
have absolute value at most `1`. -/
theorem compactSpace_SU (n : ℕ) : CompactSpace (SU n) := by
  refine isCompact_iff_compactSpace.mp ?_
  have hb : IsCompact (Set.univ.pi fun _ : Fin n => Set.univ.pi fun _ : Fin n =>
      Metric.closedBall (0 : ℂ) 1) :=
    isCompact_univ_pi fun _ => isCompact_univ_pi fun _ => isCompact_closedBall _ _
  have hu {R : Type} [Monoid R] [StarMul R] [TopologicalSpace R] [ContinuousMul R]
      [ContinuousStar R] [T2Space R] : IsClosed ((unitary R : Submonoid R) : Set R) :=
    (isClosed_eq (continuous_star.mul continuous_id) continuous_const).inter
      (isClosed_eq (continuous_id.mul continuous_star) continuous_const)
  have hc : IsClosed {A | A ∈ SU n} :=
    hu.inter (isClosed_eq continuous_id.matrix_det continuous_const)
  refine hb.of_isClosed_subset hc fun A hA i _ j _ => ?_
  have h1 := congrFun (congrFun hA.1.1 j) j
  have h2 : ∑ k, Complex.normSq (A k j) = 1 := by
    have h3 : ∑ k, star (A k j) * A k j = (1 : ℂ) := h1.trans (if_pos rfl)
    have h4 (k : Fin n) : star (A k j) * A k j = (Complex.normSq (A k j) : ℂ) := by
      rw [Complex.normSq_eq_conj_mul_self]; rfl
    simp only [h4] at h3
    exact_mod_cast h3
  have h5 : Complex.normSq (A i j) ≤ 1 := by
    rw [← h2]
    exact Finset.single_le_sum (f := fun k => Complex.normSq (A k j))
      (fun k _ => Complex.normSq_nonneg _) (Finset.mem_univ i)
  rw [mem_closedBall_zero_iff]
  rw [Complex.normSq_eq_norm_sq] at h5
  exact (sq_le_one_iff₀ (norm_nonneg _)).mp h5

end QOU.Eightfold.ButruilleNK
