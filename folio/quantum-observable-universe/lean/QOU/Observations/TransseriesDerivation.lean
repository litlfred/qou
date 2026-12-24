import QOU.Observations.TransseriesDepthOne
import MathlibExt.AlienBridgeEquation
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Polynomial.Derivation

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

## The operators, identified (owner, 2026-12-22: "Identify all operators explicitly")

With `z = 1/h`: `dz act` is `∂_z` (`dz_mono`; `d/dh = -z²∂_z`, `ddh_mono_eq_dz`). Écalle's alien
derivations need the transseries parameter `σ` kept apart from `e^{-Az}`, so they are built over a
base ring `k` with `σ` in the coefficients (`R = k[σ]`):
* `dottedAlien D ω = coefDeriv (D ω)` is the dotted `Δ̇_ω`; with `D ω = stokesSigma S ℓ`
  (`S σ^{ℓ+1} d/dσ`) it is the right side of the bridge equation. It commutes with `∂_z`
  (`dz_dottedAlien_comm`), as Sauzin states after his (165).
* `undottedAlien D ω = e^{ωz} • Δ̇_ω` is `Δ_ω`, and `⁅∂_z, Δ_ω⁆ = ω Δ_ω` (`ecalleBridge`), which is
  Sauzin's (139), `Δ_ω ∂ = (∂ − ω) Δ_ω`.
The earlier `transBridge` is a weaker model (its `∂` is the action grading), kept as a second
consistency check of the `BridgeSystem` fields; it is not Écalle's operator.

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


/-! ### The operators identified explicitly (Écalle's bridge equation)

Write `z = 1/h`. A monomial `c e^{-a/h} hⁿ` is `c e^{-az} z^{-n}`.

* `dz act` is `∂_z`: `∂_z (e^{-az} z^{-n}) = -a e^{-az} z^{-n} - n e^{-az} z^{-n-1}` (`dz_mono`),
  and `d/dh = -z² ∂_z` (`ddh_mono_eq_dz`).
* Écalle's alien derivations need the transseries parameter `σ` as a variable of its own, apart
  from `e^{-Az}`; they are built in the next section, over a base ring `k` with `σ` in the
  coefficients.

What stays outside: that the formal `Δ̇_ω` here equals the analytic alien derivation of a given
resurgent function (Borel singularities, Stokes constants as numbers) is Écalle's theorem for
that function, cited behind `QOU/Transcendental/`, not proved here. -/

/-- `h` as a transseries. -/
noncomputable def hT : Trans V R := mono (0 : V) 1 1

/-- `∂_z`, `z = 1/h`. -/
noncomputable def dz (act : V →+ R) : Derivation R (Trans V R) (Trans V R) :=
  -(gradDeriv (actionChar act) + (hT : Trans V R) • gradDeriv powerChar)

theorem hT_mul_mono (a : V) (n : ℤ) (c : R) :
    (hT : Trans V R) * mono a n c = mono a (n + 1) c := by
  rw [hT, mono_mul, zero_add, one_mul, add_comm]

omit [AddCommGroup V] [IsOrderedAddMonoid V] in
theorem mono_neg (a : V) (n : ℤ) (c : R) : mono a n (-c) = -(mono a n c : Trans V R) := by
  simp [mono]

omit [AddCommGroup V] [IsOrderedAddMonoid V] in
theorem mono_zero (a : V) (n : ℤ) : mono a n (0 : R) = (0 : Trans V R) := by
  simp [mono]

omit [AddCommGroup V] [IsOrderedAddMonoid V] in
theorem smul_mono (r : R) (a : V) (n : ℤ) (c : R) :
    r • (mono a n c : Trans V R) = mono a n (r * c) := by
  ext x
  rw [HahnSeries.coeff_smul, smul_eq_mul]
  by_cases h : x = toLex (a, n)
  · subst h; simp [mono]
  · simp [mono, coeff_single_of_ne h]

/-- `∂_z (c e^{-az} z^{-n}) = -(act a) c e^{-az} z^{-n} - n c e^{-az} z^{-n-1}`. -/
theorem dz_mono (act : V →+ R) (a : V) (n : ℤ) (c : R) :
    dz act (mono a n c) = mono a n (-(act a * c)) + mono a (n + 1) (-((n : R) * c)) := by
  rw [dz, Derivation.neg_apply, Derivation.add_apply, Derivation.smul_apply, smul_eq_mul,
    gradDeriv_mono, gradDeriv_mono, hT_mul_mono, actionChar_toLex, powerChar_toLex,
    mono_neg, mono_neg, neg_add]

/-- `d/dh = -z² ∂_z`, on monomials. -/
theorem ddh_mono_eq_dz (act : V →+ R) (a : V) (n : ℤ) (c : R) :
    ddh act (mono a n c) = -((hInv : Trans V R) * hInv * dz act (mono a n c)) := by
  rw [ddh_mono, dz_mono, mul_add, mul_assoc, hInv_mul_mono, hInv_mul_mono, mul_assoc,
    hInv_mul_mono, hInv_mul_mono, mono_neg, mono_neg, neg_add, neg_neg, neg_neg,
    show n + 1 - 1 - 1 = n - 1 by ring, show n - 1 - 1 = n - 2 by ring]


/-! ### Écalle's alien derivations, with `σ` kept apart (Sauzin, arXiv:1405.0356, (139) and §29)

A one-parameter transseries is `Φ = Σ_k σ^k e^{-kAz} φ_k(z)`, with `σ` a parameter independent of
`z`. Here `σ` lives in the coefficient ring `R` (for instance `R = k[σ]`), and the derivations are
`k`-linear. For an `R`-derivation `D : Derivation k R R` that kills `k`, `coefDeriv D` applies `D`
to every coefficient.

* **Dotted:** `dottedAlien D ω := coefDeriv (D ω)`. With `D ω = S_ℓ σ^{ℓ+1} d/dσ` this is the right
  side of the bridge equation, `Δ̇_{ℓA} Φ = S_ℓ σ^{ℓ+1} ∂_σ Φ`. It **commutes with `∂_z`**
  (`dz_dottedAlien_comm`), as Sauzin states after (165).
* **Undotted:** `alien D ω := e^{ωz} • dottedAlien D ω`, i.e. `Δ_ω = e^{ωz} Δ̇_ω`. It satisfies
  Sauzin (139), `Δ_ω ∂ = (∂ − ω) Δ_ω`, i.e. `⁅∂_z, Δ_ω⁆ = ω Δ_ω` (`ecalleBridge`, weight `act ω`).

That these formal operators are the analytic alien derivations of a given resurgent function, with
given Stokes constants, is Écalle's theorem for that function; it stays cited. -/

section Ecalle

variable {k : Type*} [CommRing k] [Algebra k R]

/-- Grading derivation for a `k`-valued character, as a `k`-derivation. -/
def gradDerivK (χ : V ×ₗ ℤ →+ k) : Derivation k (Trans V R) (Trans V R) where
  toFun := gradMap ((algebraMap k R).toAddMonoidHom.comp χ)
  map_add' f g := by ext x; simp [mul_add]
  map_smul' c f := by
    ext x
    change algebraMap k R (χ x) * (c • f).coeff x = (c • gradMap _ f).coeff x
    rw [HahnSeries.coeff_smul, HahnSeries.coeff_smul, gradMap_coeff, Algebra.smul_def,
      Algebra.smul_def]
    simp only [RingHom.toAddMonoidHom_eq_coe, AddMonoidHom.coe_comp, AddMonoidHom.coe_coe,
      Function.comp_apply]
    ring
  map_one_eq_zero' := by
    ext x
    change algebraMap k R (χ x) * (1 : Trans V R).coeff x = 0
    rw [← single_zero_one]
    by_cases h : x = 0
    · subst h; simp
    · simp [h]
  leibniz' f g := by
    change gradMap _ (f * g) = f • gradMap _ g + g • gradMap _ f
    rw [gradMap_mul, smul_eq_mul, smul_eq_mul]

@[simp] theorem gradDerivK_coeff (χ : V ×ₗ ℤ →+ k) (f : Trans V R) (g : V ×ₗ ℤ) :
    (gradDerivK χ f).coeff g = algebraMap k R (χ g) * f.coeff g := rfl

/-- Apply a coefficient derivation to every coefficient. -/
def coefMap (D : Derivation k R R) (f : Trans V R) : Trans V R where
  coeff g := D (f.coeff g)
  isPWO_support' := f.isPWO_support.mono fun g hg => by
    intro h0; apply hg; simp [h0]

omit [AddCommGroup V] [IsOrderedAddMonoid V] in
theorem coefMap_support (D : Derivation k R R) (f : Trans V R) :
    (coefMap D f).support ⊆ f.support := fun g hg h0 => hg (by simp [coefMap, h0])

theorem coefMap_mul (D : Derivation k R R) (f g : Trans V R) :
    coefMap D (f * g) = f * coefMap D g + g * coefMap D f := by
  ext x
  change D ((f * g).coeff x) = _
  rw [coeff_add, coeff_mul, map_sum,
    coeff_mul_right' g.isPWO_support (coefMap_support D g), mul_comm g (coefMap D f),
    coeff_mul_left' f.isPWO_support (coefMap_support D f), ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ij _ => ?_
  rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]
  change _ = f.coeff ij.1 * D (g.coeff ij.2) + D (f.coeff ij.1) * g.coeff ij.2
  ring

/-- **`coefDeriv D`**: `D` applied coefficientwise, a `k`-derivation of `Trans V R`. -/
def coefDeriv (D : Derivation k R R) : Derivation k (Trans V R) (Trans V R) where
  toFun := coefMap D
  map_add' f g := by ext x; change D _ = D _ + D _; simp
  map_smul' c f := by ext x; change D _ = c • D _; simp
  map_one_eq_zero' := by
    ext x
    change D ((1 : Trans V R).coeff x) = 0
    rw [← single_zero_one]
    by_cases h : x = 0
    · subst h; simp
    · simp [h]
  leibniz' f g := by
    change coefMap D (f * g) = f • coefMap D g + g • coefMap D f
    rw [coefMap_mul, smul_eq_mul, smul_eq_mul]

@[simp] theorem coefDeriv_coeff (D : Derivation k R R) (f : Trans V R) (g : V ×ₗ ℤ) :
    (coefDeriv D f).coeff g = D (f.coeff g) := rfl

theorem coefDeriv_gradDerivK (D : Derivation k R R) (χ : V ×ₗ ℤ →+ k) (f : Trans V R) :
    coefDeriv D (gradDerivK χ f) = gradDerivK χ (coefDeriv D f) := by
  ext x
  simp only [coefDeriv_coeff, gradDerivK_coeff, Derivation.leibniz, Derivation.map_algebraMap,
    smul_eq_mul, mul_zero, add_zero]

theorem coefDeriv_hT (D : Derivation k R R) : coefDeriv D (hT : Trans V R) = 0 := by
  ext x
  rw [coefDeriv_coeff, hT, mono]
  by_cases h : x = toLex ((0 : V), (1 : ℤ))
  · subst h; simp
  · simp [coeff_single_of_ne h]

/-- `∂_z` (`z = 1/h`) as a `k`-derivation, with a `k`-valued action. -/
noncomputable def dzK (act : V →+ k) : Derivation k (Trans V R) (Trans V R) :=
  -(gradDerivK (actionChar act) + (hT : Trans V R) • gradDerivK powerChar)

/-- **The dotted alien derivation commutes with `∂_z`** (Sauzin, after (165)). -/
theorem dz_dottedAlien_comm (act : V →+ k) (D : Derivation k R R) (f : Trans V R) :
    dzK act (coefDeriv D f) = coefDeriv D (dzK act f) := by
  simp only [dzK, Derivation.neg_apply, Derivation.add_apply, Derivation.smul_apply, smul_eq_mul,
    map_neg, map_add, Derivation.leibniz, coefDeriv_hT, mul_zero, add_zero,
    coefDeriv_gradDerivK]

/-- Dotted alien derivation `Δ̇_ω` from coefficient data `D ω` (e.g. `S_ℓ σ^{ℓ+1} d/dσ`). -/
def dottedAlien (D : V → Derivation k R R) (ω : V) : Derivation k (Trans V R) (Trans V R) :=
  coefDeriv (D ω)

/-- Undotted alien derivation `Δ_ω = e^{ωz} Δ̇_ω`. -/
noncomputable def undottedAlien (D : V → Derivation k R R) (ω : V) :
    Derivation k (Trans V R) (Trans V R) :=
  (mono (-ω) 0 1 : Trans V R) • dottedAlien D ω

theorem gradDerivK_mono (χ : V ×ₗ ℤ →+ k) (a : V) (n : ℤ) (c : R) :
    gradDerivK χ (mono a n c : Trans V R) = mono a n (algebraMap k R (χ (toLex (a, n))) * c) := by
  ext y
  rw [gradDerivK_coeff, mono, mono]
  by_cases h : y = toLex (a, n)
  · subst h; simp
  · simp [coeff_single_of_ne h]

omit [AddCommGroup V] [IsOrderedAddMonoid V] in
theorem smulK_mono (r : k) (a : V) (n : ℤ) (c : R) :
    r • (mono a n c : Trans V R) = mono a n (algebraMap k R r * c) := by
  ext y
  rw [HahnSeries.coeff_smul, Algebra.smul_def, mono, mono]
  by_cases h : y = toLex (a, n)
  · subst h; simp
  · simp [coeff_single_of_ne h]

theorem dzK_mono_neg (act : V →+ k) (ω : V) :
    dzK act (mono (-ω) 0 1 : Trans V R) = act ω • (mono (-ω) 0 1 : Trans V R) := by
  rw [dzK, Derivation.neg_apply, Derivation.add_apply, Derivation.smul_apply, smul_eq_mul,
    gradDerivK_mono, gradDerivK_mono, actionChar_toLex, powerChar_toLex, Int.cast_zero, map_zero,
    zero_mul, mono_zero, mul_zero, add_zero, map_neg, map_neg, neg_mul, mono_neg, neg_neg,
    smulK_mono]

/-- **Écalle's bridge system, Sauzin (139):** `⁅∂_z, Δ_ω⁆ = (act ω) Δ_ω`. -/
noncomputable def ecalleBridge (act : V →+ k) (D : V → Derivation k R R) :
    AlienBridge.BridgeSystem k (Trans V R) V where
  ord := dzK act
  alien := undottedAlien D
  weight := act
  bridge ω f := by
    simp only [undottedAlien, dottedAlien, Derivation.smul_apply, smul_eq_mul,
      Derivation.leibniz, dzK_mono_neg, dz_dottedAlien_comm]
    simp only [Algebra.smul_def]
    ring

/-- On a monomial, `Δ̇_ω (c e^{-a/h} hⁿ) = (D ω c) e^{-a/h} hⁿ`: only `σ` moves. -/
theorem dottedAlien_mono (D : V → Derivation k R R) (ω a : V) (n : ℤ) (c : R) :
    dottedAlien D ω (mono a n c) = mono a n (D ω c) := by
  ext x
  rw [dottedAlien, coefDeriv_coeff, mono, mono]
  by_cases h : x = toLex (a, n)
  · subst h; simp
  · simp [coeff_single_of_ne h]

end Ecalle

/-! ### The explicit Stokes data: `D_ℓ = S · σ^{ℓ+1} d/dσ` on `R = k[σ]` -/

/-- `S σ^{ℓ+1} d/dσ` as a `k`-derivation of `k[σ]`. -/
noncomputable def stokesSigma {k : Type*} [CommRing k] (S : k) (ℓ : ℕ) :
    Derivation k (Polynomial k) (Polynomial k) :=
  (Polynomial.C S * Polynomial.X ^ (ℓ + 1)) • Polynomial.derivative'

/-- `S σ^{ℓ+1} d/dσ (σ^m) = S m σ^{m+ℓ}`: the bridge-equation action on the `m`-instanton sector. -/
theorem stokesSigma_X_pow {k : Type*} [CommRing k] (S : k) (ℓ m : ℕ) :
    stokesSigma S ℓ (Polynomial.X ^ m) =
      Polynomial.C (S * m) * Polynomial.X ^ (m + ℓ) := by
  rw [stokesSigma, Derivation.smul_apply, smul_eq_mul, Polynomial.derivative'_apply,
    Polynomial.derivative_X_pow]
  rcases m with _ | m
  · simp
  · rw [Polynomial.C_mul, Nat.add_sub_cancel]
    ring

end Trans

end QOU.Observations.TransseriesDerivation
