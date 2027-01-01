import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The one-instanton field of Belavin, Polyakov, Schwartz and Tyupkin over a commutative ring

`A` is a commutative `R`-algebra with four derivations `∂ m`, four elements `x n` with
`∂ m (x n) = δ`, and `w` with `w (1 + x₀² + x₁² + x₂² + x₃²) = 1`. No division, limit or real
number is used.

The gauge field has values in the rank-three Lie algebra with the cross product as bracket,
`gauge a m = 2 w ∑ₙ η a m n · x n`, where `η` is the self-dual 't Hooft symbol.

* `field_eq`: its curvature is `-4 w² η a m n`.
* `affine`: the universal example, the ring `R[x₀, x₁, x₂, x₃, w] / (w (1 + |x|²) - 1)`.
* `affine_field_ne_zero`: there the curvature is not zero as soon as `4 ≠ 0` in `R`, and the
  gauge field is not constant (`affine_gauge_not_constant`, for `2 ≠ 0`).
* `field_selfDual`: so it is self-dual, `F₀₁ = F₂₃`, `F₀₂ = F₃₁`, `F₀₃ = F₁₂`.

Ref: [belavin-polyakov-schwartz-tyupkin1975]; the symbols `η` are those of 't Hooft (1976).
-/

set_option autoImplicit false

namespace AlgebraicBPST

/-- The self-dual 't Hooft symbol. -/
def eta : Fin 3 → Fin 4 → Fin 4 → ℤ :=
  ![![![0, 1, 0, 0], ![-1, 0, 0, 0], ![0, 0, 0, 1], ![0, 0, -1, 0]],
    ![![0, 0, 1, 0], ![0, 0, 0, -1], ![-1, 0, 0, 0], ![0, 1, 0, 0]],
    ![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, -1, 0, 0], ![-1, 0, 0, 0]]]

/-- Coordinates on four-space with the inverse `w` of `1 + |x|²`. -/
structure Chart (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] where
  /-- The partial derivatives. -/
  d : Fin 4 → Derivation R A A
  /-- The coordinates. -/
  x : Fin 4 → A
  /-- The inverse of `1 + |x|²`. -/
  w : A
  d_x : ∀ m n, d m (x n) = if m = n then 1 else 0
  w_mul : w * (1 + x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2) = 1

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] (c : Chart R A)

namespace Chart

/-- `∂ₘ w = -2 xₘ w²`. -/
theorem d_w (m : Fin 4) : c.d m c.w = -2 * c.x m * c.w ^ 2 := by
  have h := congrArg (c.d m) c.w_mul
  have hs : c.d m (1 + c.x 0 ^ 2 + c.x 1 ^ 2 + c.x 2 ^ 2 + c.x 3 ^ 2) = 2 * c.x m := by
    fin_cases m <;> simp [Derivation.leibniz_pow, c.d_x]
  rw [Derivation.leibniz, hs, Derivation.map_one_eq_zero] at h
  simp only [smul_eq_mul] at h
  linear_combination c.w * h - c.d m c.w * c.w_mul

/-- The gauge field. -/
def gauge (a : Fin 3) (m : Fin 4) : A :=
  2 * c.w * (eta a m 0 * c.x 0 + eta a m 1 * c.x 1 + eta a m 2 * c.x 2 + eta a m 3 * c.x 3)

/-- The curvature `∂ₘ Aₙ - ∂ₙ Aₘ + Aₘ × Aₙ`. -/
def field (a : Fin 3) (m n : Fin 4) : A :=
  c.d m (c.gauge a n) - c.d n (c.gauge a m) +
    (c.gauge (a + 1) m * c.gauge (a + 2) n - c.gauge (a + 2) m * c.gauge (a + 1) n)

theorem d_gauge (a : Fin 3) (m n : Fin 4) :
    c.d m (c.gauge a n) = 2 * c.w * eta a n m -
      4 * c.x m * c.w ^ 2 *
        (eta a n 0 * c.x 0 + eta a n 1 * c.x 1 + eta a n 2 * c.x 2 + eta a n 3 * c.x 3) := by
  have h2 : (2 : A) = ((2 : ℤ) : A) := by norm_num
  unfold gauge
  simp only [h2, Derivation.leibniz, map_add, Derivation.map_intCast, smul_eq_mul, c.d_x, c.d_w]
  fin_cases m <;> simp <;> ring

/-- **The curvature of the instanton.** -/
theorem field_eq (a : Fin 3) (m n : Fin 4) : c.field a m n = -4 * c.w ^ 2 * eta a m n := by
  have hw := c.w_mul
  unfold field
  rw [d_gauge, d_gauge]
  unfold gauge
  fin_cases a <;> fin_cases m <;> fin_cases n <;> simp [eta] <;>
    first
    | ring1
    | linear_combination (4 * c.w) * hw
    | linear_combination (-4 * c.w) * hw

/-- **Self-duality.** -/
theorem field_selfDual (a : Fin 3) :
    c.field a 0 1 = c.field a 2 3 ∧ c.field a 0 2 = c.field a 3 1 ∧
      c.field a 0 3 = c.field a 1 2 := by
  simp only [field_eq]
  fin_cases a <;> simp [eta]

end Chart

section Affine

open MvPolynomial

variable (R)

/-- `w (1 + |x|²) - 1`, with `w` the variable `none`. -/
noncomputable def relation : MvPolynomial (Option (Fin 4)) R :=
  X none * (1 + X (some 0) ^ 2 + X (some 1) ^ 2 + X (some 2) ^ 2 + X (some 3) ^ 2) - 1

/-- The coordinate ring of affine four-space with `1 + |x|²` inverted. -/
abbrev AffineRing : Type _ := MvPolynomial (Option (Fin 4)) R ⧸ Ideal.span {relation R}

/-- The quotient map. -/
noncomputable def proj : MvPolynomial (Option (Fin 4)) R →ₐ[R] AffineRing R :=
  Ideal.Quotient.mkₐ R (Ideal.span {relation R})

theorem proj_surjective : Function.Surjective (proj R) := Ideal.Quotient.mkₐ_surjective R _

theorem proj_eq_zero_iff (p : MvPolynomial (Option (Fin 4)) R) :
    proj R p = 0 ↔ relation R ∣ p :=
  Ideal.Quotient.eq_zero_iff_mem.trans Ideal.mem_span_singleton

/-- The partial derivatives on polynomials, with `∂ₘ w = -2 xₘ w²`. -/
noncomputable def partialPoly (m : Fin 4) :
    Derivation R (MvPolynomial (Option (Fin 4)) R) (MvPolynomial (Option (Fin 4)) R) :=
  mkDerivation R fun o => o.elim (-2 * X (some m) * X none ^ 2) fun n => if m = n then 1 else 0

theorem partialPoly_relation (m : Fin 4) :
    partialPoly R m (relation R) = -2 * X (some m) * X none * relation R := by
  unfold relation partialPoly
  simp only [map_sub, Derivation.leibniz, Derivation.leibniz_pow, map_add, mkDerivation_X,
    Derivation.map_one_eq_zero, smul_eq_mul, Option.elim]
  fin_cases m <;> simp <;> ring

theorem partialPoly_mem (m : Fin 4) (p : MvPolynomial (Option (Fin 4)) R)
    (hp : proj R p = 0) : proj R (partialPoly R m p) = 0 := by
  rw [proj_eq_zero_iff] at hp ⊢
  obtain ⟨s, rfl⟩ := hp
  rw [Derivation.leibniz, partialPoly_relation]
  refine Dvd.intro (partialPoly R m s + s * (-2 * X (some m) * X none)) ?_
  simp only [smul_eq_mul]; ring

/-- The universal chart. -/
noncomputable def affine : Chart R (AffineRing R) where
  d m := Derivation.liftOfSurjective (proj_surjective R) (partialPoly_mem R m)
  x n := proj R (X (some n))
  w := proj R (X none)
  d_x m n := by
    refine (Derivation.liftOfSurjective_apply _ _ _).trans ?_
    rw [partialPoly, mkDerivation_X]
    simp only [Option.elim]
    split_ifs
    · exact map_one _
    · exact map_zero _
  w_mul := by
    have h : proj R (relation R) = 0 := (proj_eq_zero_iff R _).mpr dvd_rfl
    have e : proj R (relation R) = proj R (X none) * (1 + proj R (X (some 0)) ^ 2 +
        proj R (X (some 1)) ^ 2 + proj R (X (some 2)) ^ 2 + proj R (X (some 3)) ^ 2) - 1 := by
      simp only [relation, map_sub, map_mul, map_add, map_pow, map_one]
    exact sub_eq_zero.mp (e.symm.trans h)

/-- The value at the origin. -/
noncomputable def origin : AffineRing R →ₐ[R] R :=
  Ideal.Quotient.liftₐ _ (aeval fun o : Option (Fin 4) => o.elim 1 fun _ => 0) fun p hp => by
    obtain ⟨s, rfl⟩ := Ideal.mem_span_singleton.mp hp
    simp [relation]

theorem origin_w : origin R (affine R).w = 1 :=
  (Ideal.Quotient.lift_mk _ _ _).trans (by simp)

/-- **The curvature is not zero.** -/
theorem affine_field_ne_zero (h4 : (4 : R) ≠ 0) : (affine R).field 0 0 1 ≠ 0 := by
  intro h
  rw [Chart.field_eq] at h
  have := congrArg (origin R) h
  have h1 : origin R (-4 * (affine R).w ^ 2 * ((eta 0 0 1 : ℤ) : AffineRing R)) = -4 := by
    simp only [map_mul, map_pow, origin_w, map_neg, map_ofNat, map_intCast]
    simp [eta]
  rw [h1, map_zero, neg_eq_zero] at this
  exact h4 this

/-- **The gauge field is not constant.** -/
theorem affine_gauge_not_constant (h2 : (2 : R) ≠ 0) :
    (affine R).d 1 ((affine R).gauge 0 0) ≠ 0 := by
  intro h
  rw [Chart.d_gauge] at h
  have hx : origin R ((affine R).x 1) = 0 := (Ideal.Quotient.lift_mk _ _ _).trans (by simp)
  have := congrArg (origin R) h
  simp only [map_sub, map_mul, map_pow, map_add, origin_w, hx, map_ofNat, map_intCast,
    map_zero] at this
  simp [eta] at this
  exact h2 this

end Affine

end AlgebraicBPST
