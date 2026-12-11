import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GammaPowEqProdBeta

/-!
# `isAlgebraic_exp_pi_rat`

One link of `QOU.Transcendental.Zeta.GammaGaussSpectralDual`:
Rohrlich–Lang in spectral-dual form: `Γ` monomials against Gauss monomials.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 isAlgebraic_exp_pi_rat
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- The **`Γ` monomial** `∏_a Γ(⟨a⟩)^{m(a)}` (real, arguments reduced to `[0, 1)`). -/
noncomputable def gammaMonomial (m : Monomial) : ℝ :=
  m.prod fun a k => Real.Gamma ((Int.fract a : ℚ) : ℝ) ^ k

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- The monomial lives at **level `N`**: every argument is `r / N` with `N ∤ r`. -/
def IsLevel (N : ℕ) (m : Monomial) : Prop :=
  ∀ a ∈ m.support, ∃ r : ℤ, a = (r : ℚ) / N ∧ ¬ (N : ℤ) ∣ r

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- The `Γ` monomial is **of Tate type with weight `w`**: `π^{-w} ∏ Γ(⟨a⟩)^{m(a)}` is algebraic. -/
def GammaTateType (m : Monomial) (w : ℚ) : Prop :=
  IsAlgebraic ℚ (((gammaMonomial m / Real.pi ^ ((w : ℚ) : ℝ) : ℝ)) : ℂ)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- **Deligne / Koblitz–Ogus (cited theorem).** A balanced monomial at level `N` is of Tate type,
with weight its constant weight `w_m(1)`. Deligne, *Hodge cycles on abelian varieties*
(LNM 900, 1982), via Koblitz–Ogus (1979). Not formalised: it needs absolute Hodge cycles. -/
class DeligneKoblitzOgus : Prop where
  tate_of_balanced : ∀ (N : ℕ) (m : Monomial), 0 < N → IsLevel N m → IsBalanced N m →
    GammaTateType m (weight m 1)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- **Rohrlich's conjecture in balanced form (named conjecture, open).** If a `Γ` monomial at
level `N` is algebraic times a rational power of `π`, then the monomial is balanced. It follows
from Rohrlich's conjecture on relations among `Γ` values (Lang 1978), since the standard
relations are balanced. No instance. -/
class RohrlichBalancedForm : Prop where
  balanced_of_tate : ∀ (N : ℕ) (m : Monomial), 0 < N → IsLevel N m →
    (∃ w : ℚ, GammaTateType m w) → IsBalanced N m

/-! ## The proved instance: reflection -/

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- `e^{iπq}` is a root of unity for rational `q`, hence algebraic. -/
theorem isAlgebraic_exp_pi_rat (q : ℚ) :
    IsAlgebraic ℚ (Complex.exp (Real.pi * q * Complex.I)) := by
  set z := Complex.exp (Real.pi * q * Complex.I)
  have hd : 0 < 2 * q.den := by positivity
  have hz : z ^ (2 * q.den) = 1 := by
    rw [← Complex.exp_nat_mul]
    have : ((2 * q.den : ℕ) : ℂ) * (Real.pi * q * Complex.I) =
        (q.num : ℂ) * (2 * Real.pi * Complex.I) := by
      have hq : (q : ℂ) = (q.num : ℂ) / (q.den : ℂ) := by
        rw [← Rat.cast_intCast, ← Rat.cast_natCast, ← Rat.cast_div, Rat.num_div_den]
      have hden : (q.den : ℂ) ≠ 0 := by exact_mod_cast q.den_ne_zero
      rw [hq]; push_cast; field_simp
    rw [this, Complex.exp_int_mul_two_pi_mul_I]
  exact ⟨Polynomial.X ^ (2 * q.den) - Polynomial.C 1, Polynomial.X_pow_sub_C_ne_zero hd 1,
    by simp [hz]⟩

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
