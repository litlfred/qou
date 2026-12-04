import QCalculus.GaroufalidisWheelerPochhammerModule
import QOU.Transcendental.MathlibExt.QPochhammerTheta
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Complex-Analytic Evaluation Layer of `GaroufalidisWheelerPochhammerModule` (§7c / `qou-dk7p`)

-- Source: Garoufalidis–Wheeler, *Modular q-holonomic modules*, Theorem 1.5 (§1.5, p. 8); proof §4.1,
-- eqs. (153)–(164), pp. 31–32.

Specialises the `[Field K]` Pochhammer–Jacobi monodromy algebra of
`QCalculus.GaroufalidisWheelerPochhammerModule` to `qPochInf` and `jacobiTheta` on `ℂ` (`|q| < 1`),
and states `OmegaSModular` and `GWTheorem15`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- The solution at `t = 0`, `f⁽⁰⁾(t; q) = (qt; q)_∞` (eq. (156)). -/
noncomputable def f0 (t q : ℂ) : ℂ := f0Alg qPochInf t q

/-- The solution at `t = ∞`, `g⁽¹⁾(t; q) = θ(t; q) / ((t⁻¹; q)_∞ (q; q)_∞)` (eq. (161)). -/
noncomputable def g1 (t q : ℂ) : ℂ := g1Alg qPochInf jacobiTheta t q

/-- `f⁽⁰⁾` solves (19): `(1 − qt) f(qt) − f(t) = 0`. -/
theorem f0_solves (t : ℂ) {q : ℂ} (hq : ‖q‖ < 1) : (1 - q * t) * f0 (q * t) q - f0 t q = 0 :=
  f0Alg_solves qPochInf t q (qPochInf_eq_mul_shift (q * t) hq)

/-- `g⁽¹⁾` solves (19), for `t ≠ 0`, `0 < |q| < 1`, `qt ≠ 1`. -/
theorem g1_solves {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (h1 : q * t ≠ 1) :
    (1 - q * t) * g1 (q * t) q - g1 t q = 0 :=
  g1Alg_solves qPochInf jacobiTheta ht hq0 h1
    (qPochInf_eq_mul_shift (q * t)⁻¹ hq) (jacobiTheta_mul_q ht hq0 hq)

/-- The monodromy `M(t; q) = V⁻¹U = f⁽⁰⁾/g⁽¹⁾` (eq. (162)). -/
noncomputable def monodromy (t q : ℂ) : ℂ := monodromyAlg qPochInf jacobiTheta t q

theorem monodromy_eq (t q : ℂ) :
    monodromy t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q / jacobiTheta t q :=
  monodromyAlg_eq qPochInf jacobiTheta t q

/-- **The `M = (1)` clause of Theorem 1.5 is the Jacobi triple product**, pointwise on
`θ(t; q) ≠ 0`. -/
theorem monodromy_eq_one_iff {t q : ℂ} (hθ : jacobiTheta t q ≠ 0) :
    monodromy t q = 1 ↔
      jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q :=
  monodromyAlg_eq_one_iff qPochInf jacobiTheta hθ

/-- The `M = (1)` clause of Theorem 1.5, on the locus where the fundamental solutions are
invertible. Cited result: modularqholonomicmodules#theorem:1.5 (monodromy part) -/
def GWTheorem15Monodromy : Prop :=
  ∀ t q : ℂ, t ≠ 0 → q ≠ 0 → ‖q‖ < 1 → jacobiTheta t q ≠ 0 → monodromy t q = 1

theorem monodromy_of_JTP (h : JacobiTripleProduct) : GWTheorem15Monodromy :=
  fun t q ht hq0 hq hθ => (monodromy_eq_one_iff hθ).mpr (h t q ht hq0 hq)

/-- Conversely, the monodromy clause gives the triple product wherever `θ ≠ 0`. -/
theorem JTP_of_monodromy (h : GWTheorem15Monodromy) {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0)
    (hq : ‖q‖ < 1) (hθ : jacobiTheta t q ≠ 0) :
    jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q :=
  (monodromy_eq_one_iff hθ).mp (h t q ht hq0 hq hθ)

/-- With `M = 1` the two fundamental solutions coincide, `U = V`, wherever `g⁽¹⁾ ≠ 0`. -/
theorem f0_eq_g1_of_JTP (h : JacobiTripleProduct) {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0)
    (hq : ‖q‖ < 1) (hθ : jacobiTheta t q ≠ 0) (hg : g1 t q ≠ 0) : f0 t q = g1 t q :=
  f0Alg_eq_g1Alg qPochInf jacobiTheta hθ hg (h t q ht hq0 hq)

/-- `e(x) = exp(2πix)`. -/
noncomputable def e (x : ℂ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

/-- The explicit cocycle value at `S` (eq. (163)). -/
noncomputable def omegaS (z τ : ℂ) : ℂ :=
  qPochInf (e (-1 / τ) * e (z / τ)) (e (-1 / τ)) / qPochInf (e τ * e z) (e τ)

/-- **Modularity of `Ω_S`** (named hypothesis).
Cited result: modularqholonomicmodules#theorem:1.5 (cocycle part) -/
def OmegaSModular : Prop :=
  ∃ F : ℂ → ℂ → ℂ,
    (∀ z τ, 0 < τ.im → F z τ = omegaS z τ) ∧
    ∀ τ ∈ Complex.slitPlane,
      MeromorphicOn (fun z => F z τ) Set.univ ∧
      ∀ z, (∀ m n : ℕ, z ≠ m + n * τ) → AnalyticAt ℂ (fun w => F w τ) z

/-- **Theorem 1.5** of Garoufalidis–Wheeler, up to its two named inputs.
Cited result: modularqholonomicmodules#theorem:1.5 -/
def GWTheorem15 : Prop := GWTheorem15Monodromy ∧ OmegaSModular

theorem GWTheorem15_of (hJ : JacobiTripleProduct) (hΩ : OmegaSModular) : GWTheorem15 :=
  ⟨monodromy_of_JTP hJ, hΩ⟩

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
