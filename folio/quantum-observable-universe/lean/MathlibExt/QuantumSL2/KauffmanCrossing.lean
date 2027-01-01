import MathlibExt.QuantumSL2.HalfTwist
import MathlibExt.QuantumSL2.SimpleEnd

/-!
# A crossing in the span of the identity and the cup-cap

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, let `F X` have a basis with
two elements, and let `X` have a coform and a form that satisfy one snake identity. Let the image of the braiding of `X` be
`a + s (form ≫ coform)`. Then:

* `a s = 1`, and the loop value is `δ = -(a² + s²)` (`mul_eq_one_of_braiding`);
* if `δ² - 4` is not a zero divisor, the image of every endomorphism of `X` is a scalar
  (`existsUnique_map_eq_smul_of_braiding`).

No basis is preferred. A braiding with the matrix `r • braiding q` has this form if `q² - 1` is not a zero divisor
(`fibreEnd_braiding_eq`).
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace MathlibExt.QuantumSL2

universe v₁ u₁ u

section Coordinates

variable {R : Type*} [CommRing R]

/-- The matrix of `a + b (w ⊗ e)`: the identity and the product of a vector `w` of `V ⊗ V` with a form `e`. -/
def kauffman (a b : R) (w e : Fin 2 × Fin 2 → R) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R :=
  fun x y => (if x = y then a else 0) + b * (w x * e y)

/-- Over a commutative ring, a coform on a free module of rank two that satisfies one snake identity with a form `e` is the
inverse of the determinant of `e` times the adjugate of `e`. -/
theorem exists_coform_eq {w e : Fin 2 × Fin 2 → R} (hw : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0) :
    ∃ k : R, k * (e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0)) = 1 ∧ w (0, 0) = k * e (1, 1) ∧ w (0, 1) = -(k * e (0, 1)) ∧
      w (1, 0) = -(k * e (1, 0)) ∧ w (1, 1) = k * e (0, 0) := by
  have n00 := hw 0 0
  have n01 := hw 0 1
  have n10 := hw 1 0
  have n11 := hw 1 1
  simp only [Fin.sum_univ_two, Fin.isValue, Fin.reduceEq, ↓reduceIte] at n00 n01 n10 n11
  obtain ⟨k, hk⟩ : ∃ k, k = w (0, 0) * w (1, 1) - w (0, 1) * w (1, 0) := ⟨_, rfl⟩
  have hD : k * (e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0)) = 1 := by
    rw [hk]
    linear_combination (w (1, 0) * e (0, 1) + w (1, 1) * e (1, 1)) * n00 -
      (w (1, 0) * e (0, 0) + w (1, 1) * e (1, 0)) * n01 + n11
  refine ⟨k, hD, ?_, ?_, ?_, ?_⟩
  · linear_combination k * e (1, 1) * n00 - k * e (1, 0) * n01 - w (0, 0) * hD
  · linear_combination k * e (0, 0) * n01 - k * e (0, 1) * n00 - w (0, 1) * hD
  · linear_combination k * e (1, 1) * n10 - k * e (1, 0) * n11 - w (1, 0) * hD
  · linear_combination k * e (0, 0) * n11 - k * e (0, 1) * n10 - w (1, 1) * hD

/-- If `w` slides past a third strand for `a + b (w ⊗ e)`, and `w` and `e` satisfy a snake identity, then `a b = 1`, and the
loop value is `-(a² + b²)`. -/
theorem mul_eq_one_of_kauffman_slides {a b : R} {w e : Fin 2 × Fin 2 → R}
    (hw : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0)
    (h : ∀ x y z k, ∑ m, ∑ n, (∑ i, kauffman a b w e (x, y) (m, i) * kauffman a b w e (i, z) (n, k)) * w (m, n) =
      if x = k then w (y, z) else 0) :
    a * b = 1 ∧ ∑ x, w x * e x = -(a ^ 2 + b ^ 2) := by
  obtain ⟨d, hd⟩ : ∃ d, d = ∑ x, w x * e x := ⟨_, rfl⟩
  have key : ∀ x y z k, (if z = k then (a ^ 2 + a * b * d + b ^ 2) * w (x, y) else 0) =
      if x = k then (1 - a * b) * w (y, z) else 0 := by
    obtain ⟨l, hl, w0, w1, w2, w3⟩ := exists_coform_eq hw
    intro x y z k
    have h1 := h x y z k
    rw [Fintype.sum_prod_type] at hd
    simp only [Fin.sum_univ_two, w0, w1, w2, w3] at hd
    fin_cases x <;> fin_cases y <;> fin_cases z <;> fin_cases k <;>
      simp [kauffman, w0, w1, w2, w3] at h1 ⊢ <;> clear h hw w0 w1 w2 w3 <;>
      generalize e (0, 0) = p at * <;> generalize e (0, 1) = q at * <;> generalize e (1, 0) = m at * <;>
      generalize e (1, 1) = n at * <;> grind
  have hl : a ^ 2 + a * b * d + b ^ 2 = 0 := by
    have k0 := key 0 0 1 1
    have k1 := key 0 1 1 1
    have n00 := hw 0 0
    simp only [Fin.sum_univ_two, Fin.isValue, Fin.reduceEq, ↓reduceIte] at k0 k1 n00
    linear_combination e (0, 0) * k0 + e (1, 0) * k1 - (a ^ 2 + a * b * d + b ^ 2) * n00
  have hab : a * b = 1 := by
    have k0 := key 0 0 0 0
    have k1 := key 0 0 1 0
    have n00 := hw 0 0
    simp only [Fin.sum_univ_two, Fin.isValue, Fin.reduceEq, ↓reduceIte, hl] at k0 k1 n00
    linear_combination e (0, 0) * k0 + e (1, 0) * k1 - (a * b - 1) * n00
  exact ⟨hab, by linear_combination hl - hd - d * hab⟩

/-- The identities behind `kauffman_commutes_scalar`: `p, q, m, n` are the values of the form, `D` is its determinant,
`u = a² D` and `v = b² D`. -/
theorem kauffman_certificate {y z t u v p q m n D : R} (hD : D = p * n - q * m) (hl : u + v = q ^ 2 + m ^ 2 - 2 * p * n)
    (huv : u * v = D ^ 2) (h1 : p * q * y + m * n * z = 0) (h2 : u * y - (q ^ 2 * y + n ^ 2 * z) = 0)
    (h3 : u * y + q * m * y + p * n * y + m * n * t = 0) (h4 : 2 * q * n * y + n ^ 2 * t = 0)
    (h5 : u * z - (p * q * t - q * m * z - p * n * z) = 0) (h6 : u * t - (q ^ 2 * t - 2 * q * n * z) = 0)
    (h7 : u * z - (p ^ 2 * y + m ^ 2 * z) = 0) (h8 : u * t - (2 * p * m * y + m ^ 2 * t) = 0)
    (h9 : p ^ 2 * t - 2 * p * m * z = 0) :
    D * (u - v) ^ 2 * y = 0 ∧ D * (u - v) ^ 2 * z = 0 ∧ D * (u - v) ^ 2 * t = 0 := by
  obtain rfl : v = q ^ 2 + m ^ 2 - 2 * p * n - u := by linear_combination hl
  subst hD
  have hu : u * (q ^ 2 + m ^ 2 - 2 * p * n - u) - (p * n - q * m) ^ 2 = 0 := by linear_combination huv
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (2 * q ^ 3 * n - 8 * q * m ^ 2 * n + 2 * m ^ 3 * n - 3 * p * q * n ^ 2 - 29 * p * m * n ^ 2 + 9
      * u * q * n + u * m * n) * h1 + (m ^ 4 + 2 * p * q ^ 2 * n - 8 * p * m ^ 2 * n - 2 * p ^ 2 * n ^ 2 - u * q ^ 2 -
      3 * u * m ^ 2 + 9 * u * p * n + 3 * u ^ 2) * h2 + (-q ^ 4 - 2 * q ^ 2 * m ^ 2 + q * m ^ 3 - m ^ 4 + p * m ^ 2 *
      n + 19 * p ^ 2 * n ^ 2 + 4 * u * q ^ 2 - u * q * m + 3 * u * m ^ 2 - 2 * u * p * n - 3 * u ^ 2) * h3 + (p * q ^
      3 + 2 * p * q ^ 2 * m + 2 * p * q * m ^ 2 + p * m ^ 3 - 2 * p ^ 2 * q * n - 2 * p ^ 2 * m * n - 5 * u * p * q -
      3 * u * p * m) * h4 + (-q * m * n ^ 2 + 2 * m ^ 2 * n ^ 2 - 2 * p * n ^ 3 - 4 * u * n ^ 2) * h5 + (-q ^ 2 * m *
      n - 2 * m ^ 3 * n + p * q * n ^ 2 + 3 * p * m * n ^ 2 + 3 * u * m * n) * h6 + (-q ^ 2 * n ^ 2 - 10 * q * m * n ^
      2 + m ^ 2 * n ^ 2 + 15 * p * n ^ 3 + 7 * u * n ^ 2) * h7 + (q * m ^ 2 * n - m ^ 3 * n + 2 * p * m * n ^ 2) * h8
      + (-17 * m * n ^ 3) * h9
  · linear_combination (5 * p * q ^ 3 - 2 * p * q ^ 2 * m + 4 * p * q * m ^ 2 + 5 * p * m ^ 3 - 9 * p ^ 2 * q * n - 15
      * p ^ 2 * m * n + 2 * u * p * q + 8 * u * p * m) * h1 + (4 * p ^ 2 * q ^ 2 - 2 * p ^ 2 * q * m + 4 * p ^ 2 * m ^
      2 - 4 * p ^ 3 * n + 7 * u * p ^ 2) * h2 + (-4 * p ^ 2 * m ^ 2 + 15 * p ^ 3 * n - 7 * u * p ^ 2) * h3 + (-q ^ 4 +
      q ^ 3 * m - 5 * p * q * m * n + u * q ^ 2 - u * q * m) * h5 + (p * q ^ 3 - p * q ^ 2 * m + 5 * p ^ 2 * m * n) *
      h6 + (q ^ 4 + q * m ^ 3 - 5 * p * q ^ 2 * n - 4 * p * m ^ 2 * n + 15 * p ^ 2 * n ^ 2 - u * q ^ 2 - u * q * m + 4
      * u * p * n) * h7 + (4 * m ^ 3 * n - 15 * p * m * n ^ 2 + 2 * u * m * n) * h9 + (2 * z * q * m) * hu
  · linear_combination (-2 * q ^ 4 - 4 * q ^ 2 * m ^ 2 + 4 * q * m ^ 3 + m ^ 4 + 8 * p * q ^ 2 * n - 4 * p * q * m * n
      - 27 * p * m ^ 2 * n - 2 * p ^ 2 * n ^ 2 + 6 * u * q ^ 2 + u * q * m + 8 * u * m ^ 2 - 4 * u ^ 2) * h1 + (-2 * p
      * q ^ 3 - 4 * p * q * m ^ 2 - p * m ^ 3 + 8 * p ^ 2 * q * n - 4 * p ^ 2 * m * n + 4 * u * p * q + u * p * m) *
      h2 + (-5 * p * q * m ^ 2 + p * m ^ 3 + 12 * p ^ 2 * m * n - u * p * m) * h3 + (5 * p ^ 2 * m ^ 2 - 4 * u * p ^
      2) * h4 + (-4 * m ^ 3 * n + 6 * p * m * n ^ 2 - u * m * n) * h5 + (q ^ 3 * m + 2 * q * m ^ 3 - p * q ^ 2 * n - 4
      * p * q * m * n - 2 * p * m ^ 2 * n + 4 * p ^ 2 * n ^ 2 - 3 * u * q * m + 3 * u * p * n) * h6 + (m ^ 3 * n - 2 *
      p * q * n ^ 2 + 12 * p * m * n ^ 2 + 5 * u * m * n) * h7 + (q * m ^ 3 - 5 * p * q * m * n - u * q * m + u * p *
      n) * h8 + (2 * q * m * n ^ 2 - 21 * m ^ 2 * n ^ 2 + 4 * p * n ^ 3 + 8 * u * n ^ 2) * h9

/-- A matrix `f` with `c (f ⊗ 1) = (1 ⊗ f) c` for `c = a + b (w ⊗ e)` is a scalar up to the factor `δ² - 4`, where `δ` is
the loop value of `w` and `e`. -/
theorem kauffman_commutes_scalar {a b : R} {w e : Fin 2 × Fin 2 → R} (hab : a * b = 1)
    (hw : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0) (hd : ∑ x, w x * e x = -(a ^ 2 + b ^ 2))
    {f : Fin 2 → Fin 2 → R} (h : ∀ i j k l, ∑ m, kauffman a b w e (i, j) (m, l) * f m k =
      ∑ m, f j m * kauffman a b w e (i, m) (k, l)) :
    ((∑ x, w x * e x) ^ 2 - 4) * f 0 1 = 0 ∧ ((∑ x, w x * e x) ^ 2 - 4) * f 1 0 = 0 ∧
      ((∑ x, w x * e x) ^ 2 - 4) * (f 1 1 - f 0 0) = 0 := by
  obtain ⟨k, hk, w0, w1, w2, w3⟩ := exists_coform_eq hw
  rw [hd]
  rw [Fintype.sum_prod_type] at hd
  simp only [Fin.sum_univ_two, w0, w1, w2, w3] at hd
  have e1 := h 0 0 0 0
  have e2 := h 0 0 0 1
  have e3 := h 0 0 1 0
  have e4 := h 0 0 1 1
  have e5 := h 0 1 0 0
  have e6 := h 0 1 0 1
  have e7 := h 1 0 0 0
  have e8 := h 1 0 1 0
  have e9 := h 1 1 0 0
  simp [kauffman, w0, w1, w2, w3] at e1 e2 e3 e4 e5 e6 e7 e8 e9
  clear h hw w0 w1 w2 w3
  generalize e (0, 0) = p at *
  generalize e (0, 1) = q at *
  generalize e (1, 0) = m at *
  generalize e (1, 1) = n at *
  generalize f 0 1 = y at *
  generalize f 1 0 = z at *
  obtain ⟨D, hD⟩ : ∃ D, D = p * n - q * m := ⟨_, rfl⟩
  rw [← hD] at hk
  have hc : a * b * (k * D) = 1 := by linear_combination a * b * hk + hab
  have fin : ∀ x, D * (a ^ 2 * D - b ^ 2 * D) ^ 2 * x = 0 → ((-(a ^ 2 + b ^ 2)) ^ 2 - 4) * x = 0 := fun x hx => by
    linear_combination k ^ 3 * hx - (a ^ 2 - b ^ 2) ^ 2 * x * (k ^ 2 * D ^ 2 + k * D + 1) * hk + 4 * x * (a * b + 1) * hab
  obtain ⟨g1, g2, g3⟩ := kauffman_certificate (y := y) (z := z) (t := f 1 1 - f 0 0) (u := a ^ 2 * D) (v := b ^ 2 * D) hD
    (by linear_combination D * hd - (2 * p * n - q ^ 2 - m ^ 2) * hk) (by linear_combination D ^ 2 * (a * b + 1) * hab)
    (by linear_combination a * D * e1 - (p * q * y + m * n * z) * hc)
    (by linear_combination -(a * D) * e2 + (q ^ 2 * y + n ^ 2 * z) * hc)
    (by linear_combination a * D * e3 - (q * m * y + p * n * y + m * n * (f 1 1 - f 0 0)) * hc)
    (by linear_combination a * D * e4 - (2 * q * n * y + n ^ 2 * (f 1 1 - f 0 0)) * hc)
    (by linear_combination -(a * D) * e5 + (p * q * (f 1 1 - f 0 0) - q * m * z - p * n * z) * hc)
    (by linear_combination -(a * D) * e6 + (q ^ 2 * (f 1 1 - f 0 0) - 2 * q * n * z) * hc)
    (by linear_combination a * D * e7 + (p ^ 2 * y + m ^ 2 * z) * hc)
    (by linear_combination a * D * e8 + (2 * p * m * y + m ^ 2 * (f 1 1 - f 0 0)) * hc)
    (by linear_combination -(a * D) * e9 - (p ^ 2 * (f 1 1 - f 0 0) - 2 * p * m * z) * hc)
  exact ⟨fin _ g1, fin _ g2, fin _ g3⟩

/-- The matrix `r • braiding q` is `r q + r (w ⊗ e)`, for a coform `w` that slides past a third strand for it and a form `e`
that satisfies a snake identity with `w`, if `q² - 1` is not a zero divisor. -/
theorem smul_braiding_eq_kauffman {q r : Rˣ} (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {w e : Fin 2 × Fin 2 → R}
    (hw : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0)
    (h : ∀ x y z k, ∑ m, ∑ n, ((r : R) * r * braidingPair q x y z m n k) * w (m, n) = if x = k then w (y, z) else 0) :
    (r : R) • braiding q = kauffman ((r : R) * q) r w e := by
  obtain ⟨w0, w3, w1⟩ := coform_of_slides h2 h
  obtain ⟨k, hk, k0, k1, k2, k3⟩ := exists_coform_eq hw
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have e3 : e (1, 1) = 0 := by linear_combination -(e (1, 1)) * hk + (e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0)) * (w0 - k0)
  have e0 : e (0, 0) = 0 := by linear_combination -(e (0, 0)) * hk + (e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0)) * (w3 - k3)
  rw [e0, e3] at hk
  have e1 : e (0, 1) = -(q * e (1, 0)) := by
    linear_combination -(e (0, 1) + q * e (1, 0)) * hk - (e (0, 1) * e (1, 0)) * (k1 + q * k2 - w1)
  rw [e1] at hk
  have hk' : k * e (1, 0) * e (1, 0) = ((q⁻¹ : Rˣ) : R) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * hk - k * e (1, 0) * e (1, 0) * hq
  funext ⟨i, j⟩ ⟨m, n⟩
  rw [Pi.smul_apply, Pi.smul_apply, braiding_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;> fin_cases m <;> fin_cases n <;>
    simp [kauffman, w0, w3, e0, e3, k1, k2, e1]
  · linear_combination (r : R) * q * hk
  · linear_combination -(r : R) * hk
  · linear_combination -(r : R) * hk
  · linear_combination (r : R) * hk'

end Coordinates

section Matrices

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- The matrix of `a + s (e ≫ g)` for a form `e` and a coform `g`. -/
theorem pairCoeff_add_smul (a s : R) (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) (e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R))
    (w : Fin 2 × Fin 2 → R) (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) :
    pairCoeff b (a • 𝟙 _ + s • (e ≫ g)) = kauffman a s w fun x => e.hom (b x.1 ⊗ₜ[R] b x.2) := by
  funext x y
  obtain ⟨x0, x1⟩ := x
  obtain ⟨e', he'⟩ : ∃ e' : Y ⊗[R] Y →ₗ[R] R, e' = e.hom := ⟨_, rfl⟩
  obtain ⟨g', hg'⟩ : ∃ g' : R →ₗ[R] Y ⊗[R] Y, g' = g.hom := ⟨_, rfl⟩
  have hw' : g' 1 = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l) := by rw [hg']; exact hw
  have hr : (b.tensorProduct b).repr (g' 1) (x0, x1) = w (x0, x1) := by
    rw [hw']
    simp only [Fin.sum_univ_two]
    fin_cases x0 <;> fin_cases x1 <;> simp
  have h1 : (a • 𝟙 (Y ⊗ Y) + s • (e ≫ g)).hom (b.tensorProduct b y) =
      (a • b.tensorProduct b y + s • g' (e' (b.tensorProduct b y)) : Y ⊗[R] Y) := by rw [he', hg']; rfl
  have h2 : g' (e' (b.tensorProduct b y)) = e' (b.tensorProduct b y) • g' 1 := by rw [← map_smul, smul_eq_mul, mul_one]
  have h3 : e' (b.tensorProduct b y) = e.hom (b y.1 ⊗ₜ[R] b y.2) := by rw [Module.Basis.tensorProduct_apply', he']; (try rfl)
  refine (congrArg (fun t => (b.tensorProduct b).repr t (x0, x1)) h1).trans ?_
  rw [h2, h3]
  simp only [map_add, map_smul, Finsupp.add_apply, Finsupp.smul_apply, hr, Module.Basis.repr_self, Finsupp.single_apply,
    smul_eq_mul, kauffman, mul_ite, mul_one, mul_zero, eq_comm (a := y), mul_comm (w (x0, x1))]

/-- An endomorphism `φ` of `Y` with `c (φ ⊗ 1) = (1 ⊗ φ) c`, in coordinates. -/
theorem sum_pairCoeff_of_natural {c : Y ⊗ Y ⟶ Y ⊗ Y} (φ : Y ⟶ Y) (h : φ ▷ Y ≫ c = c ≫ Y ◁ φ) (i j k l : Fin 2) :
    ∑ m, pairCoeff b c (i, j) (m, l) * b.repr (φ.hom (b k)) m = ∑ m, b.repr (φ.hom (b m)) j * pairCoeff b c (i, m) (k, l) := by
  obtain ⟨c', hc'⟩ : ∃ c' : Y ⊗[R] Y →ₗ[R] Y ⊗[R] Y, c' = c.hom := ⟨_, rfl⟩
  have h1 : c' (φ.hom (b k) ⊗ₜ[R] b l) = φ.hom.lTensor Y (c' (b k ⊗ₜ[R] b l)) := by
    rw [hc']; exact congrArg (fun t => t.hom (b k ⊗ₜ[R] b l)) h
  have h2 : ∀ k l, c' (b k ⊗ₜ[R] b l) = ∑ x, ∑ y, pairCoeff b c (x, y) (k, l) • (b x ⊗ₜ[R] b y) := fun k l => by
    rw [hc']; exact hom_tmul b c k l
  rw [h2] at h1
  conv_lhs at h1 => rw [← b.sum_repr (φ.hom (b k))]
  simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', map_sum, map_smul, h2, LinearMap.lTensor_tmul] at h1
  have h3 := congrArg (fun t => (b.tensorProduct b).repr t (i, j)) h1
  simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
    Module.Basis.tensorProduct_repr_tmul_apply, Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul] at h3
  simp only [Fin.sum_univ_two] at h3 ⊢
  fin_cases i <;> fin_cases j <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Fin.reduceEq, ↓reduceIte, mul_one, mul_zero,
      add_zero, zero_add] at h3 ⊢ <;>
    linear_combination h3

end Matrices

section Transcription

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C)

/-- Let `F` be a monoidal functor from a braided category to the modules over `R`, let `F X` be free of rank two, and let a
coform and a form on `X` satisfy a snake identity. If the image of the braiding of `X` is `a + s (form ≫ coform)`, then
`a s = 1`, and the loop value is `-(a² + s²)`. -/
theorem mul_eq_one_of_braiding (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X)
    (ev : X ⊗ X ⟶ 𝟙_ C) (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev)) :
    a * s = 1 ∧ ε F ≫ F.map (coev ≫ ev) ≫ η F = (-(a ^ 2 + s ^ 2)) • 𝟙 _ := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  have hk := pairCoeff_add_smul b a s (fibreCoform F X coev) (fibreForm F X ev) w hw
  rw [← hc] at hk
  obtain ⟨h1, h2⟩ := mul_eq_one_of_kauffman_slides (sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw)
    (fun x y z k => by
      have := sum_pairCoeff_of_coform_natural b _ (fibreCoform_natural F X coev) w hw x y z k
      rwa [hk] at this)
  refine ⟨h1, ?_⟩
  have h5 : ε F ≫ F.map (coev ≫ ev) ≫ η F = fibreCoform F X coev ≫ fibreForm F X ev := by simp [fibreCoform, fibreForm]
  rw [h5, coform_comp_form b _ _ w hw, h2]

/-- In the setting of `mul_eq_one_of_braiding`, let `δ = -(a² + s²)` be the loop value. If `δ² - 4` is not a zero divisor,
the image of every endomorphism of `X` is a scalar. -/
theorem existsUnique_map_eq_smul_of_braiding (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X)
    (ev : X ⊗ X ⟶ 𝟙_ C) (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev)) {δ : R}
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) (f : X ⟶ X) :
    ∃! r : R, (F.map f).hom = r • (1 : Module.End R (F.obj X)) := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  have hk := pairCoeff_add_smul b a s (fibreCoform F X coev) (fibreForm F X ev) w hw
  rw [← hc] at hk
  have hs := sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw
  obtain ⟨h1, h2⟩ := mul_eq_one_of_kauffman_slides hs (fun x y z k => by
    have := sum_pairCoeff_of_coform_natural b _ (fibreCoform_natural F X coev) w hw x y z k
    rwa [hk] at this)
  have hd : δ = -(a ^ 2 + s ^ 2) := by
    have h5 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
    rw [← h5 δ, ← hδ, (mul_eq_one_of_braiding F X b coev ev h hc).2, h5]
  have h6 : (∑ x, w x * (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2)) ^ 2 - 4 = δ ^ 2 - 4 := by rw [h2, hd]
  obtain ⟨φ, hφ⟩ : ∃ φ : Module.End R (F.obj X), φ = (F.map f).hom := ⟨_, rfl⟩
  obtain ⟨g1, g2, g3⟩ := kauffman_commutes_scalar h1 hs h2 (f := fun i j => b.repr (φ (b j)) i) (fun i j k l => by
    have := sum_pairCoeff_of_natural b (F.map f) (map_fibreEnd_braiding F X f) i j k l
    rwa [hk, ← hφ] at this)
  rw [h6] at g1 g2 g3
  have c0 : ∀ x : R, (δ ^ 2 - 4) * x = 0 → x = 0 := fun x hx => (mul_left_mem_nonZeroDivisors_eq_zero_iff h4).1 hx
  replace g1 := c0 _ g1
  replace g2 := c0 _ g2
  replace g3 := sub_eq_zero.1 (c0 _ g3)
  rw [← hφ]
  refine ⟨b.repr (φ (b 0)) 0, b.ext fun j => ?_, fun r hr => ?_⟩
  · rw [← b.sum_repr (φ (b j)), Fin.sum_univ_two]
    fin_cases j
    · simp [g2]
    · simp [g1, g3]
  · simp [hr]

/-- If the braiding of `X` has the matrix `r • braiding q`, and `q² - 1` is not a zero divisor, then the image of the braiding
is `r q + r (form ≫ coform)`. -/
theorem fibreEnd_braiding_eq {b : Module.Basis (Fin 2) R (F.obj X)} (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {q r : Rˣ}
    (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) :
    fibreEnd F X (β_ X X).hom = ((r : R) * q) • 𝟙 _ + (r : R) • (fibreForm F X ev ≫ fibreCoform F X coev) := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  refine pairCoeff_injective b (hc.trans ?_)
  rw [pairCoeff_add_smul b _ _ _ _ w hw]
  exact smul_braiding_eq_kauffman h2 (sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw)
    (slides_of_coform_natural b hc _ (fibreCoform_natural F X coev) w hw)

end Transcription

end MathlibExt.QuantumSL2
