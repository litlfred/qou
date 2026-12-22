import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Spectrum

/-!
# A positive semidefinite kernel is a sum of squares

Part of the proof of the Pimsner–Popa inequality; overview in
`QOU.Transcendental.MathlibExt.PimsnerPopa`.

Archimedean step: T3 `kernel_factor`
-/

namespace MathlibExt.PimsnerPopa

open Finset

/-- A real symmetric positive semidefinite kernel is a sum of squares: `Z p q = Σ_c B_c(p) B_c(q)`.
The `B_c` are the eigenvectors of the operator with kernel `Z`, scaled by the square roots of the
eigenvalues. -/
theorem kernel_factor {I : Type*} [Fintype I] [DecidableEq I] {Z : I → I → ℝ}
    (hsym : ∀ p q, Z q p = Z p q) (hpos : ∀ y : I → ℝ, 0 ≤ ∑ p, ∑ q, y p * y q * Z p q) :
    ∃ (m : ℕ) (B : Fin m → I → ℝ), ∀ p q, Z p q = ∑ c, B c p * B c q := by
  let T : EuclideanSpace ℝ I →ₗ[ℝ] EuclideanSpace ℝ I :=
    { toFun := fun y => WithLp.toLp 2 fun p => ∑ q, Z p q * y q
      map_add' := fun x y => by ext p; simp [mul_add, sum_add_distrib]
      map_smul' := fun r x => by
        ext p
        change ∑ q, Z p q * (r * x q) = r * ∑ q, Z p q * x q
        rw [mul_sum]
        exact sum_congr rfl fun q _ => by ring }
  have hT : ∀ x y : EuclideanSpace ℝ I, inner ℝ x (T y) = ∑ p, ∑ q, x p * y q * Z p q :=
    fun x y => by
      rw [PiLp.inner_apply]
      simp only [RCLike.inner_apply, conj_trivial]
      change ∑ p, (∑ q, Z p q * y q) * x p = _
      simp only [sum_mul]
      exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by ring
  have hs : T.IsSymmetric := fun x y => by
    rw [real_inner_comm, hT, hT, sum_comm]
    exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by rw [hsym p q]; ring
  let b := hs.eigenvectorBasis rfl
  let ev := hs.eigenvalues rfl
  have hb : ∀ c, T (b c) = ev c • b c := fun c => hs.apply_eigenvectorBasis rfl c
  have hev : ∀ c, 0 ≤ ev c := fun c => by
    have h := hpos (b c)
    rw [← hT, hb, inner_smul_right, real_inner_self_eq_norm_sq, b.orthonormal.1 c] at h
    simpa using h
  refine ⟨_, fun c p => √(ev c) * b c p, fun p q => ?_⟩
  have h1 : Z p q = inner ℝ (EuclideanSpace.single p (1 : ℝ)) (T (EuclideanSpace.single q 1)) := by
    rw [hT, Fintype.sum_eq_single p fun p' hp => ?_, Fintype.sum_eq_single q fun q' hq => ?_]
    · simp
    · simp [hq]
    · simp [hp]
  rw [h1, ← b.sum_inner_mul_inner]
  refine sum_congr rfl fun c _ => ?_
  rw [← hs, hb, inner_smul_left]
  simp only [EuclideanSpace.inner_single_left, EuclideanSpace.inner_single_right, conj_trivial,
    one_mul]
  linear_combination (-(b c p * b c q)) * Real.mul_self_sqrt (hev c)

end MathlibExt.PimsnerPopa
