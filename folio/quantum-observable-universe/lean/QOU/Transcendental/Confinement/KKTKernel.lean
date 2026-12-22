import QOU.Confinement.KKTEntry
import Mathlib.Data.Real.StarOrdered
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Spectrum
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The linearised optimality system of a semidefinite program has no kernel

At an optimal pair `(X, Z)` the complementarity equation `X Z + Z X = 0` and strict
complementarity (`X + Z` positive definite) put `X` and `Z` in one eigenframe (`exists_frame`).
In that frame the linearised equation is solved entry by entry (`kkt_diagonal`), and transporting
back gives `kkt_kernel`: a direction `(D, E)` with `tr (D E) = 0` satisfies `D Z = 0` and `E X = 0`.
Primal and dual non-degeneracy then make it zero, which is used in
`QOU.Transcendental.Confinement.StabilityIndexAnalytic`.
-/

namespace QOU.Confinement

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

section Diagonal

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The kernel of the linearised complementarity equation, in the common eigenframe.** A
symmetric direction pair `(D, E)` with `tr (D E) = 0` that solves the linearised equation satisfies
`D Z = 0` and `E X = 0`. -/
theorem kkt_diagonal {x z : n → R} (hx : ∀ i, 0 ≤ x i) (hz : ∀ i, 0 ≤ z i)
    (hs : ∀ i, 0 < x i + z i) {D E : Matrix n n R} (hD : Dᵀ = D)
    (h : diagonal x * E + D * diagonal z + E * diagonal x + diagonal z * D = 0)
    (ht : (D * E).trace = 0) : D * diagonal z = 0 ∧ E * diagonal x = 0 := by
  have he : ∀ i j, (x i + x j) * E i j + (z i + z j) * D i j = 0 := fun i j => by
    have := congrFun (congrFun h i) j
    simp only [add_apply, diagonal_mul, mul_diagonal, zero_apply] at this
    linear_combination this
  have hk := fun i j => kkt_entry (hx i) (hz i) (hx j) (hz j) (hs i) (hs j) (he i j)
  have hsum : ∑ i, ∑ j, D i j * E i j = 0 := by
    rw [← ht, trace, Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [diag_apply, mul_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [show D i j = D j i from congrFun (congrFun hD j) i]
  have h0 : ∀ i j, D i j * E i j = 0 := by
    have h1 := (Finset.sum_eq_zero_iff_of_nonpos
      (fun i _ => Finset.sum_nonpos fun j _ => (hk i j).1)).1 hsum
    intro i j
    exact (Finset.sum_eq_zero_iff_of_nonpos (fun j _ => (hk i j).1)).1 (h1 i (Finset.mem_univ i))
      j (Finset.mem_univ j)
  constructor <;> ext i j
  · rw [mul_diagonal]; exact ((hk i j).2 (h0 i j)).1
  · rw [mul_diagonal]; exact ((hk i j).2 (h0 i j)).2

end Diagonal

/-- **Common eigenframe.** If `X Z + Z X = 0` and `X + Z` is positive definite, then `X` and `Z` are
diagonal in one orthogonal frame, with non-negative eigenvalues whose products vanish. -/
theorem exists_frame {X Z : Matrix n n ℝ} (hX : X.IsHermitian) (hZ : Z.IsHermitian)
    (h : X * Z + Z * X = 0) (hs : (X + Z).PosDef) :
    ∃ (U : Matrix n n ℝ) (x z : n → ℝ), Uᵀ * U = 1 ∧ U * Uᵀ = 1 ∧
      (∀ i, 0 ≤ x i) ∧ (∀ i, 0 ≤ z i) ∧ (∀ i, 0 < x i + z i) ∧ (∀ i, x i * z i = 0) ∧
      X = U * diagonal x * Uᵀ ∧ Z = U * diagonal z * Uᵀ := by
  have hM : (X - Z).IsHermitian := hX.sub hZ
  let U : Matrix n n ℝ := hM.eigenvectorUnitary
  let m := hM.eigenvalues
  have hU1 : Uᵀ * U = 1 := by
    have := (mem_unitaryGroup_iff').1 hM.eigenvectorUnitary.2
    rwa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
  have hU2 : U * Uᵀ = 1 := by
    have := (mem_unitaryGroup_iff).1 hM.eigenvectorUnitary.2
    rwa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
  have hMd : X - Z = U * diagonal m * Uᵀ := by
    have := hM.spectral_theorem
    rw [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
    exact this
  have hSpd : (Uᵀ * (X + Z) * U).PosDef := by
    have := hs.conjTranspose_mul_mul_same (B := U) (mulVec_injective_of_isUnit
      (isUnit_of_left_inverse hU1))
    rwa [conjTranspose_eq_transpose_of_trivial] at this
  obtain ⟨S, hS⟩ : ∃ S, S = Uᵀ * (X + Z) * U := ⟨_, rfl⟩
  rw [← hS] at hSpd
  have hMd' : Uᵀ * (X - Z) * U = diagonal m := by
    rw [hMd]
    calc _ = (Uᵀ * U) * diagonal m * (Uᵀ * U) := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hU1, Matrix.one_mul, Matrix.mul_one]
  have hsq : S * S = diagonal m * diagonal m := by
    rw [← hMd', hS]
    calc _ = Uᵀ * (X + Z) * (U * Uᵀ) * (X + Z) * U := by simp only [Matrix.mul_assoc]
      _ = Uᵀ * ((X + Z) * (X + Z)) * U := by rw [hU2, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = Uᵀ * ((X - Z) * (X - Z)) * U := by
        congr 2
        have : (X + Z) * (X + Z) = (X - Z) * (X - Z) + (2 : ℕ) • (X * Z + Z * X) := by noncomm_ring
        rw [this, h, smul_zero, add_zero]
      _ = Uᵀ * (X - Z) * (U * Uᵀ) * (X - Z) * U := by
        rw [hU2, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = _ := by simp only [Matrix.mul_assoc]
  let a : n → ℝ := fun i => |m i|
  have haa : diagonal a * diagonal a = diagonal m * diagonal m := by
    simp [a, diagonal_mul_diagonal]
  have hcomm : S * diagonal a = diagonal a * S := by
    ext i j
    rw [mul_diagonal, diagonal_mul]
    have h1 : S * (diagonal m * diagonal m) = (diagonal m * diagonal m) * S := by
      rw [← hsq, Matrix.mul_assoc]
    have h2 := congrFun (congrFun h1 i) j
    rw [diagonal_mul_diagonal, mul_diagonal, diagonal_mul] at h2
    by_cases h0 : S i j = 0
    · simp [h0]
    · have : m i * m i = m j * m j := by
        apply mul_right_cancel₀ h0; linarith
      have : |m i| = |m j| := by
        rcases mul_self_eq_mul_self_iff.1 this with h | h <;> simp [h]
      simp [a, this, mul_comm]
  have hSa : S = diagonal a := by
    have hpd : (S + diagonal a).PosDef :=
      hSpd.add_posSemidef (PosSemidef.diagonal fun i => abs_nonneg (m i))
    have h0 : (S - diagonal a) * (S + diagonal a) = 0 := by
      rw [Matrix.sub_mul, Matrix.mul_add, Matrix.mul_add, hsq, haa, hcomm]; abel
    have := hpd.isUnit.mul_left_eq_zero.1 h0
    exact sub_eq_zero.1 this
  have ha : ∀ i, 0 < a i := by
    rw [hSa] at hSpd
    exact posDef_diagonal_iff.1 hSpd
  have back : ∀ Y : Matrix n n ℝ, Y = U * (Uᵀ * Y * U) * Uᵀ := fun Y => by
    calc Y = (U * Uᵀ) * Y * (U * Uᵀ) := by rw [hU2, Matrix.one_mul, Matrix.mul_one]
      _ = _ := by simp only [Matrix.mul_assoc]
  have hXd : Uᵀ * X * U = diagonal fun i => (a i + m i) / 2 := by
    have : X = (2⁻¹ : ℝ) • ((X + Z) + (X - Z)) := by
      ext i j; simp; ring
    rw [this, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul, ← hS, hSa, hMd',
      diagonal_add, ← diagonal_smul]
    congr 1; funext i; simp; ring
  have hZd : Uᵀ * Z * U = diagonal fun i => (a i - m i) / 2 := by
    have : Z = (2⁻¹ : ℝ) • ((X + Z) - (X - Z)) := by
      ext i j; simp; ring
    rw [this, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_sub, Matrix.sub_mul, ← hS, hSa, hMd',
      diagonal_sub, ← diagonal_smul]
    congr 1; funext i; simp; ring
  refine ⟨U, _, _, hU1, hU2, fun i => ?_, fun i => ?_, fun i => ?_, fun i => ?_,
    hXd ▸ back X, hZd ▸ back Z⟩
  · have := neg_abs_le (m i); simp only [a]; linarith
  · have := le_abs_self (m i); simp only [a]; linarith
  · have := ha i; linarith
  · have : a i * a i = m i * m i := abs_mul_abs_self _
    linear_combination this / 4

/-- **The linearised optimality system has no kernel.** For symmetric `D` with `tr (D E) = 0`, the
linearised complementarity equation gives `D Z = 0` and `E X = 0`. -/
theorem kkt_kernel {X Z D E : Matrix n n ℝ} (hX : X.IsHermitian) (hZ : Z.IsHermitian)
    (h : X * Z + Z * X = 0) (hs : (X + Z).PosDef) (hD : Dᵀ = D)
    (hL : X * E + D * Z + E * X + Z * D = 0) (ht : (D * E).trace = 0) :
    D * Z = 0 ∧ E * X = 0 := by
  obtain ⟨U, x, z, hU1, hU2, hx, hz, hxz, -, hXe, hZe⟩ := exists_frame hX hZ h hs
  have c : ∀ A B : Matrix n n ℝ, Uᵀ * (A * B) * U = (Uᵀ * A * U) * (Uᵀ * B * U) := fun A B => by
    calc _ = Uᵀ * A * 1 * B * U := by simp only [Matrix.mul_assoc, Matrix.mul_one]
      _ = _ := by rw [← hU2]; simp only [Matrix.mul_assoc]
  have cX : Uᵀ * X * U = diagonal x := by
    calc _ = (Uᵀ * U) * diagonal x * (Uᵀ * U) := by rw [hXe]; simp only [Matrix.mul_assoc]
      _ = _ := by rw [hU1, Matrix.one_mul, Matrix.mul_one]
  have cZ : Uᵀ * Z * U = diagonal z := by
    calc _ = (Uᵀ * U) * diagonal z * (Uᵀ * U) := by rw [hZe]; simp only [Matrix.mul_assoc]
      _ = _ := by rw [hU1, Matrix.one_mul, Matrix.mul_one]
  have inj : ∀ A : Matrix n n ℝ, Uᵀ * A * U = 0 → A = 0 := fun A hA => by
    calc A = (U * Uᵀ) * A * (U * Uᵀ) := by rw [hU2, Matrix.one_mul, Matrix.mul_one]
      _ = U * (Uᵀ * A * U) * Uᵀ := by simp only [Matrix.mul_assoc]
      _ = 0 := by rw [hA, Matrix.mul_zero, Matrix.zero_mul]
  have key := kkt_diagonal hx hz hxz (D := Uᵀ * D * U) (E := Uᵀ * E * U)
    (by rw [transpose_mul, transpose_mul, transpose_transpose, hD, Matrix.mul_assoc])
    (by
      have := congrArg (fun A => Uᵀ * A * U) hL
      simpa only [Matrix.mul_add, Matrix.add_mul, c, cX, cZ, Matrix.mul_zero, Matrix.zero_mul] using this)
    (by rw [← c, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, hU2, Matrix.mul_one, ht])
  exact ⟨inj _ (by rw [c, cZ]; exact key.1), inj _ (by rw [c, cX]; exact key.2)⟩

end QOU.Confinement
