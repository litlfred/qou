import MathlibExt.OrderedConeCocycle

/-!
# Faces of the cone on `n + 1` vectors

Over a linearly ordered commutative ring `K`, let `X₀, …, Xₙ` be vectors of a module `V` with a
volume form `ω`.

* The Cramer coordinate `i` vanishes on the cone over the face opposite to `Xᵢ` (`coord_face`).
* The degree is not zero on the cone of vectors with `ω X ≠ 0` (`deg_ne_zero`), so `ω X = 0`
  exactly when the degree vanishes at the first of them (`apply_eq_zero_iff`).
-/

set_option autoImplicit false

namespace MathlibExt.OrderedConeCocycle

variable {n : ℕ} {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {V : Type*} [AddCommGroup V] [Module K V]

/-- Each vector lies in the cone. -/
theorem vertex_mem_cone {ι : Type*} [Fintype ι] [DecidableEq ι] (X : ι → V) (i : ι) :
    X i ∈ cone (K := K) X :=
  ⟨1, one_pos, Pi.single i 1, fun j => by by_cases h : j = i <;> simp [Pi.single_apply, h], by
    rw [one_smul, Finset.sum_eq_single i] <;> simp +contextual⟩

omit [IsStrictOrderedRing K] in
/-- The cone over a face lies in the cone. -/
theorem cone_face_subset (X : Fin (n + 1) → V) (j : Fin (n + 1)) :
    cone (K := K) (X ∘ j.succAbove) ⊆ cone (K := K) X := by
  rintro y ⟨r, hr, c, hc, e⟩
  refine ⟨r, hr, Fin.insertNth j 0 c, fun i => ?_, ?_⟩
  · rcases Fin.eq_self_or_eq_succAbove j i with rfl | ⟨a, rfl⟩
    · simp
    · simpa using hc a
  · rw [Fin.sum_univ_succAbove _ j, e]
    simp

/-- On the cone over a face, the coordinate of the opposite vertex vanishes. -/
theorem coord_face (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) {X : Fin (n + 1) → V} {y : V} {j : Fin (n + 1)}
    (h : y ∈ cone (K := K) (X ∘ j.succAbove)) : coord ω X y j = 0 := by
  refine apply_eq_zero_of_mem_cone ω (W := X ∘ j.succAbove) fun i => ?_
  rcases Fin.eq_self_or_eq_succAbove j i with rfl | ⟨a, rfl⟩
  · rw [Function.update_self]; exact h
  · rw [Function.update_of_ne (Fin.succAbove_ne j a)]
    exact vertex_mem_cone (X ∘ j.succAbove) a

variable {ω : V [⋀^Fin (n + 1)]→ₗ[K] K}

omit [IsStrictOrderedRing K] in
/-- The degree of vectors of nonzero volume does not vanish on their cone. -/
theorem deg_ne_zero {X : Fin (n + 1) → V} (hD : ω X ≠ 0) {y : V} (h : y ∈ cone (K := K) X) :
    deg ω X y ≠ 0 := by
  rw [deg_of_mem h]
  rcases lt_or_gt_of_ne hD with h1 | h1
  · rw [sign_neg h1]; decide
  · rw [sign_pos h1]; decide

/-- The volume of the vectors vanishes exactly when their degree vanishes at the first of them. -/
theorem apply_eq_zero_iff (X : Fin (n + 1) → V) : ω X = 0 ↔ deg ω X (X 0) = 0 :=
  ⟨fun h => by rw [deg_of_apply_eq_zero h]; rfl,
    fun h => by_contra fun hD => deg_ne_zero hD (vertex_mem_cone X 0) h⟩

end MathlibExt.OrderedConeCocycle
