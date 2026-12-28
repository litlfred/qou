import MathlibExt.CrossSeven

/-!
# The tensors on `R⁶` that the stabiliser of `e₀` preserves

Let `R` be a commutative ring in which `2` is regular. The automorphisms of the cross product of
`R⁷` that fix `e₀` act on `R⁶ = e₀^⊥`; for `R = ℝ` they are the group `SU(3)`. Three of them are
sufficient to find each invariant bilinear form: a change of four signs (`sgn7`), a quarter turn in
two planes with opposite orientations (`quarter7`) and a cyclic permutation of the three planes
(`cycle7`).

`bilin_eq`: a bilinear form that these three maps preserve is `a (v · w) + b ((e₀ × v) · w)` on
`R⁶`. `symm_bilin_eq`: it is `a (v · w)` if it is symmetric.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace MathlibExt.CrossSeven

variable {R : Type*} [CommRing R]

/-- A signed permutation of the coordinates, as a linear map. -/
def perm7 (σ : Fin 7 → Fin 7) (ε : Fin 7 → R) : V7 R →ₗ[R] V7 R where
  toFun y i := ε i * y (σ i)
  map_add' _ _ := funext fun _ => mul_add _ _ _
  map_smul' c y := funext fun i => mul_left_comm (ε i) c (y (σ i))

theorem perm7_apply (σ : Fin 7 → Fin 7) (ε : Fin 7 → R) (y : V7 R) (i : Fin 7) :
    perm7 σ ε y i = ε i * y (σ i) := rfl

/-- The diagonal map with signs `(1, 1, 1, -1, -1, -1, -1)`. -/
def sgn7 : V7 R →ₗ[R] V7 R := perm7 id ![1, 1, 1, -1, -1, -1, -1]

/-- The quarter turns `(y₁, y₂) ↦ (-y₂, y₁)` and `(y₃, y₄) ↦ (y₄, -y₃)`. -/
def quarter7 : V7 R →ₗ[R] V7 R := perm7 ![0, 2, 1, 4, 3, 5, 6] ![1, -1, 1, 1, -1, 1, 1]

/-- The cyclic permutation of the planes `(1, 2)`, `(3, 4)`, `(5, 6)`. -/
def cycle7 : V7 R →ₗ[R] V7 R := perm7 ![0, 5, 6, 1, 2, 3, 4] 1

theorem form7_sgn7 (u v w : V7 R) :
    cross7 (sgn7 u) (sgn7 v) ⬝ᵥ sgn7 w = cross7 u v ⬝ᵥ w := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6, sgn7,
    perm7_apply]
  simp
  ring

theorem form7_quarter7 (u v w : V7 R) :
    cross7 (quarter7 u) (quarter7 v) ⬝ᵥ quarter7 w = cross7 u v ⬝ᵥ w := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6, quarter7,
    perm7_apply]
  simp
  ring

theorem form7_cycle7 (u v w : V7 R) :
    cross7 (cycle7 u) (cycle7 v) ⬝ᵥ cycle7 w = cross7 u v ⬝ᵥ w := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6, cycle7,
    perm7_apply]
  simp
  ring

/-- The basis vectors. -/
abbrev b7 (i : Fin 7) : V7 R := Pi.single i 1

theorem perm7_b7 {σ : Fin 7 → Fin 7} (ε : Fin 7 → R) {i j : Fin 7} (h : ∀ k, σ k = i ↔ k = j) :
    perm7 σ ε (b7 i) = ε j • b7 j := by
  funext k
  rw [perm7_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hk : k = j
  · rw [(h k).mpr hk, hk, b7, b7, Pi.single_eq_same, Pi.single_eq_same]
  · rw [b7, b7, Pi.single_eq_of_ne hk, Pi.single_eq_of_ne (mt (h k).mp hk), mul_zero, mul_zero]

variable (h2 : IsRegular (2 : R)) {B : V7 R →ₗ[R] V7 R →ₗ[R] R}
  (hs : ∀ v w, B (sgn7 v) (sgn7 w) = B v w) (hq : ∀ v w, B (quarter7 v) (quarter7 w) = B v w)
  (hc : ∀ v w, B (cycle7 v) (cycle7 w) = B v w)

include h2 hs hq hc

/-- **The invariant bilinear forms on `R⁶`.** -/
theorem bilin_eq {v w : V7 R} (hv : v 0 = 0) (hw : w 0 = 0) :
    B v w = B (b7 1) (b7 1) * (v ⬝ᵥ w) + B (b7 1) (b7 2) * (cross7 (b7 0) v ⬝ᵥ w) := by
  have z {x : R} (h : -x = x) : x = 0 := h2.left (by linear_combination -h)
  have c {i j k l : Fin 7} (h1 : ∀ m, ![0, 5, 6, 1, 2, 3, 4] m = i ↔ m = j)
      (h3 : ∀ m, ![0, 5, 6, 1, 2, 3, 4] m = k ↔ m = l) :
      B (b7 i) (b7 k) = B (b7 j) (b7 l) := by
    rw [← hc, cycle7, perm7_b7 _ h1, perm7_b7 _ h3]; simp
  have s {i j : Fin 7} (h : (![1, 1, 1, -1, -1, -1, -1] : Fin 7 → R) i *
      (![1, 1, 1, -1, -1, -1, -1] : Fin 7 → R) j = -1) : B (b7 i) (b7 j) = 0 := by
    have h1 := hs (b7 i) (b7 j)
    rw [sgn7, perm7_b7 (σ := id) _ (i := i) (j := i) (fun _ => Iff.rfl),
      perm7_b7 (σ := id) _ (i := j) (j := j) (fun _ => Iff.rfl), map_smul, map_smul,
      LinearMap.smul_apply, smul_smul, mul_comm, h, neg_one_smul] at h1
    exact z h1
  have q1 : quarter7 (b7 1 : V7 R) = b7 2 := by
    rw [quarter7, perm7_b7 (j := 2) _ (by decide)]; simp
  have q2 : quarter7 (b7 2 : V7 R) = -b7 1 := by
    rw [quarter7, perm7_b7 (j := 1) _ (by decide)]; simp
  have m22 : B (b7 2) (b7 2) = B (b7 1) (b7 1) := by rw [← hq (b7 1), q1]
  have m21 : B (b7 2) (b7 1) = -B (b7 1) (b7 2) := by rw [← hq (b7 1), q1, q2, map_neg, neg_neg]
  have e (y : V7 R) (h : y 0 = 0) : y = y 1 • b7 1 + y 2 • b7 2 + y 3 • b7 3 + y 4 • b7 4 +
      y 5 • b7 5 + y 6 • b7 6 := by
    funext i; fin_cases i <;> simp [h]
  have d : cross7 (b7 0) v ⬝ᵥ w = v 1 * w 2 - v 2 * w 1 + (v 3 * w 4 - v 4 * w 3) +
      (v 5 * w 6 - v 6 * w 5) := by
    simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6]
    simp
    ring
  rw [d, dot7, hv]
  conv_lhs => rw [e v hv, e w hw]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
  rw [s (i := 1) (j := 3) (by simp), s (i := 1) (j := 4) (by simp), s (i := 1) (j := 5) (by simp),
    s (i := 1) (j := 6) (by simp), s (i := 2) (j := 3) (by simp), s (i := 2) (j := 4) (by simp),
    s (i := 2) (j := 5) (by simp), s (i := 2) (j := 6) (by simp), s (i := 3) (j := 1) (by simp),
    s (i := 4) (j := 1) (by simp), s (i := 5) (j := 1) (by simp), s (i := 6) (j := 1) (by simp),
    s (i := 3) (j := 2) (by simp), s (i := 4) (j := 2) (by simp), s (i := 5) (j := 2) (by simp),
    s (i := 6) (j := 2) (by simp)]
  have c33 := c (i := 1) (j := 3) (k := 1) (l := 3) (by decide) (by decide)
  have c34 := c (i := 1) (j := 3) (k := 2) (l := 4) (by decide) (by decide)
  have c43 := c (i := 2) (j := 4) (k := 1) (l := 3) (by decide) (by decide)
  have c44 := c (i := 2) (j := 4) (k := 2) (l := 4) (by decide) (by decide)
  have c55 := c (i := 3) (j := 5) (k := 3) (l := 5) (by decide) (by decide)
  have c56 := c (i := 3) (j := 5) (k := 4) (l := 6) (by decide) (by decide)
  have c65 := c (i := 4) (j := 6) (k := 3) (l := 5) (by decide) (by decide)
  have c66 := c (i := 4) (j := 6) (k := 4) (l := 6) (by decide) (by decide)
  have t {i j k l : Fin 7} (h1 : ∀ m, ![0, 5, 6, 1, 2, 3, 4] m = i ↔ m = j)
      (h3 : ∀ m, ![0, 5, 6, 1, 2, 3, 4] m = k ↔ m = l) (h : (![1, 1, 1, -1, -1, -1, -1] :
      Fin 7 → R) j * (![1, 1, 1, -1, -1, -1, -1] : Fin 7 → R) l = -1) :
      B (b7 i) (b7 k) = 0 := (c h1 h3).trans (s h)
  rw [t (i := 5) (j := 1) (k := 3) (l := 5) (by decide) (by decide) (by simp),
    t (i := 5) (j := 1) (k := 4) (l := 6) (by decide) (by decide) (by simp),
    t (i := 6) (j := 2) (k := 3) (l := 5) (by decide) (by decide) (by simp),
    t (i := 6) (j := 2) (k := 4) (l := 6) (by decide) (by decide) (by simp),
    t (i := 3) (j := 5) (k := 5) (l := 1) (by decide) (by decide) (by simp),
    t (i := 3) (j := 5) (k := 6) (l := 2) (by decide) (by decide) (by simp),
    t (i := 4) (j := 6) (k := 5) (l := 1) (by decide) (by decide) (by simp),
    t (i := 4) (j := 6) (k := 6) (l := 2) (by decide) (by decide) (by simp),
    ← c55, ← c56, ← c65, ← c66, ← c33, ← c34, ← c43, ← c44, m22, m21]
  ring

/-- **The invariant symmetric bilinear forms on `R⁶`** are the multiples of the scalar product. -/
theorem symm_bilin_eq (hB : ∀ v w, B v w = B w v) {v w : V7 R} (hv : v 0 = 0) (hw : w 0 = 0) :
    B v w = B (b7 1) (b7 1) * (v ⬝ᵥ w) := by
  have h1 := bilin_eq h2 hs hq hc (v := b7 2) (w := b7 1) (by simp) (by simp)
  have h3 : B (b7 1) (b7 2) = 0 := by
    refine h2.left ?_
    have h4 : cross7 (b7 0) (b7 2 : V7 R) ⬝ᵥ b7 1 = -1 := by
      rw [cross7_apply]; simp [crossFun]
    have h5 : (b7 2 : V7 R) ⬝ᵥ b7 1 = 0 := by simp
    rw [h4, h5, hB] at h1
    linear_combination h1
  rw [bilin_eq h2 hs hq hc hv hw, h3, zero_mul, add_zero]

end MathlibExt.CrossSeven
