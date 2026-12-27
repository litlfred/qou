import MathlibExt.ThreeSymmetricLedgerObataUnique

/-!
# Left-invariant nearly Kähler structures on `S³ × S³`

Butruille's Proposition 2.5: on `S³ × S³` every nearly Kähler structure that `SU(2) × SU(2)`
preserves is the standard one. In the tangent space this is a statement on the Lie algebra
`𝔤 ⊕ 𝔤` with `𝔤 = 𝔰𝔲(2)`, which here is `So3 R`, the cross product Lie algebra of a commutative
ring `R` in which `2` and `3` are invertible.

* `dKahler_move`, `nijenhuis_eq`: the exterior derivative of the Kähler form `ω` has type
  `(3, 0) + (0, 3)`, and it is a multiple of the Nijenhuis tensor.
* `So3.trace_inverse`: the inverse of `ω` has trace zero against every inner derivation, because
  the trace of a product of a map with `J` changes sign. So `ω` pairs the two copies of `𝔤`
  with each other.
* `So3.scalar_of_nijenhuis`: the Nijenhuis equation on one copy is a quadratic equation for a
  symmetric map. Its trace and the Cayley–Hamilton theorem show that the map is `1` or `-1`.
* `So3.blocks_unique`: the four blocks of the complex structure.
* `So3.prod_nearlyKahler_unique`: the result. The structure is the standard one up to a scale, a
  sign and an automorphism of `𝔤`.

The metric need not be positive, and the structure is not assumed to be strict. Butruille
diagonalises a symmetric matrix over the real numbers. This proof uses only polynomial identities.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Proposition 2.5.
-/

namespace MathlibExt.ThreeSymmetric

/-! ## The equations for the Kähler form -/

section KahlerForm

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {b Λ : M →ₗ[R] M →ₗ[R] M} {g : LinearMap.BilinForm R M} {K : M →ₗ[R] M}

/-- The form `ω ([X, Y], Z) + ω ([Y, Z], X) + ω ([Z, X], Y)` with `ω (X, Y) = g (K X, Y)`: the
exterior derivative of the Kähler form, up to a sign. -/
def dKahler (b : M →ₗ[R] M →ₗ[R] M) (g : LinearMap.BilinForm R M) (K : M →ₗ[R] M)
    (X Y Z : M) : R :=
  g (K (b X Y)) Z + g (K (b Y Z)) X + g (K (b Z X)) Y

variable (hsymm : ∀ X Y, g X Y = g Y X) (hskew : ∀ X Y, g (K X) Y = -g X (K Y))
  (hΛ : IsLeviCivita g b Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X))
include hsymm hskew hΛ hnk

/-- The derivative of the Kähler form is `-3 g ((∇_X K) Y, Z)`. -/
theorem dKahler_eq (X Y Z : M) :
    dKahler b g K X Y Z = -(3 * g (Λ X (K Y) - K (Λ X Y)) Z) := by
  have h1 : ∀ X Y, Λ X (K Y) - K (Λ X Y) = -(Λ Y (K X) - K (Λ Y X)) := fun X Y => by
    have h := hnk (X + Y)
    simp only [map_add, LinearMap.add_apply, hnk] at h
    rw [← sub_eq_zero] at h ⊢
    rw [← h]; abel
  have h2 : ∀ X Y Z, g (Λ X (K Y) - K (Λ X Y)) Z = g (K (Λ X Z)) Y - g (K (Λ X Y)) Z :=
    fun X Y Z => by
      rw [map_sub, LinearMap.sub_apply, hskew (Λ X Z), hsymm _ (K Y)]
      linear_combination hΛ.metric X (K Y) Z
  have h3 := congrArg (fun W => g W X) (h1 Y Z)
  have h4 := congrArg (fun W => g W Y) (h1 Z X)
  have h5 := congrArg (fun W => g W Z) (h1 X Y)
  simp only [map_neg, LinearMap.neg_apply, h2] at h3 h4 h5
  rw [h2, dKahler, ← hΛ.torsionFree X Y, ← hΛ.torsionFree Y Z, ← hΛ.torsionFree Z X]
  simp only [map_sub, LinearMap.sub_apply]
  linear_combination h5 - h4

omit hsymm hskew hΛ hnk in
theorem dKahler_cycle (X Y Z : M) : dKahler b g K X Y Z = dKahler b g K Y Z X := by
  simp only [dKahler]; ring

variable (hK : ∀ X, K (K X) = -((3 : R) • X))
include hK

theorem dKahler_move_right (X Y Z : M) :
    dKahler b g K X (K Y) Z = dKahler b g K X Y (K Z) := by
  rw [dKahler_eq hsymm hskew hΛ hnk, dKahler_eq hsymm hskew hΛ hnk]
  have h := hskew (Λ X (K Y) - K (Λ X Y)) Z
  simp only [map_sub, hK, LinearMap.sub_apply, map_neg, LinearMap.neg_apply, map_smul,
    LinearMap.smul_apply, smul_eq_mul] at h ⊢
  linear_combination 3 * h

theorem dKahler_move (X Y Z : M) : dKahler b g K (K X) Y Z = dKahler b g K X (K Y) Z := by
  rw [dKahler_cycle (K X), ← dKahler_move_right hsymm hskew hΛ hnk hK, ← dKahler_cycle X,
    ← dKahler_move_right hsymm hskew hΛ hnk hK]

/-- The Nijenhuis tensor of a nearly Kähler structure is the derivative of the Kähler form. -/
theorem nijenhuis_eq (X Y Z : M) :
    g (K (b (K X) (K Y) - K (b (K X) Y) - K (b X (K Y)) - (3 : R) • b X Y)) Z =
      -(4 * dKahler b g K X Y Z) := by
  have h1 : ∀ X Y, Λ X (K Y) - K (Λ X Y) = -(Λ Y (K X) - K (Λ Y X)) := fun X Y => by
    have h := hnk (X + Y)
    simp only [map_add, LinearMap.add_apply, hnk] at h
    rw [← sub_eq_zero] at h ⊢
    rw [← h]; abel
  have h2 := h1 (K X) Y
  have h3 := h1 X (K Y)
  have h4 := congrArg K (h1 X Y)
  have h5 : b (K X) (K Y) - K (b (K X) Y) - K (b X (K Y)) - (3 : R) • b X Y =
      -((4 : R) • K (Λ X (K Y) - K (Λ X Y))) := by
    simp only [← hΛ.torsionFree, map_sub, map_neg, map_smul, hK] at h2 h3 h4 ⊢
    linear_combination (norm := module) h2 - h3 + (2 : R) • h4
  rw [h5, dKahler_eq hsymm hskew hΛ hnk, map_neg, map_smul, hK]
  simp only [map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, smul_eq_mul]

end KahlerForm

/-! ## Linear maps of `𝔰𝔲(2)` -/

namespace So3

variable {R : Type*} [CommRing R]

/-- The entries of a map: `φ x = x₀ φ e₀ + x₁ φ e₁ + x₂ φ e₂`. -/
theorem map_apply (φ : So3 R →ₗ[R] So3 R) (x : So3 R) (i : Fin 3) :
    φ x i = x 0 * φ (e R 0) i + x 1 * φ (e R 1) i + x 2 * φ (e R 2) i := by
  conv_lhs => rw [eq_sum x]
  simp only [map_add, map_smul, add_apply, smul_apply]

/-- The determinant of a map. -/
def det (φ : So3 R →ₗ[R] So3 R) : R := dot R ⁅φ (e R 0), φ (e R 1)⁆ (φ (e R 2))

/-- The trace of a map. -/
def tr (φ : So3 R →ₗ[R] So3 R) : R := φ (e R 0) 0 + φ (e R 1) 1 + φ (e R 2) 2

/-- The sum of the principal minors of a map. -/
def minors (φ : So3 R →ₗ[R] So3 R) : R :=
  φ (e R 0) 0 * φ (e R 1) 1 - φ (e R 1) 0 * φ (e R 0) 1 +
    (φ (e R 1) 1 * φ (e R 2) 2 - φ (e R 2) 1 * φ (e R 1) 2) +
    (φ (e R 2) 2 * φ (e R 0) 0 - φ (e R 0) 2 * φ (e R 2) 0)

theorem dot_lie_map (φ : So3 R →ₗ[R] So3 R) (x y z : So3 R) :
    dot R ⁅φ x, φ y⁆ (φ z) = det φ * dot R ⁅x, y⁆ z := by
  simp only [det, dot_apply, lie_apply, Fin.isValue, zero_add, Fin.reduceAdd]
  simp only [map_apply φ x, map_apply φ y, map_apply φ z]
  ring

/-- The Cayley–Hamilton theorem. -/
theorem cayley_hamilton (φ : So3 R →ₗ[R] So3 R) (x : So3 R) :
    φ (φ (φ x)) - tr φ • φ (φ x) + minors φ • φ x - det φ • x = 0 := by
  refine funext fun i => ?_
  change φ (φ (φ x)) i - tr φ * φ (φ x) i + minors φ * φ x i - det φ * x i = 0
  simp only [map_apply φ (φ (φ x)), map_apply φ (φ x), map_apply φ x, det, tr, minors, dot_apply,
    lie_apply, Fin.isValue, zero_add, Fin.reduceAdd]
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue] <;> ring

theorem tr_sq (φ : So3 R →ₗ[R] So3 R) : tr (φ ∘ₗ φ) = tr φ * tr φ - 2 * minors φ := by
  simp only [tr, minors, LinearMap.comp_apply]
  rw [map_apply φ (φ (e R 0)), map_apply φ (φ (e R 1)), map_apply φ (φ (e R 2))]
  ring

/-- The scalar product separates points. -/
theorem dot_e (x : So3 R) (i : Fin 3) : dot R x (e R i) = x i := by
  simp only [dot_apply, e]
  fin_cases i <;> simp

theorem eq_of_dot {x y : So3 R} (h : ∀ z, dot R x z = dot R y z) : x = y :=
  funext fun i => by rw [← dot_e x, ← dot_e y, h]

/-- The transposed map. -/
def transpose (φ : So3 R →ₗ[R] So3 R) : So3 R →ₗ[R] So3 R where
  toFun y i := dot R (φ (e R i)) y
  map_add' _ _ := funext fun _ => map_add _ _ _
  map_smul' _ _ := funext fun _ => map_smul _ _ _

theorem dot_transpose (φ : So3 R →ₗ[R] So3 R) (x y : So3 R) :
    dot R x (transpose φ y) = dot R (φ x) y := by
  rw [dot_apply]
  change x 0 * dot R (φ (e R 0)) y + x 1 * dot R (φ (e R 1)) y + x 2 * dot R (φ (e R 2)) y = _
  simp only [dot_apply, map_apply φ x]
  ring

/-- The derivation rule for a self-adjoint map. -/
theorem lie_add_lie {H : So3 R →ₗ[R] So3 R} (hH : ∀ x y, dot R (H x) y = dot R x (H y))
    (x y : So3 R) : ⁅H x, y⁆ + ⁅x, H y⁆ + H ⁅x, y⁆ = tr H • ⁅x, y⁆ := by
  have hs : ∀ i j, H (e R i) j = H (e R j) i := fun i j => by
    rw [← dot_e (H (e R i)), hH, dot_symm, dot_e]
  refine funext fun i => ?_
  simp only [add_apply, smul_apply, lie_apply, tr, map_apply H x, map_apply H y,
    map_apply H ⁅x, y⁆]
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add,
      Fin.reduceAdd, hs 1 0, hs 2 0, hs 2 1] <;> ring

/-- The bracket of two images of a self-adjoint map. -/
theorem lie_map_map {H : So3 R →ₗ[R] So3 R} (hH : ∀ x y, dot R (H x) y = dot R x (H y))
    (x y : So3 R) : ⁅H x, H y⁆ = H (H ⁅x, y⁆) - tr H • H ⁅x, y⁆ + minors H • ⁅x, y⁆ := by
  have hs : ∀ i j, H (e R i) j = H (e R j) i := fun i j => by
    rw [← dot_e (H (e R i)), hH, dot_symm, dot_e]
  refine funext fun i => ?_
  change _ = H (H ⁅x, y⁆) i - tr H * H ⁅x, y⁆ i + minors H * ⁅x, y⁆ i
  simp only [lie_apply, tr, minors, map_apply H x, map_apply H y, map_apply H (H ⁅x, y⁆),
    map_apply H ⁅x, y⁆]
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add,
      Fin.reduceAdd, hs 1 0, hs 2 0, hs 2 1] <;> ring

/-- If every `[φ x, x]` is divisible by `r`, then `φ` is a scalar modulo `r`. -/
theorem dvd_of_lie {φ : So3 R →ₗ[R] So3 R} {r : R} (h : ∀ x i, r ∣ ⁅φ x, x⁆ i) :
    (∀ i j, i ≠ j → r ∣ φ (e R i) j) ∧ ∀ i, r ∣ φ (e R i) i - φ (e R 0) 0 := by
  have h1 : ∀ i j, i ≠ j → r ∣ φ (e R i) j := fun i j hij => by
    have h2 := h (e R i) (i + 1)
    have h3 := h (e R i) (i + 2)
    simp only [lie_apply, e] at h2 h3
    fin_cases i <;> fin_cases j <;> simp at hij h2 h3 ⊢ <;> assumption
  refine ⟨h1, ?_⟩
  have h4 : ∀ i j k : Fin 3, i ≠ j → j ≠ k → i ≠ k → r ∣ φ (e R i) i - φ (e R j) j := by
    intro i j k hij hjk hik
    have h5 := h (e R i + e R j) k
    have h6 := h1 i j hij
    have h7 := h1 j i hij.symm
    rw [map_add, lie_apply] at h5
    simp only [add_apply, e] at h5
    fin_cases i <;> fin_cases j <;> fin_cases k <;> simp at hij hjk hik h5 h6 h7 ⊢ <;>
      first
      | exact (by ring : _ = _) ▸ dvd_add (dvd_sub h5 h7) h6
      | (convert dvd_add (dvd_sub h5 h7) h6 using 1; ring1)
      | (convert dvd_add (dvd_sub (dvd_neg.2 h5) h7) h6 using 1; ring1)
  intro i
  fin_cases i
  · simp
  · exact h4 1 0 2 (by decide) (by decide) (by decide)
  · exact h4 2 0 1 (by decide) (by decide) (by decide)

/-- A map with `[φ x, x] = 0` is a scalar. -/
theorem scalar_of_lie {φ : So3 R →ₗ[R] So3 R} (h : ∀ x, ⁅φ x, x⁆ = 0) (x : So3 R) :
    φ x = φ (e R 0) 0 • x := by
  obtain ⟨h1, h2⟩ := dvd_of_lie (φ := φ) (r := 0) fun x i => by rw [h]; exact dvd_refl _
  simp only [zero_dvd_iff, sub_eq_zero] at h1 h2
  refine funext fun i => ?_
  rw [map_apply, smul_apply]
  fin_cases i <;> simp [h1, h2 1, h2 2, mul_comm]

/-- A symmetric solution of the Nijenhuis equation is `1` or `-1`. -/
theorem scalar_of_nijenhuis (h2 : IsUnit (2 : R)) {a : So3 R →ₗ[R] So3 R}
    (ha : ∀ x y, dot R (a x) y = dot R x (a y))
    (hN : ∀ x y, ⁅a x, a y⁆ - a (⁅a x, y⁆ + ⁅x, a y⁆) = -⁅x, y⁆) :
    ∃ α : R, α * α = 1 ∧ ∀ x, a x = α • x := by
  have h3 : ∀ x y, (2 : R) • a (a ⁅x, y⁆) - (2 * tr a) • a ⁅x, y⁆ + (minors a + 1) • ⁅x, y⁆ = 0 :=
    fun x y => by
      have h := hN x y
      rw [lie_map_map ha, eq_sub_of_add_eq (lie_add_lie ha x y), map_sub, map_smul] at h
      linear_combination (norm := module) h
  have h4 : ∀ k, (2 : R) • a (a (e R k)) - (2 * tr a) • a (e R k) + (minors a + 1) • e R k = 0 :=
    fun k => by
      have h := h3 (e R (k + 1)) (e R (k + 1 + 1))
      rwa [lie_e, show k + 1 + 2 = k by omega] at h
  have h5 : ∀ x, (2 : R) • a (a x) - (2 * tr a) • a x + (minors a + 1) • x = 0 := fun x => by
    rw [eq_sum x]
    simp only [map_add, map_smul]
    linear_combination (norm := module) x 0 • h4 0 + x 1 • h4 1 + x 2 • h4 2
  have h6 : minors a = 3 := by
    have h7 := tr_sq a
    have e0 := congrFun (h4 0) 0
    have e1 := congrFun (h4 1) 1
    have e2 := congrFun (h4 2) 2
    change 2 * a (a (e R 0)) 0 - 2 * tr a * a (e R 0) 0 + (minors a + 1) * e R 0 0 = 0 at e0
    change 2 * a (a (e R 1)) 1 - 2 * tr a * a (e R 1) 1 + (minors a + 1) * e R 1 1 = 0 at e1
    change 2 * a (a (e R 2)) 2 - 2 * tr a * a (e R 2) 2 + (minors a + 1) * e R 2 2 = 0 at e2
    have h8 : tr a = a (e R 0) 0 + a (e R 1) 1 + a (e R 2) 2 := rfl
    have h9 : tr (a ∘ₗ a) = a (a (e R 0)) 0 + a (a (e R 1)) 1 + a (a (e R 2)) 2 := rfl
    simp only [e, if_true] at e0 e1 e2
    linear_combination 2 * h7 - 2 * h9 + 2 * tr a * h8 - e0 - e1 - e2
  have h7 : ∀ x, a x = det a • x := fun x => by
    have h8 := cayley_hamilton a x
    have h9 := h5 (a x)
    rw [h6] at h8 h9
    refine h2.smul_left_cancel.1 ?_
    linear_combination (norm := module) (2 : R) • h8 - h9
  refine ⟨det a, ?_, h7⟩
  have h8 : ∀ k, a (e R k) k = det a := fun k => by rw [h7, smul_apply]; simp [e]
  have h9 : tr a = 3 * det a := by rw [tr, h8, h8, h8]; ring
  have h10 := congrFun (h4 0) 0
  rw [h6, h9] at h10
  simp only [h7] at h10
  change 2 * (det a * (det a * e R 0 0)) - 2 * (3 * det a) * (det a * e R 0 0) +
    (3 + 1) * e R 0 0 = 0 at h10
  simp only [e, if_true] at h10
  refine h2.mul_left_cancel (h2.mul_left_cancel ?_)
  linear_combination -h10

/-- An invertible map that preserves the bracket preserves the scalar product. -/
theorem dot_of_lie {Q Q' : So3 R →ₗ[R] So3 R} (hQ : ∀ x, Q' (Q x) = x)
    (hb : ∀ x y, Q ⁅x, y⁆ = ⁅Q x, Q y⁆) (x y : So3 R) : dot R (Q x) (Q y) = dot R x y := by
  obtain ⟨k, hk⟩ := form_eq ((dot R).compl₁₂ Q Q) fun z x y => by
    simp only [LinearMap.compl₁₂_apply, hb, dot_lie]
  simp only [LinearMap.compl₁₂_apply] at hk
  have h1 : ∀ x y z : So3 R, ⁅x, ⁅y, z⁆⁆ = dot R x z • y - dot R x y • z := fun x y z => by
    refine funext fun i => ?_
    change _ = dot R x z * y i - dot R x y * z i
    simp only [lie_apply, dot_apply]
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add,
      Fin.reduceAdd] <;> ring
  have h2 := congrArg Q (h1 (e R 0) (e R 1) (e R 0))
  rw [hb, hb, h1, hk, hk] at h2
  have h3 := congrFun (congrArg Q' h2) 1
  simp only [map_sub, map_smul, hQ] at h3
  change k * _ * e R 1 1 - k * _ * e R 0 1 = _ * e R 1 1 - _ * e R 0 1 at h3
  have h4 : k = 1 := by simpa [dot_apply, e] using h3
  rw [hk, h4, one_mul]

/-- **The four blocks of a nearly Kähler structure.** The bracket of `𝔤 ⊕ 𝔤`, the square of the
complex structure and the Nijenhuis equation determine the blocks up to an automorphism of `𝔤`. -/
theorem blocks_unique (h2 : IsUnit (2 : R)) {a b c d C D : So3 R →ₗ[R] So3 R}
    (hDC : ∀ x, D (C x) = x) (hCD : ∀ x, C (D x) = x)
    (K1 : ∀ x, a (a x) + b (c x) = -((3 : R) • x)) (K3 : ∀ x, c (a x) + d (c x) = 0)
    (K4 : ∀ x, c (b x) + d (d x) = -((3 : R) • x))
    (W1 : ∀ x y, dot R (C (a x)) y = -dot R (C x) (d y))
    (M1 : ∀ x y z, dot R (C ⁅y, z⁆) (c x) = dot R (C ⁅z, x⁆) (c y))
    (M2 : ∀ x, C ⁅a x, x⁆ = ⁅c x, C x⁆)
    (N1 : ∀ x y, ⁅a x, a y⁆ - a (⁅a x, y⁆ + ⁅x, a y⁆) = -⁅x, y⁆)
    (N2 : ∀ x y, ⁅c x, c y⁆ = c (⁅a x, y⁆ + ⁅x, a y⁆)) :
    ∃ (α ν : R) (Q Q' : So3 R →ₗ[R] So3 R), α * α = 1 ∧ IsUnit ν ∧ (∀ x, Q' (Q x) = x) ∧
      (∀ x, Q (Q' x) = x) ∧ (∀ x y, Q ⁅x, y⁆ = ⁅Q x, Q y⁆) ∧ (∀ x, a x = α • x) ∧
      (∀ x, b x = -((2 * α) • Q' x)) ∧ (∀ x, c x = (2 * α) • Q x) ∧ (∀ x, d x = -(α • x)) ∧
      ∀ x, C x = ν • Q x := by
  obtain ⟨l, hl⟩ : ∃ l : R, ∀ z x, dot R (C z) (c x) = l * dot R z x := by
    have h := scalar_of_lie (φ := transpose C ∘ₗ c) fun x => by
      refine eq_of_dot fun z => ?_
      have h1 := M1 z x x
      rw [lie_self, map_zero, map_zero, LinearMap.zero_apply, ← dot_transpose] at h1
      rw [map_zero, LinearMap.zero_apply, h1, LinearMap.comp_apply]
      simp only [dot_apply, lie_apply, Fin.isValue, zero_add, Fin.reduceAdd]
      ring
    refine ⟨(transpose C ∘ₗ c) (e R 0) 0, fun z x => ?_⟩
    have h1 := congrArg (dot R z) (h x)
    rwa [LinearMap.comp_apply, dot_transpose, map_smul, smul_eq_mul] at h1
  have hc : ∀ x, c x = l • transpose D x := fun x => eq_of_dot fun z => by
    rw [dot_symm, ← hCD z, hl, map_smul, LinearMap.smul_apply, dot_symm (transpose D x),
      dot_transpose, smul_eq_mul, hDC]
  have hlu : IsUnit l := by
    obtain ⟨h3, h4⟩ := dvd_of_lie (φ := a) (r := l) fun x i => by
      rw [← hDC ⁅a x, x⁆, M2, hc, smul_lie, map_smul]
      exact dvd_mul_right _ _
    have h5 : ∀ r, l ∣ r ↔ Ideal.Quotient.mk (Ideal.span {l}) r = 0 := fun r => by
      rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
    have h6 : l ∣ 4 := by
      have k1 := congrFun (K1 (e R 0)) 0
      rw [add_apply, map_apply a, hc, map_smul, smul_apply] at k1
      change _ = -(3 * e R 0 0) at k1
      have k2 := congrFun (N1 (e R 0) (e R 1)) 2
      change ⁅a (e R 0), a (e R 1)⁆ 2 - a (⁅a (e R 0), e R 1⁆ + ⁅e R 0, a (e R 1)⁆) 2 =
        -(⁅e R 0, e R 1⁆ 2) at k2
      rw [map_apply a (_ + _)] at k2
      simp only [add_apply, lie_apply, e, Fin.isValue, Fin.reduceAdd] at k1 k2
      simp at k1 k2
      have m1 := congrArg (Ideal.Quotient.mk (Ideal.span {l})) k1
      have m2 := congrArg (Ideal.Quotient.mk (Ideal.span {l})) k2
      have n01 := (h5 _).1 (h3 0 1 (by decide))
      have n02 := (h5 _).1 (h3 0 2 (by decide))
      have n10 := (h5 _).1 (h3 1 0 (by decide))
      have n12 := (h5 _).1 (h3 1 2 (by decide))
      have n20 := (h5 _).1 (h3 2 0 (by decide))
      have n21 := (h5 _).1 (h3 2 1 (by decide))
      have n1 := (h5 _).1 (h4 1)
      have n2 := (h5 _).1 (h4 2)
      have nl := (h5 _).1 (dvd_refl l)
      rw [map_sub, sub_eq_zero] at n1 n2
      rw [h5]
      simp only [map_add, map_mul, map_sub, map_neg, map_one, map_ofNat, n01, n02, n10, n12,
        n20, n1, n2, nl] at m1 m2 ⊢
      linear_combination m1 + m2
    exact isUnit_of_dvd_unit h6 (by
      rw [show (4 : R) = 2 * 2 by norm_num]; exact h2.mul h2)
  have ha : ∀ x y, dot R (a x) y = dot R x (a y) := fun x y => by
    refine hlu.mul_left_cancel ?_
    have h3 := hl (a x) y
    have h4 := hl x (a y)
    have h5 := congrArg (dot R (C x)) (K3 y)
    rw [map_add, map_zero] at h5
    rw [W1] at h3
    linear_combination h4 - h3 - h5
  obtain ⟨α, hα, haα⟩ := scalar_of_nijenhuis h2 ha N1
  obtain ⟨i2, hi⟩ := h2.exists_right_inv
  have hd : ∀ x, d x = -(α • x) := fun x => eq_of_dot fun z => by
    have h := W1 (D z) x
    rw [haα, map_smul, hCD, LinearMap.map_smul, LinearMap.smul_apply, smul_eq_mul] at h
    rw [map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, smul_eq_mul, dot_symm,
      dot_symm x]
    linear_combination h
  have hbc : ∀ x, b (c x) = -((4 : R) • x) := fun x => by
    have h := K1 x
    rw [haα, haα, smul_smul, hα] at h
    linear_combination (norm := module) h
  have hcb : ∀ x, c (b x) = -((4 : R) • x) := fun x => by
    have h := K4 x
    rw [hd, hd, smul_neg, neg_neg, smul_smul, hα] at h
    linear_combination (norm := module) h
  have h3 : (α * i2) * (α * i2) * 4 = 1 := by
    linear_combination 4 * i2 * i2 * hα + (2 * i2 + 1) * hi
  have hQ : ∀ x, (-(α * i2) • b) (((α * i2) • c) x) = x := fun x => by
    rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hbc]
    linear_combination (norm := module) h3 • x
  have hQ' : ∀ x, ((α * i2) • c) ((-(α * i2) • b) x) = x := fun x => by
    rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hcb]
    linear_combination (norm := module) h3 • x
  have hb : ∀ x y, ((α * i2) • c) ⁅x, y⁆ = ⁅((α * i2) • c) x, ((α * i2) • c) y⁆ := fun x y => by
    simp only [LinearMap.smul_apply, smul_lie, lie_smul, N2, haα, ← two_smul R (α • ⁅x, y⁆),
      map_smul, smul_smul]
    congr 1
    linear_combination -(α * i2 * 2 * i2) * hα - α * i2 * hi
  have h4 : 2 * α * (α * i2) = 1 := by linear_combination 2 * i2 * hα + hi
  refine ⟨α, l * (α * i2), (α * i2) • c, -(α * i2) • b, hα, ?_, hQ, hQ', hb, haα, fun x => ?_,
    fun x => ?_, hd, fun x => eq_of_dot fun z => ?_⟩
  · exact hlu.mul ((isUnit_iff_exists_inv.2 ⟨α, hα⟩).mul (isUnit_iff_exists_inv'.2 ⟨2, hi⟩))
  · rw [LinearMap.smul_apply]
    linear_combination (norm := module) -(h4 • b x)
  · rw [LinearMap.smul_apply]
    linear_combination (norm := module) -(h4 • c x)
  · have h5 : ∀ w, dot R (C x) (((α * i2) • c) w) = l * (α * i2) * dot R x w := fun w => by
      rw [LinearMap.smul_apply, map_smul, hl, smul_eq_mul]; ring
    rw [← hQ' z, h5, map_smul (dot R), LinearMap.smul_apply (l * (α * i2)), dot_of_lie hQ hb,
      smul_eq_mul]

/-! ## The trace of a map of `𝔤 ⊕ 𝔤` -/

/-- The trace of a map of `𝔤 ⊕ 𝔤`. -/
def tr₂ (φ : So3 R × So3 R →ₗ[R] So3 R × So3 R) : R :=
  tr (LinearMap.fst R _ _ ∘ₗ φ ∘ₗ LinearMap.inl R _ _) +
    tr (LinearMap.snd R _ _ ∘ₗ φ ∘ₗ LinearMap.inr R _ _)

theorem tr_comm (φ ψ : So3 R →ₗ[R] So3 R) : tr (φ ∘ₗ ψ) = tr (ψ ∘ₗ φ) := by
  simp only [tr, LinearMap.comp_apply]
  rw [map_apply φ (ψ (e R 0)), map_apply φ (ψ (e R 1)), map_apply φ (ψ (e R 2)),
    map_apply ψ (φ (e R 0)), map_apply ψ (φ (e R 1)), map_apply ψ (φ (e R 2))]
  ring

theorem tr_add (φ ψ : So3 R →ₗ[R] So3 R) : tr (φ + ψ) = tr φ + tr ψ := by
  simp only [tr, LinearMap.add_apply, add_apply]; ring

theorem tr_smul (r : R) (φ : So3 R →ₗ[R] So3 R) : tr (r • φ) = r * tr φ := by
  simp only [tr, LinearMap.smul_apply, smul_apply]; ring

theorem tr₂_add (φ ψ : So3 R × So3 R →ₗ[R] So3 R × So3 R) : tr₂ (φ + ψ) = tr₂ φ + tr₂ ψ := by
  simp only [tr₂, LinearMap.add_comp, LinearMap.comp_add, tr_add]; ring

theorem tr₂_smul (r : R) (φ : So3 R × So3 R →ₗ[R] So3 R × So3 R) : tr₂ (r • φ) = r * tr₂ φ := by
  simp only [tr₂, LinearMap.smul_comp, LinearMap.comp_smul, tr_smul]; ring

theorem tr₂_comm (φ ψ : So3 R × So3 R →ₗ[R] So3 R × So3 R) : tr₂ (φ ∘ₗ ψ) = tr₂ (ψ ∘ₗ φ) := by
  have h : ∀ φ ψ : So3 R × So3 R →ₗ[R] So3 R × So3 R, tr₂ (φ ∘ₗ ψ) =
      tr ((LinearMap.fst R (So3 R) (So3 R) ∘ₗ φ ∘ₗ LinearMap.inl R (So3 R) (So3 R)) ∘ₗ
        (LinearMap.fst R (So3 R) (So3 R) ∘ₗ ψ ∘ₗ LinearMap.inl R (So3 R) (So3 R))) +
      tr ((LinearMap.fst R (So3 R) (So3 R) ∘ₗ φ ∘ₗ LinearMap.inr R (So3 R) (So3 R)) ∘ₗ
        (LinearMap.snd R (So3 R) (So3 R) ∘ₗ ψ ∘ₗ LinearMap.inl R (So3 R) (So3 R))) +
      (tr ((LinearMap.snd R (So3 R) (So3 R) ∘ₗ φ ∘ₗ LinearMap.inl R (So3 R) (So3 R)) ∘ₗ
        (LinearMap.fst R (So3 R) (So3 R) ∘ₗ ψ ∘ₗ LinearMap.inr R (So3 R) (So3 R))) +
      tr ((LinearMap.snd R (So3 R) (So3 R) ∘ₗ φ ∘ₗ LinearMap.inr R (So3 R) (So3 R)) ∘ₗ
        (LinearMap.snd R (So3 R) (So3 R) ∘ₗ ψ ∘ₗ LinearMap.inr R (So3 R) (So3 R)))) := fun φ ψ => by
    have h1 : ∀ X : So3 R × So3 R, φ X = φ (X.1, 0) + φ (0, X.2) := fun X => by rw [← map_add]; simp
    rw [tr₂]
    refine (congrArg₂ (· + ·) (congrArg tr ?_) (congrArg tr ?_)).trans
      (congrArg₂ (· + ·) (tr_add _ _) (tr_add _ _))
    · refine LinearMap.ext fun x => ?_
      simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.fst_apply,
        LinearMap.snd_apply, LinearMap.inl_apply, LinearMap.inr_apply]
      rw [h1, Prod.fst_add]
    · refine LinearMap.ext fun x => ?_
      simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.fst_apply,
        LinearMap.snd_apply, LinearMap.inl_apply, LinearMap.inr_apply]
      rw [h1, Prod.snd_add]
  have h3 : ∀ p q r t p' q' r' t' : So3 R →ₗ[R] So3 R,
      tr (p ∘ₗ p') + tr (q ∘ₗ r') + (tr (r ∘ₗ q') + tr (t ∘ₗ t')) =
        tr (p' ∘ₗ p) + tr (q' ∘ₗ r) + (tr (r' ∘ₗ q) + tr (t' ∘ₗ t)) :=
    fun p q r t p' q' r' t' => by
      rw [tr_comm p, tr_comm q, tr_comm r, tr_comm t]; ring
  rw [h, h, h3]

/-- A skew map whose products with all `[p, ·]` have trace zero is zero. -/
theorem eq_zero_of_trace (h2 : IsUnit (2 : R)) {φ : So3 R →ₗ[R] So3 R}
    (hs : ∀ x y, dot R (φ x) y = -dot R x (φ y))
    (ht : ∀ p : So3 R, φ ⁅p, e R 0⁆ 0 + φ ⁅p, e R 1⁆ 1 + φ ⁅p, e R 2⁆ 2 = 0) (x : So3 R) :
    φ x = 0 := by
  have h1 : ∀ i j, φ (e R i) j = -φ (e R j) i := fun i j => by
    rw [← dot_e (φ (e R i)), hs, dot_symm, dot_e]
  have h3 : ∀ r : R, 2 * r = 0 → r = 0 := fun r h => h2.mul_left_cancel (by rw [h, mul_zero])
  have h4 : ∀ i, φ (e R i) i = 0 := fun i => h3 _ (by linear_combination h1 i i)
  have h5 := ht (e R 0)
  have h6 := ht (e R 1)
  have h7 := ht (e R 2)
  have l0 : ⁅e R 0, e R 1⁆ = e R 2 := lie_e 0
  have l1 : ⁅e R 1, e R 2⁆ = e R 0 := lie_e 1
  have l2 : ⁅e R 2, e R 0⁆ = e R 1 := lie_e 2
  have l0' : ⁅e R 1, e R 0⁆ = -e R 2 := by rw [← lie_skew, l0]
  have l1' : ⁅e R 2, e R 1⁆ = -e R 0 := by rw [← lie_skew, l1]
  have l2' : ⁅e R 0, e R 2⁆ = -e R 1 := by rw [← lie_skew, l2]
  have hn : ∀ (y : So3 R) i, (-y) i = -y i := fun _ _ => rfl
  have h0 : ∀ i, (0 : So3 R) i = 0 := fun _ => rfl
  rw [lie_self, map_zero, l0, l2', map_neg, hn, h0] at h5
  rw [lie_self, map_zero, l1, l0', map_neg, hn, h0] at h6
  rw [lie_self, map_zero, l2, l1', map_neg, hn, h0] at h7
  have a21 := h3 (φ (e R 2) 1) (by linear_combination h5 + h1 2 1)
  have a02 := h3 (φ (e R 0) 2) (by linear_combination h6 + h1 0 2)
  have a10 := h3 (φ (e R 1) 0) (by linear_combination h7 + h1 1 0)
  refine funext fun i => ?_
  rw [map_apply, h0]
  fin_cases i <;> simp [h4, a21, a02, a10, h1 1 2, h1 2 0, h1 0 1]

variable (R) in
/-- The bracket of `𝔤 ⊕ 𝔤`. -/
def prodLie : So3 R × So3 R →ₗ[R] So3 R × So3 R →ₗ[R] So3 R × So3 R :=
  LinearMap.mk₂ R (fun X Y => (⁅X.1, Y.1⁆, ⁅X.2, Y.2⁆))
    (fun X X' Y => by simp only [Prod.fst_add, Prod.snd_add, add_lie, Prod.mk_add_mk])
    (fun r X Y => by simp only [Prod.smul_fst, Prod.smul_snd, smul_lie, Prod.smul_mk])
    (fun X Y Y' => by simp only [Prod.fst_add, Prod.snd_add, lie_add, Prod.mk_add_mk])
    fun r X Y => by simp only [Prod.smul_fst, Prod.smul_snd, lie_smul, Prod.smul_mk]

theorem prodLie_apply (X Y : So3 R × So3 R) : prodLie R X Y = (⁅X.1, Y.1⁆, ⁅X.2, Y.2⁆) := rfl

variable (R) in
/-- The scalar product of `𝔤 ⊕ 𝔤`. -/
def pair : LinearMap.BilinForm R (So3 R × So3 R) :=
  (dot R).compl₁₂ (LinearMap.fst R _ _) (LinearMap.fst R _ _) +
    (dot R).compl₁₂ (LinearMap.snd R _ _) (LinearMap.snd R _ _)

theorem pair_apply (X Y : So3 R × So3 R) : pair R X Y = dot R X.1 Y.1 + dot R X.2 Y.2 := rfl

theorem pair_symm (X Y : So3 R × So3 R) : pair R X Y = pair R Y X := by
  rw [pair_apply, pair_apply, dot_symm X.1, dot_symm X.2]

theorem pair_lie (X Y Z : So3 R × So3 R) :
    pair R (prodLie R X Y) Z = -pair R Y (prodLie R X Z) := by
  simp only [pair_apply, prodLie_apply, dot_lie]; ring

theorem pair_lie' (X Y : So3 R × So3 R) : prodLie R X Y = -prodLie R Y X := by
  rw [prodLie_apply, prodLie_apply, ← lie_skew, ← lie_skew X.2]; rfl

theorem eq_of_pair {X Y : So3 R × So3 R} (h : ∀ Z, pair R X Z = pair R Y Z) : X = Y :=
  Prod.ext (eq_of_dot fun z => by simpa [pair_apply] using h (z, 0))
    (eq_of_dot fun z => by simpa [pair_apply] using h (0, z))

/-- Every linear form on `𝔤 ⊕ 𝔤` is a scalar product with a vector. -/
theorem exists_pair (f : So3 R × So3 R →ₗ[R] So3 R × So3 R →ₗ[R] R) :
    ∃ W : So3 R × So3 R →ₗ[R] So3 R × So3 R, ∀ X Y, pair R (W X) Y = f X Y := by
  refine ⟨{ toFun := fun X => (fun i => f X (e R i, 0), fun i => f X (0, e R i))
            map_add' := fun X Y => by simp only [map_add, LinearMap.add_apply]; rfl
            map_smul' := fun r X => by simp only [map_smul, LinearMap.smul_apply]; rfl },
    fun X Y => ?_⟩
  have h : Y = Y.1 0 • (e R 0, 0) + Y.1 1 • (e R 1, 0) + Y.1 2 • (e R 2, 0) +
      (Y.2 0 • (0, e R 0) + Y.2 1 • (0, e R 1) + Y.2 2 • (0, e R 2)) := by
    refine Prod.ext ?_ ?_
    · simpa using eq_sum Y.1
    · simpa using eq_sum Y.2
  conv_rhs => rw [h]
  simp only [map_add, map_smul, smul_eq_mul]
  change f X (e R 0, 0) * Y.1 0 + f X (e R 1, 0) * Y.1 1 + f X (e R 2, 0) * Y.1 2 +
    (f X (0, e R 0) * Y.2 0 + f X (0, e R 1) * Y.2 1 + f X (0, e R 2) * Y.2 2) = _
  ring

/-- The inverse of the Kähler form has trace zero against every inner derivation. In terms of
forms this is `ω ∧ dω = 0`. -/
theorem trace_inverse (h6 : IsUnit (6 : R)) {W V K : So3 R × So3 R →ₗ[R] So3 R × So3 R}
    (hVW : ∀ X, V (W X) = X) (hWV : ∀ X, W (V X) = X)
    (hW : ∀ X Y, pair R (W X) Y = -pair R X (W Y)) (hK : ∀ X, K (K X) = -((3 : R) • X))
    (hWK : ∀ X Y, pair R (W (K X)) Y = -pair R (W X) (K Y))
    (hd : ∀ X Y Z, pair R (W (prodLie R X (K Y))) Z + pair R (W (prodLie R (K Y) Z)) X +
        pair R (W (prodLie R Z X)) (K Y) =
      pair R (W (prodLie R X Y)) (K Z) + pair R (W (prodLie R Y (K Z))) X +
        pair R (W (prodLie R (K Z) X)) Y) (P : So3 R × So3 R) :
    tr₂ (V ∘ₗ prodLie R P) = 0 := by
  obtain ⟨X, rfl⟩ : ∃ X, W X = P := ⟨V P, hWV P⟩
  have hE : ∀ Y Z, pair R (W (prodLie R X Y) - prodLie R X (W Y) - prodLie R (W X) Y) Z =
      pair R (W (prodLie R X Y)) Z + pair R (W (prodLie R Y Z)) X +
        pair R (W (prodLie R Z X)) Y := fun Y Z => by
    rw [hW (prodLie R Y Z), hW (prodLie R Z X), pair_lie' Z X, pair_lie Y, map_neg,
      LinearMap.neg_apply, pair_lie X Z, pair_lie' Y (W X), map_neg, pair_symm Z, pair_symm Z]
    simp only [map_sub, LinearMap.sub_apply]
    ring
  set F : So3 R × So3 R →ₗ[R] So3 R × So3 R :=
    V ∘ₗ (W ∘ₗ prodLie R X + (-1 : R) • (prodLie R X ∘ₗ W) + (-1 : R) • prodLie R (W X)) with hF
  have hF' : ∀ Y, W (F Y) = W (prodLie R X Y) - prodLie R X (W Y) - prodLie R (W X) Y :=
    fun Y => by
      rw [hF, LinearMap.comp_apply, hWV]
      simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.comp_apply]
      module
  have hFK : F ∘ₗ K = (-1 : R) • (K ∘ₗ F) := LinearMap.ext fun Y => by
    have h1 : W (F (K Y)) = W ((-1 : R) • K (F Y)) := eq_of_pair fun Z => by
      rw [hF', hE, hd, ← hE, ← hF', map_smul, map_smul, LinearMap.smul_apply, hWK, smul_eq_mul]
      ring
    have h2 := congrArg V h1
    rwa [hVW, hVW] at h2
  have h1 : tr₂ F = 0 := by
    have h2 := tr₂_comm (F ∘ₗ K) K
    have h3 : (F ∘ₗ K) ∘ₗ K = (-3 : R) • F := LinearMap.ext fun Y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, hK, map_neg, map_smul, LinearMap.smul_apply]
      module
    have h4 : K ∘ₗ (F ∘ₗ K) = (3 : R) • F := by
      rw [hFK]
      refine LinearMap.ext fun Y => ?_
      rw [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.comp_apply, map_smul, hK,
        LinearMap.smul_apply]
      module
    rw [h3, h4, tr₂_smul, tr₂_smul] at h2
    exact h6.mul_left_cancel (by linear_combination -h2)
  have h5 : tr₂ (V ∘ₗ (prodLie R X ∘ₗ W)) = tr₂ (prodLie R X) := by
    rw [tr₂_comm]
    congr 1
    exact LinearMap.ext fun Y => by simp only [LinearMap.comp_apply, hWV]
  have h7 : V ∘ₗ (W ∘ₗ prodLie R X) = prodLie R X :=
    LinearMap.ext fun Y => by simp only [LinearMap.comp_apply, hVW]
  rw [hF, LinearMap.comp_add, LinearMap.comp_add, LinearMap.comp_smul, LinearMap.comp_smul,
    tr₂_add, tr₂_add, tr₂_smul, tr₂_smul, h5, h7] at h1
  linear_combination -h1

/-- **Left-invariant nearly Kähler structures on `S³ × S³`** (Butruille, Proposition 2.5). Every
nearly Kähler structure on the Lie algebra `𝔤 ⊕ 𝔤` with `𝔤 = 𝔰𝔲(2)` is the standard one, up to a
scale `m`, a sign `α` and an automorphism `Q` of `𝔤`. Here `K = √3 J`. -/
theorem prod_nearlyKahler_unique (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    {g : LinearMap.BilinForm R (So3 R × So3 R)} {K : So3 R × So3 R →ₗ[R] So3 R × So3 R}
    {Λ : So3 R × So3 R →ₗ[R] So3 R × So3 R →ₗ[R] So3 R × So3 R}
    (hg : Function.Bijective g) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : R) • X))
    (hΛ : IsLeviCivita g (prodLie R) Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X)) :
    ∃ (α m : R) (Q Q' : So3 R →ₗ[R] So3 R), α * α = 1 ∧ IsUnit m ∧ (∀ x, Q' (Q x) = x) ∧
      (∀ x, Q (Q' x) = x) ∧ (∀ x y, Q ⁅x, y⁆ = ⁅Q x, Q y⁆) ∧
      (∀ x, K (x, 0) = (α • x, (2 * α) • Q x)) ∧
      (∀ y, K (0, y) = (-((2 * α) • Q' y), -(α • y))) ∧
      (∀ x y, g (x, 0) (y, 0) = 2 * m * dot R x y) ∧
      (∀ x y, g (x, 0) (0, y) = -(m * dot R (Q x) y)) ∧
      ∀ x y, g (0, x) (0, y) = 2 * m * dot R x y := by
  obtain ⟨i3, hi3⟩ := h3.exists_right_inv
  obtain ⟨W, hW⟩ := exists_pair (g ∘ₗ K)
  simp only [LinearMap.comp_apply] at hW
  let G := LinearEquiv.ofBijective g hg
  have hG : ∀ f Y, g (G.symm f) Y = f Y := fun f Y =>
    LinearMap.congr_fun (G.apply_symm_apply f) Y
  let V : So3 R × So3 R →ₗ[R] So3 R × So3 R := (-i3) • (K ∘ₗ G.symm.toLinearMap ∘ₗ pair R)
  have hKV : ∀ X, K (V X) = G.symm (pair R X) := fun X => by
    change K ((-i3) • K (G.symm (pair R X))) = _
    rw [map_smul, hK]
    linear_combination (norm := module) hi3 • G.symm (pair R X)
  have hWV : ∀ X, W (V X) = X := fun X => eq_of_pair fun Y => by rw [hW, hKV, hG]
  have hVW : ∀ X, V (W X) = X := fun X => by
    have h : K (V (W X)) = K X := by
      rw [hKV]
      refine hg.1 (LinearMap.ext fun Y => ?_)
      rw [hG, hW]
    have h' := congrArg (fun Y => (-i3) • K Y) h
    simp only [hK] at h'
    linear_combination (norm := module) h' - hi3 • V (W X) + hi3 • X
  have hWs : ∀ X Y, pair R (W X) Y = -pair R X (W Y) := fun X Y => by
    rw [hW, pair_symm X, hW, hskew, hsymm]
  have hVs : ∀ X Y, pair R (V X) Y = -pair R X (V Y) := fun X Y => by
    conv_rhs => rw [← hWV X, hWs, hWV]
    rw [neg_neg]
  have ht := trace_inverse (by rw [show (6 : R) = 2 * 3 by norm_num]; exact h2.mul h3) hVW hWV hWs
    hK (fun X Y => by rw [hW, hW, hskew (K X)]) fun X Y Z => by
      simp only [hW]
      exact dKahler_move_right hsymm hskew hΛ hnk hK X Y Z
  have hz : V (0, 0) = 0 := map_zero V
  have hz' : ∀ i, (0 : So3 R) i = 0 := fun _ => rfl
  have hV1 : ∀ x, (V (x, 0)).1 = 0 := eq_zero_of_trace h2
    (φ := LinearMap.fst R _ _ ∘ₗ V ∘ₗ LinearMap.inl R _ _)
    (fun x y => by simpa [pair_apply] using hVs (x, 0) (y, 0)) fun p => by
      have h := ht (p, 0)
      simpa [tr₂, tr, prodLie_apply, hz, hz'] using h
  have hV2 : ∀ x, (V (0, x)).2 = 0 := eq_zero_of_trace h2
    (φ := LinearMap.snd R _ _ ∘ₗ V ∘ₗ LinearMap.inr R _ _)
    (fun x y => by simpa [pair_apply] using hVs (0, x) (0, y)) fun p => by
      have h := ht (0, p)
      simpa [tr₂, tr, prodLie_apply, hz, hz'] using h
  have hV0 : ∀ X, V X = 0 → X = 0 := fun X h => by rw [← hWV X, h, map_zero]
  have hs : ∀ X : So3 R × So3 R, X = (X.1, 0) + (0, X.2) := fun X => by simp
  have hW1 : ∀ x, (W (x, 0)).1 = 0 := fun x => by
    have h := hVW (x, 0)
    rw [hs (W (x, 0)), map_add] at h
    have h' := congrArg Prod.snd h
    rw [Prod.snd_add, hV2, add_zero] at h'
    exact congrArg Prod.fst (hV0 ((W (x, 0)).1, 0) (Prod.ext (hV1 _) h'))
  have hW2 : ∀ x, (W (0, x)).2 = 0 := fun x => by
    have h := hVW (0, x)
    rw [hs (W (0, x)), map_add] at h
    have h' := congrArg Prod.fst h
    rw [Prod.fst_add, hV1, zero_add] at h'
    exact congrArg Prod.snd (hV0 (0, (W (0, x)).2) (Prod.ext h' (hV2 _)))
  let C : So3 R →ₗ[R] So3 R := LinearMap.snd R _ _ ∘ₗ W ∘ₗ LinearMap.inl R _ _
  let D : So3 R →ₗ[R] So3 R := LinearMap.fst R _ _ ∘ₗ V ∘ₗ LinearMap.inr R _ _
  let a : So3 R →ₗ[R] So3 R := LinearMap.fst R _ _ ∘ₗ K ∘ₗ LinearMap.inl R _ _
  let b : So3 R →ₗ[R] So3 R := LinearMap.fst R _ _ ∘ₗ K ∘ₗ LinearMap.inr R _ _
  let c : So3 R →ₗ[R] So3 R := LinearMap.snd R _ _ ∘ₗ K ∘ₗ LinearMap.inl R _ _
  let d : So3 R →ₗ[R] So3 R := LinearMap.snd R _ _ ∘ₗ K ∘ₗ LinearMap.inr R _ _
  have wu : ∀ x, W (x, 0) = (0, C x) := fun x => Prod.ext (hW1 x) rfl
  have vu : ∀ x, V (0, x) = (D x, 0) := fun x => Prod.ext rfl (hV2 x)
  have ku : ∀ x, K (x, 0) = (a x, c x) := fun x => rfl
  have kv : ∀ x, K (0, x) = (b x, d x) := fun x => rfl
  have hDC : ∀ x, D (C x) = x := fun x => by
    have h := hVW (x, 0)
    rw [wu, vu] at h
    exact congrArg Prod.fst h
  have hCD : ∀ x, C (D x) = x := fun x => by
    have h := hWV (0, x)
    rw [vu, wu] at h
    exact congrArg Prod.snd h
  have ω : ∀ x x' y y', g (K (x, x')) (y, y') = dot R (C x) y' - dot R (C y) x' :=
    fun x x' y y' => by
      have h1 : g (K (0, x')) (y, 0) = -dot R (C y) x' := by
        rw [hskew, hsymm, ← hW, wu]
        simp [pair_apply]
      have h4 : g (K (0, x')) (0, y') = 0 := by
        rw [← hW, pair_apply, hW2]
        simp
      have h5 : ∀ Y, g (K (x, 0)) Y = dot R (C x) Y.2 := fun Y => by
        rw [← hW, wu]
        simp [pair_apply]
      rw [hs (x, x'), map_add, map_add, LinearMap.add_apply, h5, hs (y, y'), map_add (g _), h1, h4]
      simp only [Prod.snd_add, zero_add]
      ring
  have hd : ∀ x x' y y' z z', dKahler (prodLie R) g K (x, x') (y, y') (z, z') =
      dot R (C ⁅x, y⁆) z' - dot R (C z) ⁅x', y'⁆ + (dot R (C ⁅y, z⁆) x' - dot R (C x) ⁅y', z'⁆) +
        (dot R (C ⁅z, x⁆) y' - dot R (C y) ⁅z', x'⁆) := fun x x' y y' z z' => by
    simp only [dKahler, prodLie_apply, ω]
  have hmv := dKahler_move hsymm hskew hΛ hnk hK
  have hN : ∀ x y, ⁅a x, a y⁆ - a (⁅a x, y⁆ + ⁅x, a y⁆) = -⁅x, y⁆ ∧
      ⁅c x, c y⁆ = c (⁅a x, y⁆ + ⁅x, a y⁆) := fun x y => by
    have h := nijenhuis_eq hsymm hskew hΛ hnk hK (x, 0) (y, 0)
    have h1 : prodLie R (K (x, 0)) (K (y, 0)) - K (prodLie R (K (x, 0)) (y, 0)) -
        K (prodLie R (x, 0) (K (y, 0))) - (3 : R) • prodLie R (x, 0) (y, 0) =
        (⁅a x, a y⁆ - a ⁅a x, y⁆ - a ⁅x, a y⁆ - (3 : R) • ⁅x, y⁆,
          ⁅c x, c y⁆ - c ⁅a x, y⁆ - c ⁅x, a y⁆) := by
      simp only [ku, prodLie_apply, lie_zero, zero_lie, Prod.mk_sub_mk, Prod.smul_mk, smul_zero,
        sub_zero]
    simp only [h1] at h
    refine ⟨?_, ?_⟩
    · have h4 : C (⁅a x, a y⁆ - a ⁅a x, y⁆ - a ⁅x, a y⁆ - (3 : R) • ⁅x, y⁆) =
          C (-((4 : R) • ⁅x, y⁆)) := eq_of_dot fun z => by
        have h5 := h (0, z)
        rw [ω, hd] at h5
        simp only [lie_zero, zero_lie, map_zero, LinearMap.zero_apply, sub_zero, add_zero] at h5
        rw [h5, map_neg, map_smul, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply,
          smul_eq_mul]
      have h5 := congrArg D h4
      rw [hDC, hDC] at h5
      rw [map_add]
      linear_combination (norm := module) h5
    · have h4 : ⁅c x, c y⁆ - c ⁅a x, y⁆ - c ⁅x, a y⁆ = 0 := eq_of_dot fun z => by
        have h5 := h (D z, 0)
        rw [ω, hd] at h5
        simp only [lie_zero, map_zero, sub_zero, add_zero, hCD, mul_zero, neg_zero, zero_sub,
          neg_eq_zero] at h5
        rw [dot_symm, h5, map_zero, LinearMap.zero_apply]
      rw [map_add]
      linear_combination (norm := module) h4
  obtain ⟨α, ν, Q, Q', hα, hν, hQ, hQ', hb, ha, hb', hc, hd', hC⟩ := blocks_unique h2
    (a := a) (b := b) (c := c) (d := d) hDC hCD
    (fun x => by
      have h := congrArg Prod.fst (hK (x, 0))
      rw [ku, hs (a x, c x), map_add, ku, kv] at h
      exact h)
    (fun x => by
      have h := congrArg Prod.snd (hK (x, 0))
      rw [ku, hs (a x, c x), map_add, ku, kv] at h
      exact h.trans (by simp))
    (fun x => by
      have h := congrArg Prod.snd (hK (0, x))
      rw [kv, hs (b x, d x), map_add, ku, kv] at h
      exact h)
    (fun x y => by
      have h := hskew (K (x, 0)) (0, y)
      rw [ku, kv, ω, ← ku, ω] at h
      simpa using h)
    (fun x y z => by
      have h := hmv (x, 0) (y, 0) (z, 0)
      rw [ku, ku, hd, hd] at h
      simpa using h)
    (fun x => eq_of_dot fun z => by
      have h := hmv (x, 0) (x, 0) (0, z)
      rw [ku, hd, hd] at h
      refine h2.mul_left_cancel ?_
      have h4 : dot R (C x) ⁅z, c x⁆ = dot R ⁅c x, C x⁆ z := by
        simp only [dot_apply, lie_apply, Fin.isValue, zero_add, Fin.reduceAdd]; ring
      have h5 : dot R (C x) ⁅c x, z⁆ = -dot R ⁅c x, C x⁆ z := by
        rw [← h4, ← lie_skew, map_neg]
      rw [← lie_skew x (a x)] at h
      simp only [lie_zero, zero_lie, map_zero, LinearMap.zero_apply, sub_zero, add_zero, map_neg,
        LinearMap.neg_apply, h4, h5] at h
      linear_combination h)
    (fun x y => (hN x y).1) fun x y => (hN x y).2
  have hgK : ∀ X Y, g X Y = -(i3 * g (K (K X)) Y) := fun X Y => by
    rw [hK, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, smul_eq_mul]
    linear_combination -(g X Y) * hi3
  have hQd := dot_of_lie hQ hb
  refine ⟨α, α * ν * i3, Q, Q', hα, ((isUnit_iff_exists_inv.2 ⟨α, hα⟩).mul hν).mul
    (isUnit_iff_exists_inv'.2 ⟨3, hi3⟩), hQ, hQ', hb, fun x => ?_, fun x => ?_, fun x y => ?_,
    fun x y => ?_, fun x y => ?_⟩
  · rw [ku, ha, hc]
  · rw [kv, hb', hd']
  · rw [hgK, ku, ω, hC y, hc]
    simp only [map_zero, map_smul, LinearMap.smul_apply, hQd, dot_symm y, smul_eq_mul]
    ring
  · rw [hgK, ku, ω, ha, map_smul, hC]
    simp only [map_zero, map_smul, LinearMap.smul_apply, LinearMap.zero_apply, smul_eq_mul]
    ring
  · rw [hgK, kv, ω, hb', map_neg, map_smul, hC, hQ']
    simp only [map_zero, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply,
      LinearMap.zero_apply, smul_eq_mul]
    ring

end So3

end MathlibExt.ThreeSymmetric
