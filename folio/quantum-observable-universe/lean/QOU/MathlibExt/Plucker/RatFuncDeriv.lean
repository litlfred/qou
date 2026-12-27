import Mathlib.FieldTheory.RatFunc.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Derivation
import QOU.MathlibExt.DerivationLocalization

/-!
# The derivation `d/dx` on `K(x)`

For every commutative domain `K`, `d/dx` on `K[x]` extends to the fraction field `K(x)`
(`RatFunc.derivation`), and it is the only `K`-derivation of `K(x)` that sends `x` to `1`
(`RatFunc.eq_derivation`). Both are instances of the extension of a derivation to a localisation
(`Derivation.extendLocalization`, `Derivation.ext_of_isLocalization`), since `K(x)` is the
localisation of `K[x]` at its nonzero elements. The domain hypothesis is what makes `RatFunc K`
defined at all.

Over a field the derivative of `f` is also given by the quotient rule
`(p/q)' = (p'q - pq')/q²` on the reduced fraction `f = num / denom` (`RatFunc.formalDeriv`),
independent of the representation (`RatFunc.quotDeriv_eq`), and `RatFunc.derivation_apply` says
that the two agree. The quotient rule is stated over a field because `RatFunc.num` and
`RatFunc.denom` are: a reduced fraction needs the normalised gcd of `K[x]`.
-/

set_option autoImplicit false

open Polynomial

namespace RatFunc

section domain

variable (K : Type*) [CommRing K] [IsDomain K]

/-- **`d/dx` as a `K`-derivation of `K(x)`**, for every commutative domain `K`: the extension of
`d/dx` on `K[x]` to its localisation `K(x)`. -/
noncomputable def derivation : Derivation K (RatFunc K) (RatFunc K) :=
  ((Algebra.linearMap K[X] (RatFunc K)).compDer (derivative' (R := K))).extendLocalization
    (nonZeroDivisors K[X])

variable {K}

theorem derivation_algebraMap_polynomial (p : K[X]) :
    derivation K (algebraMap K[X] (RatFunc K) p) = algebraMap K[X] (RatFunc K) (derivative p) :=
  Derivation.extendLocalization_algebraMap _ _

theorem derivation_X : derivation K (algebraMap K[X] (RatFunc K) X) = 1 := by
  rw [derivation_algebraMap_polynomial, derivative_X, map_one]

theorem derivation_algebraMap (c : K) : derivation K (algebraMap K (RatFunc K) c) = 0 :=
  (derivation K).map_algebraMap c

/-- **Uniqueness of `d/dx`.** A `K`-derivation of `K(x)` that sends `x` to `1` is `d/dx`: on
`K[x]` a derivation is fixed by its value at `x`, and on `K(x)` by its values on `K[x]`. -/
theorem eq_derivation {D : Derivation K (RatFunc K) (RatFunc K)}
    (h : D (algebraMap K[X] (RatFunc K) X) = 1) : D = derivation K := by
  refine Derivation.ext_of_isLocalization (nonZeroDivisors K[X]) fun p => ?_
  have := congrArg (fun E : Derivation K K[X] (RatFunc K) => E p)
    (Polynomial.derivation_ext (D₁ := D.compAlgebraMap K[X])
      (D₂ := (derivation K).compAlgebraMap K[X]) (by
        simp only [Derivation.compAlgebraMap_apply, h, derivation_X]))
  simpa using this

end domain

section field

variable {K : Type*} [Field K]

local notation "ι" => algebraMap K[X] (RatFunc K)

/-- The quotient rule for `p / q`. -/
noncomputable def quotDeriv (p q : K[X]) : RatFunc K :=
  ι (derivative p * q - p * derivative q) / ι q ^ 2

theorem quotDeriv_eq {p q r s : K[X]} (hq : q ≠ 0) (hs : s ≠ 0) (h : p * s = r * q) :
    quotDeriv p q = quotDeriv r s := by
  have h' : derivative p * s + p * derivative s = derivative r * q + r * derivative q := by
    rw [← derivative_mul, ← derivative_mul, h]
  have hq' : ι q ≠ 0 := by simpa using hq
  have hs' : ι s ≠ 0 := by simpa using hs
  have key : (derivative p * q - p * derivative q) * s ^ 2 =
      (derivative r * s - r * derivative s) * q ^ 2 := by
    linear_combination (q * s) * h' - (q * derivative s + derivative q * s) * h
  rw [quotDeriv, quotDeriv, div_eq_div_iff (pow_ne_zero 2 hq') (pow_ne_zero 2 hs'), ← map_pow,
    ← map_pow, ← map_mul, ← map_mul, key]

theorem quotDeriv_of_eq (f : RatFunc K) {p q : K[X]} (hq : q ≠ 0) (hf : f = ι p / ι q) :
    quotDeriv f.num f.denom = quotDeriv p q := by
  refine quotDeriv_eq f.denom_ne_zero hq ?_
  have hq' : ι q ≠ 0 := by simpa using hq
  have hd : ι f.denom ≠ 0 := by simpa using f.denom_ne_zero
  have h1 : ι f.num / ι f.denom = ι p / ι q := f.num_div_denom.trans hf
  rw [div_eq_div_iff hd hq'] at h1
  exact (IsFractionRing.injective K[X] (RatFunc K)) (by rw [map_mul, map_mul]; linear_combination h1)

/-- The derivative of a rational function. -/
noncomputable def formalDeriv (f : RatFunc K) : RatFunc K := quotDeriv f.num f.denom

theorem deriv_eq (p : K[X]) {q : K[X]} (hq : q ≠ 0) : formalDeriv (ι p / ι q) = quotDeriv p q :=
  quotDeriv_of_eq _ hq rfl

theorem eq_div (f : RatFunc K) : f = ι f.num / ι f.denom := f.num_div_denom.symm

theorem quotDeriv_add {p q r s : K[X]} (hq : q ≠ 0) (hs : s ≠ 0) :
    quotDeriv (p * s + r * q) (q * s) = quotDeriv p q + quotDeriv r s := by
  have hq' : ι q ≠ 0 := by simpa using hq
  have hs' : ι s ≠ 0 := by simpa using hs
  simp only [quotDeriv, map_add, map_mul, map_sub, derivative_mul]
  rw [div_add_div _ _ (pow_ne_zero 2 hq') (pow_ne_zero 2 hs'),
    div_eq_div_iff (pow_ne_zero 2 (mul_ne_zero hq' hs'))
      (mul_ne_zero (pow_ne_zero 2 hq') (pow_ne_zero 2 hs'))]
  ring

theorem quotDeriv_mul {p q r s : K[X]} (hq : q ≠ 0) (hs : s ≠ 0) :
    quotDeriv (p * r) (q * s) = ι p / ι q * quotDeriv r s + ι r / ι s * quotDeriv p q := by
  have hq' : ι q ≠ 0 := by simpa using hq
  have hs' : ι s ≠ 0 := by simpa using hs
  simp only [quotDeriv, map_add, map_mul, map_sub, derivative_mul]
  rw [div_mul_div_comm, div_mul_div_comm,
    div_add_div _ _ (mul_ne_zero hq' (pow_ne_zero 2 hs')) (mul_ne_zero hs' (pow_ne_zero 2 hq')),
    div_eq_div_iff (pow_ne_zero 2 (mul_ne_zero hq' hs'))
      (mul_ne_zero (mul_ne_zero hq' (pow_ne_zero 2 hs')) (mul_ne_zero hs' (pow_ne_zero 2 hq')))]
  ring

theorem deriv_add (f g : RatFunc K) : formalDeriv (f + g) = formalDeriv f + formalDeriv g := by
  have hq := f.denom_ne_zero
  have hs := g.denom_ne_zero
  have hq' : ι f.denom ≠ 0 := by simpa using hq
  have hs' : ι g.denom ≠ 0 := by simpa using hs
  have e : f + g = ι (f.num * g.denom + g.num * f.denom) / ι (f.denom * g.denom) := by
    conv_lhs => rw [eq_div f, eq_div g]
    rw [div_add_div _ _ hq' hs']
    simp only [map_add, map_mul]
    ring
  rw [e, deriv_eq _ (mul_ne_zero hq hs), quotDeriv_add hq hs]
  rfl

theorem deriv_mul (f g : RatFunc K) : formalDeriv (f * g) = f * formalDeriv g + g * formalDeriv f := by
  have hq := f.denom_ne_zero
  have hs := g.denom_ne_zero
  have e : f * g = ι (f.num * g.num) / ι (f.denom * g.denom) := by
    conv_lhs => rw [eq_div f, eq_div g]
    rw [div_mul_div_comm, map_mul, map_mul]
  rw [e, deriv_eq _ (mul_ne_zero hq hs), quotDeriv_mul hq hs, ← eq_div f, ← eq_div g]
  rfl

theorem deriv_algebraMap (c : K) : formalDeriv (algebraMap K (RatFunc K) c) = 0 := by
  have e : algebraMap K (RatFunc K) c = ι (C c) / ι 1 := by
    rw [map_one, div_one, IsScalarTower.algebraMap_apply K K[X] (RatFunc K), Polynomial.algebraMap_eq]
  rw [e, deriv_eq _ one_ne_zero, quotDeriv]
  simp

theorem deriv_X : formalDeriv (ι X) = 1 := by
  have e : ι X = ι X / ι 1 := by rw [map_one, div_one]
  rw [e, deriv_eq _ one_ne_zero, quotDeriv]
  simp

theorem deriv_smul (c : K) (f : RatFunc K) : formalDeriv (c • f) = c • formalDeriv f := by
  rw [Algebra.smul_def, Algebra.smul_def, deriv_mul, deriv_algebraMap, mul_zero, add_zero]

/-- Over a field, `d/dx` is the quotient rule on the reduced fraction. -/
theorem derivation_apply (f : RatFunc K) : derivation K f = formalDeriv f := by
  let Q : Derivation K (RatFunc K) (RatFunc K) :=
    Derivation.mk' { toFun := formalDeriv, map_add' := deriv_add, map_smul' := deriv_smul }
      fun f g => by simp only [LinearMap.coe_mk, AddHom.coe_mk, smul_eq_mul]; exact deriv_mul f g
  exact (congrArg (fun E : Derivation K (RatFunc K) (RatFunc K) => E f)
    (eq_derivation (D := Q) deriv_X)).symm

end field

end RatFunc
