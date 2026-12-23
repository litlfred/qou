import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors

/-!
# `r` independent vectors of `R^r` have a regular determinant (McCoy)

Let `R` be any commutative ring.

* `exists_smul_det_ne_zero`: if `v₁, …, v_k ∈ R^ι` are linearly independent and `x ≠ 0`, some
  `k × k` minor `m` of `v` has `x m ≠ 0`.
* `det_mem_nonZeroDivisors`: for `r` independent vectors of `R^r` the determinant is not a zero
  divisor.
* `eq_zero_of_independent`: let `j : N → R^r` be linear and injective, let `v₁, …, v_r ∈ N` be
  independent and let `D : N → M` be linear with `D v_i = 0`. If regular elements of `R` act
  injectively on `M`, then `D = 0`.

The first is by induction on `k`. Take a minor `m` of `v₂, …, v_k` with `x m ≠ 0`. If `x` killed
all minors that add one row to it, expansion along that row would be the relation
`Σ ± x m_j v_j = 0`, in which `v₁` has the coefficient `x m ≠ 0`.
-/

set_option autoImplicit false

namespace MathlibExt.IndependentDet

variable {R : Type*} [CommRing R]

theorem exists_smul_det_ne_zero {ι : Type*} {x : R} (hx : x ≠ 0) :
    ∀ {k : ℕ} (v : Fin k → ι → R), LinearIndependent R v →
      ∃ f : Fin k → ι, x * Matrix.det (fun i j => v j (f i)) ≠ 0 := by
  intro k
  induction k with
  | zero => exact fun _ _ => ⟨Fin.elim0, by simpa using hx⟩
  | succ k ih =>
    intro v hv
    obtain ⟨f, hf⟩ := ih (v ∘ Fin.succ) (hv.comp _ (Fin.succ_injective k))
    by_contra hne
    push_neg at hne
    rw [Fintype.linearIndependent_iff] at hv
    refine hf ?_
    have h := hv (fun j => x * ((-1) ^ (j : ℕ) *
      Matrix.det (fun i l => v (j.succAbove l) (f i)))) ?_ 0
    · simpa using h
    · funext a
      have ha := hne (Fin.cons a f)
      rw [Matrix.det_succ_row_zero, Finset.mul_sum] at ha
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
      rw [← ha]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [Fin.cons_zero, Matrix.submatrix, Fin.cons_succ]
      show _ = x * ((-1) ^ (j : ℕ) * v j a * Matrix.det fun i l => v (j.succAbove l) (f i))
      ring

theorem det_mem_nonZeroDivisors {r : ℕ} (v : Fin r → Fin r → R) (hv : LinearIndependent R v) :
    Matrix.det (fun i j => v j i) ∈ nonZeroDivisors R := by
  rw [mem_nonZeroDivisors_iff_right]
  intro x hx
  by_contra hx0
  obtain ⟨f, hf⟩ := exists_smul_det_ne_zero hx0 v hv
  apply hf
  by_cases hi : Function.Injective f
  · let σ : Equiv.Perm (Fin r) := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hi)
    have h := Matrix.det_permute σ (fun i j => v j i)
    have h' : Matrix.det (fun i j => v j (f i)) =
        ((Equiv.Perm.sign σ : ℤ) : R) * Matrix.det (fun i j => v j i) := h
    rw [h', mul_left_comm, hx, mul_zero]
  · obtain ⟨a, b, hab, hne⟩ : ∃ a b, f a = f b ∧ a ≠ b := by
      simpa [Function.Injective] using hi
    rw [Matrix.det_zero_of_row_eq hne (by funext j; simp [hab]), mul_zero]

theorem eq_zero_of_independent {N M : Type*} [AddCommGroup N] [Module R N] [AddCommGroup M]
    [Module R M] (hM : ∀ a ∈ nonZeroDivisors R, ∀ m : M, a • m = 0 → m = 0) {r : ℕ}
    (j : N →ₗ[R] (Fin r → R)) (hj : Function.Injective j) (v : Fin r → N)
    (hv : LinearIndependent R v) (D : N →ₗ[R] M) (hD : ∀ i, D (v i) = 0) : D = 0 := by
  have hw : LinearIndependent R (fun i => j (v i)) := hv.map' j (LinearMap.ker_eq_bot.mpr hj)
  refine LinearMap.ext fun d => hM _ (det_mem_nonZeroDivisors _ hw) _ ?_
  let A : Matrix (Fin r) (Fin r) R := fun i l => j (v l) i
  have h : A.det • d = ∑ l, (A.adjugate.mulVec (j d)) l • v l := by
    apply hj
    rw [map_smul, map_sum]
    have h1 : A.mulVec (A.adjugate.mulVec (j d)) = A.det • j d := by
      rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]
    rw [← h1]
    funext i
    simp only [map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, A]
    exact Finset.sum_congr rfl fun l _ => mul_comm _ _
  show A.det • D d = 0
  rw [← map_smul, h, map_sum]
  exact Finset.sum_eq_zero fun l _ => by rw [map_smul, hD, smul_zero]

end MathlibExt.IndependentDet
