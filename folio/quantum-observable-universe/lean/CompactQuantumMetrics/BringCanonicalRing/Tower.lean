import CompactQuantumMetrics.BringCanonicalRing.Basic
import CompactQuantumMetrics.BringCanonicalRing.PerfectForm

/-!
# The canonical ring of Bring's curve is free of rank six over `k[u, v]`

Put `u = x₃`, `v = x₄`. The equations `e₁ = e₂ = e₃ = 0` say that `x₀`, `x₁`, `x₂` are the three
roots of `T³ + h₁ T² + h₂ T + h₃`, where `h₁, h₂, h₃` are the complete symmetric functions of
`u, v`. So the ring is the splitting algebra of that cubic: adjoin a root `x₀`, then a root `x₁`
of the remaining quadratic (`equivTower`). A basis is `x₀ⁱ x₁ʲ`, `i < 3`, `j < 2`, and the
coefficient of `x₀² x₁` is a perfect form (`perfectForm_top`). Over any commutative ring.
-/

namespace QOU.BringCanonicalRing

open Polynomial

section Tower

variable {A : Type*} [CommRing A] (u v : A)

/-- The cubic with roots `x₀`, `x₁`, `x₂`. -/
noncomputable def cubic : A[X] :=
  X ^ 3 + C (u + v) * X ^ 2 + C (u ^ 2 + u * v + v ^ 2) * X +
    C (u ^ 3 + u ^ 2 * v + u * v ^ 2 + v ^ 3)

theorem monic_cubic : (cubic u v).Monic := by unfold cubic; monicity!

/-- The ring with one root `x₀` adjoined. -/
abbrev Step₁ : Type _ := AdjoinRoot (cubic u v)

/-- The root `x₀`. -/
noncomputable def r₀ : Step₁ u v := AdjoinRoot.root (cubic u v)

/-- The structure map of the first step. -/
noncomputable def ι₁ : A →+* Step₁ u v := AdjoinRoot.of (cubic u v)

/-- The quadratic with roots `x₁`, `x₂`. -/
noncomputable def quadratic : (Step₁ u v)[X] :=
  X ^ 2 + C (r₀ u v + ι₁ u v (u + v)) * X +
    C (r₀ u v ^ 2 + ι₁ u v (u + v) * r₀ u v + ι₁ u v (u ^ 2 + u * v + v ^ 2))

theorem monic_quadratic : (quadratic u v).Monic := by unfold quadratic; monicity!

/-- The ring with two roots `x₀`, `x₁` adjoined. -/
abbrev Step₂ : Type _ := AdjoinRoot (quadratic u v)

/-- The root `x₁`. -/
noncomputable def r₁ : Step₂ u v := AdjoinRoot.root (quadratic u v)

/-- The structure map of the second step. -/
noncomputable def ι₂ : Step₁ u v →+* Step₂ u v := AdjoinRoot.of (quadratic u v)

theorem r₀_rel : r₀ u v ^ 3 + ι₁ u v (u + v) * r₀ u v ^ 2 +
    ι₁ u v (u ^ 2 + u * v + v ^ 2) * r₀ u v +
    ι₁ u v (u ^ 3 + u ^ 2 * v + u * v ^ 2 + v ^ 3) = 0 := by
  have := AdjoinRoot.mk_self (f := cubic u v)
  conv at this => lhs; arg 2; unfold cubic
  simp only [map_add (AdjoinRoot.mk _), map_mul (AdjoinRoot.mk _), map_pow (AdjoinRoot.mk _),
    AdjoinRoot.mk_C, AdjoinRoot.mk_X] at this
  exact this

theorem r₁_rel : r₁ u v ^ 2 + ι₂ u v (r₀ u v + ι₁ u v (u + v)) * r₁ u v +
    ι₂ u v (r₀ u v ^ 2 + ι₁ u v (u + v) * r₀ u v + ι₁ u v (u ^ 2 + u * v + v ^ 2)) = 0 := by
  have := AdjoinRoot.mk_self (f := quadratic u v)
  conv at this => lhs; arg 2; unfold quadratic
  simp only [map_add (AdjoinRoot.mk _), map_mul (AdjoinRoot.mk _), map_pow (AdjoinRoot.mk _),
    AdjoinRoot.mk_C, AdjoinRoot.mk_X] at this
  exact this

/-- The coefficient of `x₀²`. -/
noncomputable def top₁ : Step₁ u v →+ A := rootCoeff (monic_cubic u v) 2

/-- The coefficient of `x₁`. -/
noncomputable def top₂ : Step₂ u v →+ Step₁ u v := rootCoeff (monic_quadratic u v) 1

theorem perfectForm_top₁ : PerfectForm (ι₁ u v) (top₁ u v) :=
  perfectForm_adjoinRoot_cubic _ _ _ (monic_cubic u v)

theorem perfectForm_top₂ : PerfectForm (ι₂ u v) (top₂ u v) :=
  perfectForm_adjoinRoot_quadratic _ _ (monic_quadratic u v)

/-- The coefficient of `x₀² x₁` is a perfect form on the splitting algebra. -/
theorem perfectForm_top : PerfectForm ((ι₂ u v).comp (ι₁ u v)) ((top₁ u v).comp (top₂ u v)) :=
  (perfectForm_top₁ u v).trans (perfectForm_top₂ u v)

theorem exists_step₁ (b : Step₁ u v) :
    ∃ a₀ a₁ a₂, b = ι₁ u v a₀ + ι₁ u v a₁ * r₀ u v + ι₁ u v a₂ * r₀ u v ^ 2 :=
  exists_adjoinRoot_cubic _ _ _ b

theorem exists_step₂ (b : Step₂ u v) : ∃ a₀ a₁, b = ι₂ u v a₀ + ι₂ u v a₁ * r₁ u v :=
  exists_adjoinRoot_quadratic _ _ b

theorem step₁_eq_zero {a₀ a₁ a₂ : A}
    (h : ι₁ u v a₀ + ι₁ u v a₁ * r₀ u v + ι₁ u v a₂ * r₀ u v ^ 2 = 0) :
    a₀ = 0 ∧ a₁ = 0 ∧ a₂ = 0 := adjoinRoot_cubic_eq_zero _ _ _ h

theorem step₂_eq_zero {a₀ a₁ : Step₁ u v} (h : ι₂ u v a₀ + ι₂ u v a₁ * r₁ u v = 0) :
    a₀ = 0 ∧ a₁ = 0 := adjoinRoot_quadratic_eq_zero _ _ h

theorem top₁_eq (a₀ a₁ a₂ : A) :
    top₁ u v (ι₁ u v a₀ + ι₁ u v a₁ * r₀ u v + ι₁ u v a₂ * r₀ u v ^ 2) = a₂ :=
  rootCoeff_cubic _ _ _ (monic_cubic u v) a₀ a₁ a₂

theorem top₂_eq (a₀ a₁ : Step₁ u v) : top₂ u v (ι₂ u v a₀ + ι₂ u v a₁ * r₁ u v) = a₁ :=
  rootCoeff_quadratic _ _ (monic_quadratic u v) a₀ a₁

/-- The coefficient of `x₀² x₁` on the basis `x₀ⁱ x₁ʲ`. -/
theorem top_monomial (i : Fin 3) (j : Fin 2) :
    top₁ u v (top₂ u v (ι₂ u v (r₀ u v ^ (i : ℕ)) * r₁ u v ^ (j : ℕ))) =
      if i = 2 ∧ j = 1 then 1 else 0 := by
  have h20 := fun a => top₂_eq u v a 0
  have h21 := fun a => top₂_eq u v 0 a
  have h10 := top₁_eq u v 1 0 0
  have h11 := top₁_eq u v 0 1 0
  have h12 := top₁_eq u v 0 0 1
  simp only [map_zero, map_one, zero_mul, one_mul, add_zero, zero_add] at h20 h21 h10 h11 h12
  fin_cases j
  · change top₁ u v (top₂ u v (ι₂ u v (r₀ u v ^ (i : ℕ)) * r₁ u v ^ 0)) = _
    rw [pow_zero, mul_one, h20, map_zero, if_neg (by simp)]
  · change top₁ u v (top₂ u v (ι₂ u v (r₀ u v ^ (i : ℕ)) * r₁ u v ^ 1)) = _
    rw [pow_one, h21]
    fin_cases i
    · change top₁ u v (r₀ u v ^ 0) = _
      rw [pow_zero, h10, if_neg (by simp)]
    · change top₁ u v (r₀ u v ^ 1) = _
      rw [pow_one, h11, if_neg (by simp)]
    · change top₁ u v (r₀ u v ^ 2) = _
      rw [h12, if_pos (by simp)]

end Tower

variable (k : Type*) [CommRing k]

/-- The parameter ring `k[u, v]`. -/
abbrev Param : Type _ := MvPolynomial (Fin 2) k

/-- The splitting algebra over `k[u, v]`. -/
abbrev Tower : Type _ := Step₂ (A := Param k) (MvPolynomial.X 0) (MvPolynomial.X 1)

/-- The structure map `k[u, v] → Tower k`. -/
noncomputable def towerMap : Param k →+* Tower k := (ι₂ _ _).comp (ι₁ _ _)

end QOU.BringCanonicalRing
