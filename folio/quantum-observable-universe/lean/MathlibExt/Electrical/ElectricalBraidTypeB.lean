import MathlibExt.Electrical.ElectricalLieRankTwo
import Mathlib.Tactic.NoncommRing

/-!
# The star-triangle move of type `B` (Lam–Pylyavskyy, Proposition 5.7 and Remark 5.1)

Let `n`, `f` be elements of an algebra over a commutative ring with `n² = 0`, `f² = 0`,
`n f n = τ n` and `f n f = τ f`. Let `χ(x + y) = χ(x) χ(y)`, and put `u(t) = χ(t) (1 + t n)` and
`v(t) = 1 + t f`. Then

`u(t₁) v(t₂) u(t₃) v(t₄) = v(p₁) u(p₂) v(p₃) u(p₄)`,

where `p₁ = t₂ t₃² t₄ / π₂`, `p₂ = π₂ / π₁`, `p₃ = π₁² / π₂`, `p₄ = t₁ t₂ t₃ / π₁`,
`π₁ = t₁ t₂ + (t₁ + t₃) t₄ + τ t₁ t₂ t₃ t₄` and
`π₂ = t₁² t₂ + (t₁ + t₃)² t₄ + τ t₁ t₂ t₃ t₄ (t₁ + t₃)`, provided `π₁` and `π₂` are units
(`typeB_move`). For `τ = 1` this is Proposition 5.7: there `n = e - 1` for the generator `e` of type
`B₂`, acting on `R²` as in Lemma 5.4 (`gl2_relations`), and `χ` is the exponential function. The
parameter `τ` is that of Remark 5.1, and `τ = 0` is the relation of Berenstein and Zelevinsky.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 5.7 and Remark 5.1. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

namespace TypeB

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The denominator `π₁`. -/
def piOne (τ a b c d : R) : R := a * b + (a + c) * d + τ * a * b * c * d

/-- The denominator `π₂`. -/
def piTwo (τ a b c d : R) : R := a ^ 2 * b + (a + c) ^ 2 * d + τ * a * b * c * d * (a + c)

/-- The relations between the two square-zero elements. -/
structure SquareZeroPair (τ : R) (n f : A) : Prop where
  n_sq : n * n = 0
  f_sq : f * f = 0
  nfn : n * f * n = τ • n
  fnf : f * n * f = τ • f

theorem SquareZeroPair.symm {τ : R} {n f : A} (h : SquareZeroPair τ n f) : SquareZeroPair τ f n :=
  ⟨h.f_sq, h.n_sq, h.fnf, h.nfn⟩

/-- The product of four unipotent elements. -/
theorem prod_four {τ : R} {n f : A} (h : SquareZeroPair τ n f) (a b c d : R) :
    (1 + a • n) * (1 + b • f) * (1 + c • n) * (1 + d • f)
      = 1 + (a + c + τ * a * b * c) • n + (b + d + τ * b * c * d) • f
        + (a * b + a * d + c * d + τ * a * b * c * d) • (n * f) + (b * c) • (f * n) := by
  have h1 : (1 + a • n) * (1 + b • f) = 1 + a • n + b • f + (a * b) • (n * f) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; abel
  have h2 : (1 + c • n) * (1 + d • f) = 1 + c • n + d • f + (c * d) • (n * f) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; abel
  have e1 : n * (n * f) = 0 := by rw [← mul_assoc, h.n_sq, zero_mul]
  have e2 : f * (n * f) = τ • f := by rw [← mul_assoc, h.fnf]
  have e3 : n * f * f = 0 := by rw [mul_assoc, h.f_sq, mul_zero]
  have e4 : n * f * (n * f) = τ • (n * f) := by rw [← mul_assoc, h.nfn, smul_mul_assoc]
  rw [mul_assoc, h1, h2]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm, h.n_sq, h.f_sq, h.nfn, e1, e2,
    e3, e4, smul_zero, smul_smul]
  module

/-- The scalar parts agree. -/
theorem add_eq {τ a b c d i₁ : R} (h₁ : piOne τ a b c d * i₁ = 1) :
    piTwo τ a b c d * i₁ + a * b * c * i₁ = a + c := by
  rw [piOne] at h₁; rw [piTwo]
  linear_combination (a + c) * h₁

/-- **Lam–Pylyavskyy, Proposition 5.7 and Remark 5.1**: the star-triangle move of type `B`, over any
commutative ring.
Ref: [lam-pylyavskyy2015] Proposition 5.7. Cited result: arxiv-1103.3475v3#proposition:5.7 -/
theorem typeB_move {τ : R} {n f : A} (h : SquareZeroPair τ n f) (χ : R → R)
    (hχ : ∀ x y, χ (x + y) = χ x * χ y) {a b c d i₁ i₂ : R} (h₁ : piOne τ a b c d * i₁ = 1)
    (h₂ : piTwo τ a b c d * i₂ = 1) :
    (χ a • (1 + a • n)) * (1 + b • f) * (χ c • (1 + c • n)) * (1 + d • f)
      = (1 + (b * c ^ 2 * d * i₂) • f)
        * (χ (piTwo τ a b c d * i₁) • (1 + (piTwo τ a b c d * i₁) • n))
        * (1 + (piOne τ a b c d ^ 2 * i₂) • f)
        * (χ (a * b * c * i₁) • (1 + (a * b * c * i₁) • n)) := by
  have hl : (χ a • (1 + a • n)) * (1 + b • f) * (χ c • (1 + c • n)) * (1 + d • f)
      = χ (a + c) • ((1 + a • n) * (1 + b • f) * (1 + c • n) * (1 + d • f)) := by
    rw [hχ]; simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_comm (χ c)]
  have hr : ∀ p q r s : R, (1 + p • f) * (χ q • (1 + q • n)) * (1 + r • f) * (χ s • (1 + s • n))
      = χ (q + s) • ((1 + p • f) * (1 + q • n) * (1 + r • f) * (1 + s • n)) := fun p q r s => by
    rw [hχ]; simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_comm (χ s)]
  rw [hl, hr, add_eq h₁, prod_four h, prod_four h.symm]
  congr 1
  generalize hP : piOne τ a b c d = P at *
  generalize hQ : piTwo τ a b c d = Q at *
  rw [piOne] at hP
  rw [piTwo] at hQ
  have c1 : Q * i₁ * (P ^ 2 * i₂) = P := by
    linear_combination P ^ 2 * i₁ * h₂ + P * h₁
  have c2 : Q * i₁ + a * b * c * i₁ + τ * (Q * i₁) * (P ^ 2 * i₂) * (a * b * c * i₁)
      = a + c + τ * a * b * c := by
    linear_combination τ * (a * b * c * i₁) * c1 + τ * (a * b * c) * h₁ + (a + c) * h₁
      + (a + c) * i₁ * hP - i₁ * hQ
  have key : b * c ^ 2 * d + P ^ 2 + τ * (b * c ^ 2 * d) * P = (b + d + τ * b * c * d) * Q := by
    rw [← hP, ← hQ]; ring
  have key' : c * d + a * (b + d + τ * b * c * d) = P := by rw [← hP]; ring
  have c3 : b * c ^ 2 * d * i₂ + P ^ 2 * i₂ + τ * (b * c ^ 2 * d * i₂) * (Q * i₁) * (P ^ 2 * i₂)
      = b + d + τ * b * c * d := by
    linear_combination τ * (b * c ^ 2 * d * i₂) * c1 + (b + d + τ * b * c * d) * h₂ + i₂ * key
  have c4 : b * c ^ 2 * d * i₂ * (Q * i₁) + b * c ^ 2 * d * i₂ * (a * b * c * i₁)
      + P ^ 2 * i₂ * (a * b * c * i₁)
      + τ * (b * c ^ 2 * d * i₂) * (Q * i₁) * (P ^ 2 * i₂) * (a * b * c * i₁) = b * c := by
    linear_combination τ * (b * c ^ 2 * d * i₂) * (a * b * c * i₁) * c1 + b * c ^ 2 * d * i₁ * h₂
      + a * b * c * i₁ * i₂ * key + a * b * c * i₁ * (b + d + τ * b * c * d) * h₂
      + i₁ * b * c * key' + b * c * h₁
  rw [c1, c2, c3, c4]
  have c5 : a * b + a * d + c * d + τ * a * b * c * d = P := by rw [← hP]; ring
  rw [c5]
  abel

/-- The operators of the generators of type `B₂` on `R²`: `e - 1` and `f` satisfy the relations with
`τ = 1`. -/
theorem gl2_relations : SquareZeroPair (1 : R)
    (ElectricalB2.modelToEnd (ModelB2.gen R 0) - 1 : Module.End R (R × R))
    (ElectricalB2.modelToEnd (ModelB2.gen R 1)) := by
  constructor <;> refine LinearMap.ext fun p => Prod.ext ?_ ?_ <;>
    simp [ElectricalB2.modelToEnd_apply, ModelB2.gen, ModelB2.basis_apply]

end TypeB

end MathlibExt.Electrical
