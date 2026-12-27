import MathlibExt.CircleTraceBound
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Eigenspace.Zero
import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
import Mathlib.LinearAlgebra.Trace
import Mathlib.Topology.Algebra.Module.Determinant

set_option autoImplicit false

/-!
# The trace of a determinant-one unitary in dimension 3

`-3/2 ≤ Re tr U ≤ 3` and `|Re tr U| ≤ 3` for a unitary operator `U` of determinant `1` on a complex
inner product space of dimension 3. The eigenvalues `x`, `y`, `z` lie on the unit circle, because
`U` preserves the norm, and `x y z = 1`. So `z` is the conjugate of `x y`, and the lower bound is
the identity `CircleTraceBound.two_mul_re_trace_add_three`.

Archimedean step: T3 `re_trace_bounds`
-/

namespace QOU.Transcendental.Confinement.SU3TraceBound

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **`-3/2 ≤ Re tr U` and `|Re tr U| ≤ 3` on `SU(3)`.** The statement has no basis; the proof
takes one to write trace and determinant as the sum and product of the eigenvalues. -/
theorem re_trace_bounds (h3 : Module.finrank ℂ V = 3) (U : V →L[ℂ] V)
    (hU : U ∈ unitary (V →L[ℂ] V)) (hd : U.det = 1) :
    -(3 / 2) ≤ (LinearMap.trace ℂ V (U : V →ₗ[ℂ] V)).re ∧
      |(LinearMap.trace ℂ V (U : V →ₗ[ℂ] V)).re| ≤ 3 := by
  let f : V →ₗ[ℂ] V := U
  have hcard : f.charpoly.roots.card = 3 := by
    rw [Polynomial.splits_iff_card_roots.1 (IsAlgClosed.splits _), LinearMap.charpoly_natDegree, h3]
  let b := Module.finBasis ℂ V
  have htr : LinearMap.trace ℂ V f = f.charpoly.roots.sum := by
    rw [← LinearMap.charpoly_toMatrix f b, LinearMap.trace_eq_matrix_trace ℂ b]
    exact (LinearMap.toMatrix b b f).trace_eq_sum_roots_charpoly
  have hdet : f.charpoly.roots.prod = 1 := by
    rw [← LinearMap.charpoly_toMatrix f b, ← (LinearMap.toMatrix b b f).det_eq_prod_roots_charpoly,
      LinearMap.det_toMatrix b]
    exact hd
  have hnorm : ∀ x ∈ f.charpoly.roots, ‖x‖ = 1 := by
    intro x hx
    have hr := (Polynomial.mem_roots'.1 hx).2
    rw [Polynomial.IsRoot, LinearMap.eval_charpoly] at hr
    obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
      (LinearMap.bot_lt_ker_of_det_eq_zero hr).ne'
    have h : U v = x • v := by
      rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero, Module.algebraMap_end_apply] at hv
      exact hv.symm
    have h2 : ‖U v‖ = ‖v‖ := unitary.norm_map (⟨U, hU⟩ : unitary (V →L[ℂ] V)) v
    rw [h, norm_smul] at h2
    exact mul_right_cancel₀ (norm_ne_zero_iff.2 hv0) (by rw [h2, one_mul])
  obtain ⟨x, y, z, hxyz⟩ := Multiset.card_eq_three.1 hcard
  have hx1 : ‖x‖ = 1 := hnorm x (by simp [hxyz])
  have hy1 : ‖y‖ = 1 := hnorm y (by simp [hxyz])
  have hz1 : ‖z‖ = 1 := hnorm z (by simp [hxyz])
  have hp : x * y * z = 1 := by rw [hxyz] at hdet; simpa [mul_assoc] using hdet
  have hs : LinearMap.trace ℂ V f = x + y + z := by rw [htr, hxyz]; simp [add_assoc]
  change -(3 / 2) ≤ (LinearMap.trace ℂ V f).re ∧ |(LinearMap.trace ℂ V f).re| ≤ 3
  rw [hs]
  constructor
  · have hx : Complex.normSq x = 1 := by rw [Complex.normSq_eq_norm_sq, hx1, one_pow]
    have hy : Complex.normSq y = 1 := by rw [Complex.normSq_eq_norm_sq, hy1, one_pow]
    have hz : z = (starRingEnd ℂ) (x * y) := by
      have h1 : (starRingEnd ℂ) (x * y) * (x * y) = 1 := by
        rw [← Complex.normSq_eq_conj_mul_self, map_mul, hx, hy]; simp
      calc z = (starRingEnd ℂ) (x * y) * (x * y) * z := by rw [h1, one_mul]
        _ = (starRingEnd ℂ) (x * y) * (x * y * z) := by ring
        _ = _ := by rw [hp, mul_one]
    rw [Complex.normSq_apply] at hx hy
    have h := CircleTraceBound.neg_three_le_two_mul_re_trace hx hy
    rw [hz]
    simp only [Complex.add_re, Complex.conj_re, Complex.mul_re]
    linarith
  · refine (Complex.abs_re_le_norm _).trans ((norm_add₃_le).trans ?_)
    rw [hx1, hy1, hz1]; norm_num

end QOU.Transcendental.Confinement.SU3TraceBound
