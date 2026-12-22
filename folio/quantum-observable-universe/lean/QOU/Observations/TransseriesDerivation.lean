import QOU.Observations.TransseriesDepthOne
import MathlibExt.AlienBridgeEquation
import Mathlib.RingTheory.Derivation.Basic

/-!
# QOU.Observations.TransseriesDerivation — `d/dh` on depth-one transseries, and a bridge system

Bean `qou-tr5s`, stage 2. Owner, 2026-12-22: *"Build transseries"*.

Stage 1 (`TransseriesDepthOne`) built `Trans V R = HahnSeries (V ×ₗ ℤ) R`, where `toLex (a, n)`
stands for the monomial `e^{-a/h} hⁿ`. This file adds the calculus.

## Grading derivations

For any additive character `χ : Γ →+ R` of the exponent group, multiplying the coefficient at `g`
by `χ g` is an `R`-derivation of `HahnSeries Γ R` (`gradDeriv`): the coefficient of a product at
`g` is a sum over `i + j = g`, and `χ g = χ i + χ j`. Two grading derivations commute
(`gradDeriv_comm`). Nothing is summed and no limit is taken.

## The Euler operator `h · d/dh`

Write the action as a scalar through an additive map `act : V →+ R` (the corpus reads a symbol such
as `Vol(4₁)` as an element of `V`, and `act` is where a model chooses its value). Then

  `h · d/dh (e^{-a/h} hⁿ) = act a · e^{-a/h} h^{n-1} + n · e^{-a/h} hⁿ`,

and `euler act := gradDeriv (power) + h⁻¹ • gradDeriv (act ∘ action)` is that operator, as a
derivation (`euler_mono`). `ddh act := h⁻¹ • euler act` is `d/dh` itself (`ddh_mono`).

## A bridge system on `Trans` (non-vacuity of `AlienBridge.BridgeSystem`)

Écalle's bridge equation `⁅∂, Δ_ω⁆ = ω · Δ_ω` is a field of `AlienBridge.BridgeSystem`. Here it has
a model on the transseries ring: take `∂ := gradDeriv (act ∘ action)` (the instanton-weight
operator) and `Δ_ω := e^{-ω/h} • gradDeriv (power)`, which raises the action by `ω`. The bridge
equation then holds with weight `act ω` (`transBridge`), and `Δ_ω` is not zero
(`transBridge_alien_ne_zero`). This shows the hypothesis is satisfiable on the ring it is meant
for; it does not claim that these `Δ_ω` are the alien derivations of any particular resurgent
function. That identification is analytic and stays behind `QOU/Transcendental/`.

No measured value enters. Generic commutative ring `R`; no fractions; no `sorry`.

-- Ref: [ecalle1981]
-- Ref: [sauzin2014]
-/

namespace QOU.Observations.TransseriesDerivation

open HahnSeries QOU.Observations.TransseriesDepthOne

section Grading

variable {Γ : Type*} [AddCommMonoid Γ] [PartialOrder Γ] [IsOrderedCancelAddMonoid Γ]
variable {R : Type*} [CommRing R]

/-- Multiply the coefficient at `g` by `χ g`. -/
def gradMap (χ : Γ →+ R) (f : HahnSeries Γ R) : HahnSeries Γ R where
  coeff g := χ g * f.coeff g
  isPWO_support' := f.isPWO_support.mono fun g hg => by
    intro h0
    apply hg
    simp [h0]

omit [IsOrderedCancelAddMonoid Γ] in
@[simp] theorem gradMap_coeff (χ : Γ →+ R) (f : HahnSeries Γ R) (g : Γ) :
    (gradMap χ f).coeff g = χ g * f.coeff g := rfl

omit [IsOrderedCancelAddMonoid Γ] in
theorem gradMap_support (χ : Γ →+ R) (f : HahnSeries Γ R) :
    (gradMap χ f).support ⊆ f.support := fun g hg h0 => hg (by simp [h0])

theorem gradMap_mul (χ : Γ →+ R) (f g : HahnSeries Γ R) :
    gradMap χ (f * g) = f * gradMap χ g + g * gradMap χ f := by
  ext x
  rw [gradMap_coeff, coeff_add, coeff_mul,
    coeff_mul_right' g.isPWO_support (gradMap_support χ g), mul_comm g (gradMap χ f),
    coeff_mul_left' f.isPWO_support (gradMap_support χ f), Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ij hij => ?_
  rw [Finset.mem_addAntidiagonal] at hij
  rw [gradMap_coeff, gradMap_coeff, ← hij.2.2, map_add]
  ring

/-- **The grading derivation** of a character `χ : Γ →+ R`. -/
def gradDeriv (χ : Γ →+ R) : Derivation R (HahnSeries Γ R) (HahnSeries Γ R) where
  toFun := gradMap χ
  map_add' f g := by ext x; simp [mul_add]
  map_smul' c f := by ext x; simp; ring
  map_one_eq_zero' := by
    ext x
    change χ x * (1 : HahnSeries Γ R).coeff x = 0
    rw [← single_zero_one]
    by_cases h : x = 0
    · subst h; simp
    · simp [h]
  leibniz' f g := by
    change gradMap χ (f * g) = f • gradMap χ g + g • gradMap χ f
    rw [gradMap_mul, smul_eq_mul, smul_eq_mul]

@[simp] theorem gradDeriv_coeff (χ : Γ →+ R) (f : HahnSeries Γ R) (g : Γ) :
    (gradDeriv χ f).coeff g = χ g * f.coeff g := rfl

theorem gradDeriv_single (χ : Γ →+ R) (g : Γ) (c : R) :
    gradDeriv χ (single g c) = single g (χ g * c) := by
  ext x
  rw [gradDeriv_coeff]
  by_cases h : x = g
  · subst h; simp
  · simp [coeff_single_of_ne h]

/-- Two grading derivations commute. -/
theorem gradDeriv_comm (χ ψ : Γ →+ R) (f : HahnSeries Γ R) :
    gradDeriv χ (gradDeriv ψ f) = gradDeriv ψ (gradDeriv χ f) := by
  ext x; simp only [gradDeriv_coeff]; ring

end Grading

section Trans

variable {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
variable {R : Type*} [CommRing R]

/-- The power of `h`: `toLex (a, n) ↦ n`. -/
def powerChar : V ×ₗ ℤ →+ R where
  toFun g := ((ofLex g).2 : R)
  map_zero' := by simp
  map_add' g g' := by
    change (((ofLex g).2 + (ofLex g').2 : ℤ) : R) = _
    push_cast; rfl

/-- The action read through `act`: `toLex (a, n) ↦ act a`. -/
def actionChar (act : V →+ R) : V ×ₗ ℤ →+ R where
  toFun g := act (ofLex g).1
  map_zero' := by simp
  map_add' g g' := by
    change act ((ofLex g).1 + (ofLex g').1) = _
    rw [map_add]

omit [LinearOrder V] [IsOrderedAddMonoid V] in
@[simp] theorem powerChar_toLex (a : V) (n : ℤ) :
    (powerChar (toLex (a, n)) : R) = (n : R) := rfl

omit [LinearOrder V] [IsOrderedAddMonoid V] in
@[simp] theorem actionChar_toLex (act : V →+ R) (a : V) (n : ℤ) :
    actionChar act (toLex (a, n)) = act a := rfl

/-- `h⁻¹` as a transseries. -/
noncomputable def hInv : Trans V R := mono (0 : V) (-1) 1

/-- **The Euler operator `h · d/dh`** on depth-one transseries. -/
noncomputable def euler (act : V →+ R) : Derivation R (Trans V R) (Trans V R) :=
  gradDeriv powerChar + (hInv : Trans V R) • gradDeriv (actionChar act)

/-- **`d/dh`** on depth-one transseries. -/
noncomputable def ddh (act : V →+ R) : Derivation R (Trans V R) (Trans V R) :=
  (hInv : Trans V R) • euler act

theorem gradDeriv_mono (χ : V ×ₗ ℤ →+ R) (a : V) (n : ℤ) (c : R) :
    gradDeriv χ (mono a n c) = mono a n (χ (toLex (a, n)) * c) :=
  gradDeriv_single χ _ c

theorem hInv_mul_mono (a : V) (n : ℤ) (c : R) :
    (hInv : Trans V R) * mono a n c = mono a (n - 1) c := by
  rw [hInv, mono_mul, zero_add, one_mul, neg_add_eq_sub]

/-- `h · d/dh (c e^{-a/h} hⁿ) = act a · c e^{-a/h} h^{n-1} + n · c e^{-a/h} hⁿ`. -/
theorem euler_mono (act : V →+ R) (a : V) (n : ℤ) (c : R) :
    euler act (mono a n c) = mono a (n - 1) (act a * c) + mono a n ((n : R) * c) := by
  rw [euler, Derivation.add_apply, Derivation.smul_apply, smul_eq_mul, gradDeriv_mono,
    gradDeriv_mono, hInv_mul_mono, powerChar_toLex, actionChar_toLex, add_comm]

/-- `d/dh (c e^{-a/h} hⁿ) = act a · c e^{-a/h} h^{n-2} + n · c e^{-a/h} h^{n-1}`. -/
theorem ddh_mono (act : V →+ R) (a : V) (n : ℤ) (c : R) :
    ddh act (mono a n c) = mono a (n - 2) (act a * c) + mono a (n - 1) ((n : R) * c) := by
  rw [ddh, Derivation.smul_apply, smul_eq_mul, euler_mono, mul_add, hInv_mul_mono,
    hInv_mul_mono, sub_sub, show (1 : ℤ) + 1 = 2 from rfl]

/-- The alien operator at `ω`: raise the action by `ω` after the power-grading derivation. -/
noncomputable def transAlien (ω : V) : Derivation R (Trans V R) (Trans V R) :=
  (mono ω 0 1 : Trans V R) • gradDeriv powerChar

/-- **A bridge system on `Trans`.** `∂` is the action-grading derivation, `Δ_ω` raises the action
by `ω`, and the bridge equation `⁅∂, Δ_ω⁆ = act ω · Δ_ω` holds. -/
noncomputable def transBridge (act : V →+ R) : AlienBridge.BridgeSystem R (Trans V R) V where
  ord := gradDeriv (actionChar act)
  alien := transAlien
  weight := act
  bridge ω f := by
    simp only [transAlien, Derivation.smul_apply, smul_eq_mul, Derivation.leibniz,
      gradDeriv_comm (actionChar act) powerChar f]
    rw [show (mono ω 0 1 : Trans V R) = single (toLex (ω, (0 : ℤ))) 1 from rfl, gradDeriv_single,
      actionChar_toLex, mul_one, Algebra.smul_def]
    have hs : (single (toLex (ω, (0 : ℤ))) (act ω) : Trans V R)
        = algebraMap R (Trans V R) (act ω) * single (toLex (ω, (0 : ℤ))) 1 := by
      simp [HahnSeries.algebraMap_apply, C_apply, single_mul_single]
    rw [hs]
    ring

theorem transAlien_mono (ω a : V) (n : ℤ) (c : R) :
    transAlien ω (mono a n c) = mono (ω + a) n ((n : R) * c) := by
  rw [transAlien, Derivation.smul_apply, smul_eq_mul, gradDeriv_mono, powerChar_toLex, mono_mul,
    zero_add, one_mul]

/-- Non-vacuity: `Δ_ω (h) = e^{-ω/h} h ≠ 0`. -/
theorem transBridge_alien_ne_zero [Nontrivial R] (act : V →+ R) (ω : V) :
    (transBridge act).alien ω (mono (0 : V) 1 (1 : R)) ≠ 0 := by
  change transAlien ω (mono (0 : V) 1 (1 : R)) ≠ 0
  rw [transAlien_mono, add_zero, Int.cast_one, mul_one, mono, Ne, single_eq_zero_iff]
  exact one_ne_zero

end Trans

end QOU.Observations.TransseriesDerivation
