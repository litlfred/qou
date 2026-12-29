import MathlibExt.CrossSeven
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Positivity

/-!
# The stabiliser of the 3-form of `R⁷` preserves the scalar product

Let `R` be a linearly ordered commutative ring and `A` a linear map of `R⁷` that preserves the
3-form `(x × y) · z`. Then `A` preserves the scalar product (`dot_map`) and the cross product
(`cross7_map`), and its determinant has square `1` (`det_sq`). For `R = ℝ` this is `G₂ ⊂ O(7)`.

The order is necessary: a scalar `c` with `c³ = 1` preserves the 3-form, and it multiplies the
scalar product by `c²`.

The proof uses the determinant of `v ↦ u × v + (z · v) z`. Its square is `(u · u)⁴ (u · z)⁴`
(`det_bump_sq`, over any commutative ring in which `u · u` is regular).

## References

* R. L. Bryant, *Metrics with exceptional holonomy*, §2, Theorem 1.
-/

namespace MathlibExt.CrossSeven

open scoped MatrixGroups

variable {R : Type*} [CommRing R]

/-- The adjoint of a linear map for the scalar product. -/
def adj7 (A : V7 R →ₗ[R] V7 R) : V7 R →ₗ[R] V7 R where
  toFun y i := A (Pi.single i 1) ⬝ᵥ y
  map_add' _ _ := funext fun _ => dotProduct_add _ _ _
  map_smul' _ _ := funext fun _ => dotProduct_smul _ _ _

theorem dot_adj7 (A : V7 R →ₗ[R] V7 R) (x y : V7 R) : x ⬝ᵥ adj7 A y = A x ⬝ᵥ y := by
  rw [LinearMap.pi_apply_eq_sum_univ A x, sum_dotProduct]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [smul_dotProduct, smul_eq_mul]
  change x i * (A (Pi.single i 1) ⬝ᵥ y) = _
  congr 3
  funext j
  simp [Pi.single_apply, eq_comm]

theorem det_adj7 (A : V7 R →ₗ[R] V7 R) : LinearMap.det (adj7 A) = LinearMap.det A := by
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix' A,
    ← (LinearMap.toMatrix' A).det_transpose]
  congr 1
  ext i j
  change LinearMap.toMatrix' (adj7 A) i j = LinearMap.toMatrix' A j i
  rw [LinearMap.toMatrix'_apply, LinearMap.toMatrix'_apply]
  have : ∀ k, (Pi.single k 1 : V7 R) = fun j' => if j' = k then 1 else 0 := fun k => by
    funext l; simp [Pi.single_apply]
  rw [← this j, ← this i]
  have h := dotProduct_single (A (Pi.single i 1)) 1 j
  rwa [mul_one] at h

/-- Sylvester's determinant identity for linear maps between `R⁷` and `R³`. -/
theorem det_sylvester (n : R) (F : V7 R →ₗ[R] (Fin 3 → R)) (G : (Fin 3 → R) →ₗ[R] V7 R) :
    LinearMap.det (n • LinearMap.id - G ∘ₗ F) =
      n ^ 4 * LinearMap.det (n • LinearMap.id - F ∘ₗ G) := by
  have h := congrArg (Polynomial.eval n) ((LinearMap.toMatrix' G).charpoly_mul_comm_of_le
    (LinearMap.toMatrix' F) (by simp))
  rw [Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X,
    (LinearMap.toMatrix' G * LinearMap.toMatrix' F).eval_charpoly,
    (LinearMap.toMatrix' F * LinearMap.toMatrix' G).eval_charpoly] at h
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix' (n • LinearMap.id - F ∘ₗ G)]
  have e (k : ℕ) (f : (Fin k → R) →ₗ[R] (Fin k → R)) :
      LinearMap.toMatrix' (n • LinearMap.id - f) = n • 1 - LinearMap.toMatrix' f := by
    rw [map_sub, map_smul, LinearMap.toMatrix'_id]
  rw [e, e, LinearMap.toMatrix'_comp, LinearMap.toMatrix'_comp]
  convert h using 3
  · ext i j; by_cases hij : i = j <;> simp [hij]
  · congr 2; ext i j; by_cases hij : i = j <;> simp [hij]

/-- The map `v ↦ u × v + (z · v) z`. -/
def bump (u z : V7 R) : V7 R →ₗ[R] V7 R where
  toFun v := cross7 u v + (z ⬝ᵥ v) • z
  map_add' v w := by simp only [map_add, dotProduct_add]; module
  map_smul' c v := by
    simp only [map_smul, dotProduct_smul, smul_eq_mul, RingHom.id_apply]; module

theorem bump_apply (u z v : V7 R) : bump u z v = cross7 u v + (z ⬝ᵥ v) • z := rfl

/-- Three scalar products. -/
def dots (a b c : V7 R) : V7 R →ₗ[R] (Fin 3 → R) where
  toFun v := ![a ⬝ᵥ v, b ⬝ᵥ v, c ⬝ᵥ v]
  map_add' v w := by ext i; fin_cases i <;> simp [dotProduct_add]
  map_smul' r v := by ext i; fin_cases i <;> simp [dotProduct_smul]

/-- A combination of three vectors. -/
def combs (a b c : V7 R) : (Fin 3 → R) →ₗ[R] V7 R where
  toFun t := t 0 • a + t 1 • b + t 2 • c
  map_add' v w := by simp only [Pi.add_apply]; module
  map_smul' r v := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; module

theorem adj7_bump (u z v : V7 R) : adj7 (bump u z) v = (z ⬝ᵥ v) • z - cross7 u v := by
  refine dotProduct_eq _ _ fun w => ?_
  rw [dotProduct_comm, dot_adj7, bump_apply, add_dotProduct, smul_dotProduct, sub_dotProduct,
    smul_dotProduct, form7_swap, smul_eq_mul, smul_eq_mul]
  ring

theorem adj7_comp_bump (u z : V7 R) : adj7 (bump u z) ∘ₗ bump u z =
    (u ⬝ᵥ u) • LinearMap.id -
      combs u (cross7 u z) z ∘ₗ dots u z (cross7 u z - (z ⬝ᵥ z) • z) := by
  refine LinearMap.ext fun v => ?_
  have h1 : z ⬝ᵥ cross7 u v = -(cross7 u z ⬝ᵥ v) := by rw [dotProduct_comm, form7_swap]
  change adj7 (bump u z) (bump u z v) = (u ⬝ᵥ u) • v - ((u ⬝ᵥ v) • u + (z ⬝ᵥ v) • cross7 u z +
    ((cross7 u z - (z ⬝ᵥ z) • z) ⬝ᵥ v) • z)
  rw [adj7_bump, bump_apply, map_add, map_smul, cross7_cross7, dotProduct_add, dotProduct_smul, h1,
    sub_dotProduct, smul_dotProduct, smul_eq_mul, smul_eq_mul]
  module

theorem det_bump_sq (u z : V7 R) :
    LinearMap.det (bump u z) ^ 2 = (u ⬝ᵥ u) ^ 4 * (u ⬝ᵥ z) ^ 4 := by
  have h1 : LinearMap.det (bump u z) ^ 2 = LinearMap.det (adj7 (bump u z) ∘ₗ bump u z) := by
    rw [LinearMap.det_comp, det_adj7, sq]
  have h2 : z ⬝ᵥ u = u ⬝ᵥ z := dotProduct_comm z u
  have h3 : cross7 u z ⬝ᵥ u = 0 := cross7_dot_left u z
  have h4 : u ⬝ᵥ cross7 u z = 0 := by rw [dotProduct_comm, h3]
  have h5 : cross7 u z ⬝ᵥ z = 0 := cross7_dot_right u z
  have h6 : z ⬝ᵥ cross7 u z = 0 := by rw [dotProduct_comm, h5]
  have h7 := cross7_dot_cross7 u z z
  rw [h1, adj7_comp_bump, det_sylvester]
  congr 1
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' _).det_fin_three]
  simp only [LinearMap.toMatrix'_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    LinearMap.comp_apply, LinearMap.id_apply]
  simp [dots, combs, sub_dotProduct, smul_dotProduct, h2, h3, h4, h5, h6, h7]
  ring

variable [LinearOrder R] [IsStrictOrderedRing R] {A : V7 R →ₗ[R] V7 R}
  (hA : ∀ u v w, cross7 (A u) (A v) ⬝ᵥ A w = cross7 u v ⬝ᵥ w)

theorem dot7_self_pos {x : V7 R} (h : x ≠ 0) : 0 < x ⬝ᵥ x :=
  lt_of_le_of_ne (Finset.sum_nonneg fun i _ => mul_self_nonneg (x i))
    fun h' => h (dotProduct_self_eq_zero.mp h'.symm)

include hA

theorem map_injective {x : V7 R} (h : A x = 0) : x = 0 := by
  by_contra hx
  have h1 : ∀ v, cross7 x v = 0 := fun v => by
    refine dotProduct_eq _ _ fun w => ?_
    rw [← hA, h, map_zero, LinearMap.zero_apply, zero_dotProduct, zero_dotProduct]
  have h2 : ∀ v, (x ⬝ᵥ v) • x = (x ⬝ᵥ x) • v := fun v => by
    rw [← sub_eq_zero, ← cross7_cross7, h1]
  have hpos := dot7_self_pos hx
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hx
  obtain ⟨j, hj⟩ : ∃ j : Fin 7, j ≠ i := exists_ne i
  have h3 := congrFun (h2 (Pi.single j 1)) i
  have h4 := congrFun (h2 (Pi.single j 1)) j
  simp only [Pi.smul_apply, dotProduct_single, mul_one, smul_eq_mul, Pi.single_eq_same,
    Pi.single_eq_of_ne hj.symm, mul_zero] at h3 h4
  rcases mul_eq_zero.mp h3 with h5 | h5
  · rw [h5, zero_mul] at h4; exact hpos.ne h4
  · exact hi h5

theorem det_mul_dot (x : V7 R) : |LinearMap.det A| * (A x ⬝ᵥ A x) = x ⬝ᵥ x := by
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  have hy : A x ≠ 0 := fun h => hx (map_injective hA h)
  have h1 : adj7 A ∘ₗ bump (A x) (A x) ∘ₗ A = bump x (adj7 A (A x)) := by
    refine LinearMap.ext fun v => dotProduct_eq _ _ fun w => ?_
    change adj7 A (bump (A x) (A x) (A v)) ⬝ᵥ w = _
    rw [dotProduct_comm, dot_adj7, dotProduct_comm, bump_apply, bump_apply, add_dotProduct,
      add_dotProduct, hA, smul_dotProduct, smul_dotProduct, dotProduct_comm (adj7 A (A x)) v,
      dotProduct_comm (adj7 A (A x)) w, dot_adj7, dot_adj7, dotProduct_comm (A x) (A v),
      dotProduct_comm (A x) (A w)]
  have h2 := congrArg (fun f => LinearMap.det f ^ 2) h1
  simp only [LinearMap.det_comp, det_adj7, mul_pow, det_bump_sq, dot_adj7] at h2
  have hp := dot7_self_pos hy
  have h3 : (|LinearMap.det A| * (A x ⬝ᵥ A x)) ^ 4 = (x ⬝ᵥ x) ^ 4 := by
    refine mul_right_cancel₀ (pow_ne_zero 4 hp.ne') ?_
    rw [mul_pow, show (4 : ℕ) = 2 * 2 from rfl, pow_mul |_|, sq_abs]
    linear_combination h2
  exact (pow_left_inj₀ (mul_nonneg (abs_nonneg _) hp.le) (dot7_self_pos hx).le (by simp)).mp h3

theorem abs_det : |LinearMap.det A| = 1 := by
  have h1 : |LinearMap.det A| • (adj7 A ∘ₗ A) = LinearMap.id := by
    refine LinearMap.ext fun v => dotProduct_eq _ _ fun w => ?_
    have h2 := det_mul_dot hA (v + w)
    have h3 := det_mul_dot hA v
    have h4 := det_mul_dot hA w
    simp only [map_add, add_dotProduct, dotProduct_add, dotProduct_comm (A w) (A v),
      dotProduct_comm w v] at h2
    change (|LinearMap.det A| • adj7 A (A v)) ⬝ᵥ w = v ⬝ᵥ w
    rw [smul_dotProduct, dotProduct_comm, dot_adj7, dotProduct_comm, smul_eq_mul]
    refine mul_left_cancel₀ (two_ne_zero (α := R)) ?_
    linear_combination h2 - h3 - h4
  have h2 := congrArg LinearMap.det h1
  rw [LinearMap.det_smul, LinearMap.det_comp, det_adj7, LinearMap.det_id, ← abs_mul_abs_self,
    ← pow_two, ← pow_add] at h2
  exact (pow_eq_one_iff_of_nonneg (abs_nonneg _) (by simp)).mp h2

/-- **The stabiliser of the 3-form preserves the scalar product.** -/
theorem dot_map (v w : V7 R) : A v ⬝ᵥ A w = v ⬝ᵥ w := by
  have h (x : V7 R) : A x ⬝ᵥ A x = x ⬝ᵥ x := by
    have := det_mul_dot hA x
    rwa [abs_det hA, one_mul] at this
  have h2 := h (v + w)
  simp only [map_add, add_dotProduct, dotProduct_add, dotProduct_comm (A w) (A v),
    dotProduct_comm w v, h v, h w] at h2
  refine mul_left_cancel₀ (two_ne_zero (α := R)) ?_
  linear_combination h2

theorem det_sq : LinearMap.det A ^ 2 = 1 := by rw [← sq_abs, abs_det hA, one_pow]

/-- A linear map that preserves the 3-form is invertible. -/
theorem exists_generalLinear : ∃ g : GL (Fin 7) R, ∀ v : V7 R, g.1.mulVec v = A v := by
  have h1 : IsUnit (LinearMap.toMatrix' A).det := by
    rw [LinearMap.det_toMatrix']
    exact (isUnit_pow_iff two_ne_zero).mp (det_sq hA ▸ isUnit_one)
  exact ⟨.mk'' _ h1, fun v => LinearMap.toMatrix'_mulVec A v⟩

/-- **The stabiliser of the 3-form preserves the cross product.** -/
theorem cross7_map (v w : V7 R) : cross7 (A v) (A w) = A (cross7 v w) := by
  have h1 := cross7_dot_cross7 (A v) (A w) (A w)
  have h2 := cross7_dot_cross7 v w w
  have h3 := hA v w (cross7 v w)
  have h4 := dot_map hA (cross7 v w) (cross7 v w)
  simp only [dot_map hA] at h1
  refine sub_eq_zero.mp (dotProduct_self_eq_zero.mp ?_)
  rw [sub_dotProduct, dotProduct_sub, dotProduct_sub, dotProduct_comm (A (cross7 v w))]
  linear_combination h1 - h2 - 2 * h3 + h4

end MathlibExt.CrossSeven
