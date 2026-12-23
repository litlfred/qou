import MathlibExt.OrderedConeCocycle

/-!
# Faces of the cone on `n + 1` vectors

Over a linearly ordered commutative ring, let `X₀, …, Xₙ` be vectors in `Kⁿ⁺¹`.

* The Cramer coordinate `i` of `y` is the determinant with `Xᵢ` replaced by `y` (`coord_eq_det`), so it
  vanishes on the cone over the face opposite to `Xᵢ` (`coord_face`).
* The degree is not zero on the cone of independent vectors (`deg_ne_zero`), so the vectors are
  dependent exactly when the degree vanishes at each of them (`det_eq_zero_iff`).
-/

set_option autoImplicit false

namespace MathlibExt.OrderedConeCocycle

variable {n : ℕ} {K : Type*} [CommRing K]

/-- The Cramer coordinate `i` is the determinant with the `i`-th vector replaced. -/
theorem coord_eq_det (X : Fin (n + 1) → Fin (n + 1) → K) (y : Fin (n + 1) → K) (i : Fin (n + 1)) :
    coord X y i = (Matrix.of (Function.update X i y)).det := by
  have h : Matrix.of (Function.update X i y) = (Matrix.of X).updateRow i y := by
    ext a b
    by_cases h : a = i
    · subst h; simp [Matrix.updateRow_self]
    · simp [h]
  rw [h, coord, ← Matrix.cramer_transpose_apply, Matrix.cramer_eq_adjugate_mulVec,
    ← Matrix.adjugate_transpose, Matrix.mulVec_transpose]

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- Each vector lies in the cone. -/
theorem vertex_mem_cone {ι V : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup V] [Module K V]
    (X : ι → V) (i : ι) : X i ∈ cone (K := K) X :=
  ⟨1, one_pos, Pi.single i 1, fun j => by by_cases h : j = i <;> simp [Pi.single_apply, h], by
    rw [one_smul, Finset.sum_eq_single i] <;> simp +contextual⟩

omit [IsStrictOrderedRing K] in
/-- The cone over a face lies in the cone. -/
theorem cone_face_subset {V : Type*} [AddCommGroup V] [Module K V] (X : Fin (n + 1) → V)
    (j : Fin (n + 1)) : cone (K := K) (X ∘ j.succAbove) ⊆ cone (K := K) X := by
  rintro y ⟨r, hr, c, hc, e⟩
  refine ⟨r, hr, Fin.insertNth j 0 c, fun i => ?_, ?_⟩
  · rcases Fin.eq_self_or_eq_succAbove j i with rfl | ⟨a, rfl⟩
    · simp
    · simpa using hc a
  · rw [Fin.sum_univ_succAbove _ j, e]
    simp

/-- On the cone over a face, the coordinate of the opposite vertex vanishes. -/
theorem coord_face {X : Fin (n + 2) → Fin (n + 2) → K} {y : Fin (n + 2) → K}
    {j : Fin (n + 2)} (h : y ∈ cone (K := K) (X ∘ j.succAbove)) : coord X y j = 0 := by
  rw [coord_eq_det]
  refine det_eq_zero_of_mem_cone (W := X ∘ j.succAbove) fun i => ?_
  rcases Fin.eq_self_or_eq_succAbove j i with rfl | ⟨a, rfl⟩
  · rw [Function.update_self]; exact h
  · rw [Function.update_of_ne (Fin.succAbove_ne j a)]
    exact vertex_mem_cone (X ∘ j.succAbove) a

omit [IsStrictOrderedRing K] in
/-- The degree of independent vectors does not vanish on their cone. -/
theorem deg_ne_zero {X : Fin (n + 1) → Fin (n + 1) → K} (hD : (Matrix.of X).det ≠ 0)
    {y : Fin (n + 1) → K} (h : y ∈ cone (K := K) X) : deg X y ≠ 0 := by
  rw [deg_of_mem h]
  rcases lt_or_gt_of_ne hD with h1 | h1
  · rw [sign_neg h1]; decide
  · rw [sign_pos h1]; decide

/-- The vectors are dependent exactly when their degree vanishes at the first of them. -/
theorem det_eq_zero_iff (X : Fin (n + 1) → Fin (n + 1) → K) :
    (Matrix.of X).det = 0 ↔ deg X (X 0) = 0 :=
  ⟨fun h => by rw [deg_of_det_eq_zero h]; rfl,
    fun h => by_contra fun hD => deg_ne_zero hD (vertex_mem_cone X 0) h⟩

end MathlibExt.OrderedConeCocycle
