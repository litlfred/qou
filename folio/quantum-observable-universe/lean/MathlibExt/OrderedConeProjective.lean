import MathlibExt.OrderedConeCocycle

/-!
# The degree is invariant under orientation-preserving projective maps

Over any linearly ordered commutative ring, a matrix `A` with `det A > 0`, followed by positive
rescalings of the vectors and of the point, does not change the degree `deg X y`
(`deg_smul_vecMul`). No division is used: `adj A` inverts `A` up to the positive scalar `det A`.
-/

set_option autoImplicit false

namespace MathlibExt.OrderedConeCocycle

variable {n : ℕ} {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem cone_smul_iff {ι : Type*} [Fintype ι] [DecidableEq ι] {V : Type*} [AddCommGroup V]
    [Module K V] (X : ι → V) {r : ι → K} (hr : ∀ i, 0 < r i) {s : K} (hs : 0 < s) {y : V} :
    s • y ∈ cone (K := K) (fun i => r i • X i) ↔ y ∈ cone (K := K) X := by
  constructor
  · rintro ⟨t, ht, c, hc, h⟩
    refine ⟨t * s, mul_pos ht hs, fun i => c i * r i, fun i => mul_nonneg (hc i) (hr i).le, ?_⟩
    simp only [MulAction.mul_smul]
    exact h
  · rintro ⟨t, ht, c, hc, h⟩
    refine ⟨t * ∏ j, r j, mul_pos ht (Finset.prod_pos fun j _ => hr j),
      fun i => s * (c i * ∏ j ∈ Finset.univ.erase i, r j), fun i => mul_nonneg hs.le
        (mul_nonneg (hc i) (Finset.prod_nonneg fun j _ => (hr j).le)), ?_⟩
    have e : ∀ i, (s * (c i * ∏ j ∈ Finset.univ.erase i, r j)) • r i • X i =
        (s * ∏ j, r j) • c i • X i := fun i => by
      rw [smul_smul, smul_smul, ← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
      congr 1; ring
    rw [Finset.sum_congr rfl fun i _ => e i, ← Finset.smul_sum, ← h, smul_smul, smul_smul]
    congr 1; ring

omit [IsStrictOrderedRing K] in
theorem cone_vecMul {X : Fin (n + 1) → Fin (n + 1) → K} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) K)
    {y : Fin (n + 1) → K} (h : y ∈ cone (K := K) X) :
    Matrix.vecMul y A ∈ cone (K := K) fun i => Matrix.vecMul (X i) A := by
  obtain ⟨t, ht, c, hc, h⟩ := h
  refine ⟨t, ht, c, hc, ?_⟩
  rw [← Matrix.smul_vecMul, h, Matrix.sum_vecMul]
  exact Finset.sum_congr rfl fun i _ => Matrix.smul_vecMul _ _ _

/-- **Orientation-preserving projective maps preserve the degree.** -/
theorem deg_smul_vecMul (X : Fin (n + 1) → Fin (n + 1) → K) (y : Fin (n + 1) → K)
    {A : Matrix (Fin (n + 1)) (Fin (n + 1)) K} (hA : 0 < A.det) {r : Fin (n + 1) → K}
    (hr : ∀ i, 0 < r i) {s : K} (hs : 0 < s) :
    deg (fun i => r i • Matrix.vecMul (X i) A) (s • Matrix.vecMul y A) = deg X y := by
  have hc : s • Matrix.vecMul y A ∈ cone (K := K) (fun i => r i • Matrix.vecMul (X i) A) ↔
      y ∈ cone (K := K) X := by
    rw [cone_smul_iff _ hr hs]
    refine ⟨fun h => ?_, cone_vecMul A⟩
    have h1 := cone_vecMul A.adjugate h
    simp only [Matrix.vecMul_vecMul, Matrix.mul_adjugate, Matrix.vecMul_smul, Matrix.vecMul_one] at h1
    exact (cone_smul_iff X (fun _ => hA) hA).1 h1
  have hd : (Matrix.of fun i => r i • Matrix.vecMul (X i) A).det =
      (∏ i, r i) * (Matrix.of X).det * A.det := by
    have : (Matrix.of fun i => r i • Matrix.vecMul (X i) A) =
        Matrix.diagonal r * (Matrix.of X * A) := by
      ext i j
      rw [Matrix.diagonal_mul, Matrix.mul_apply]; rfl
    rw [this, Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal, mul_assoc]
  by_cases h : y ∈ cone (K := K) X
  · rw [deg_of_mem h, deg_of_mem (hc.2 h), hd, sign_mul, sign_mul, sign_pos hA,
      sign_pos (Finset.prod_pos fun i _ => hr i), one_mul, mul_one]
  · rw [deg_of_notMem h, deg_of_notMem (hc.not.2 h)]

end MathlibExt.OrderedConeCocycle
