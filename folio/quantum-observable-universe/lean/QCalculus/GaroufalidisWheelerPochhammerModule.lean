import MathlibExt.QPochhammerTheta
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# QCalculus.GaroufalidisWheelerPochhammerModule — the infinite-Pochhammer modular q-holonomic module

-- Ref: [garoufalidis-wheeler-modular-q-holonomic] Theorem 1.5 (§1.5, p. 8); proof §4.1,
-- eqs. (153)–(164), pp. 31–32.

The q-difference equation (19) is `(1 − qt) f(qt) − f(t) = 0`. Its solution at `t = 0` is
`f⁽⁰⁾(t) = (qt; q)_∞` (156), its solution at `t = ∞` is `g⁽¹⁾(t) = θ(t; q)/((t⁻¹; q)_∞ (q; q)_∞)`
(161), and Theorem 1.5 says:

* the monodromy `M = V⁻¹U = f⁽⁰⁾/g⁽¹⁾` is the `1 × 1` identity (162);
* the two cocycles coincide, are modular, and
  `Ω_S(z, τ) = (ẽq ẽt; ẽq)_∞ / (qt; q)_∞` (163), which the paper identifies with
  `Φ_b(iz/b + ib/2 + 1/(2ib))⁻¹` (164).

**What is proved here, sorry-free.**

* `f0_solves`, `g1_solves`: both functions satisfy (19). The second uses the theta functional
  equation `MathlibExt.QPochhammerTheta.jacobiTheta_mul_q`, proved from the series.
* `monodromy_eq_one_iff`: at any `t` with `θ(t; q) ≠ 0`, `M(t) = 1` **iff** the Jacobi triple
  product holds at `t`. So the `M = (1)` clause of Theorem 1.5 *is* the triple product (46), which
  the paper uses as the definition of its theta function rather than proving.
* `monodromy_of_JTP`: the named hypothesis `JacobiTripleProduct` gives `M = 1` on the locus
  `θ(t; q) ≠ 0`, `t ≠ 0`, `0 < |q| < 1`.
* `f0_eq_g1_of_JTP`: `M = 1` forces `U = V`, so the two cocycles are built from one function.

**What is a named hypothesis.** `JacobiTripleProduct` (Mathlib does not have it), and
`OmegaSModular`: the meromorphic continuation of the explicit `Ω_S` of (163) in `z` for each
`τ ∈ ℂ ∖ (−∞, 0]`, with poles only in `ℤ_{≥0} + ℤ_{≥0} τ`. The paper itself defers the details of
that continuation to forthcoming work [31], and its identification with Faddeev's `Φ_b` needs `Φ_b`
on complex arguments, which the corpus has only for real ones
(`Transcendental/QCalculus/FaddeevPhiBRealIntegral.lean`).

§7c: the q-series are over `ℂ` with `|q| < 1`, as in the source.
-/

namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- The solution at `t = 0`, `f⁽⁰⁾(t; q) = (qt; q)_∞` (eq. (156)). -/
noncomputable def f0 (t q : ℂ) : ℂ := qPochInf (q * t) q

/-- The solution at `t = ∞`, `g⁽¹⁾(t; q) = θ(t; q) / ((t⁻¹; q)_∞ (q; q)_∞)` (eq. (161)). -/
noncomputable def g1 (t q : ℂ) : ℂ := jacobiTheta t q / (qPochInf t⁻¹ q * qPochInf q q)

/-- `f⁽⁰⁾` solves (19): `(1 − qt) f(qt) − f(t) = 0`. -/
theorem f0_solves (t : ℂ) {q : ℂ} (hq : ‖q‖ < 1) : (1 - q * t) * f0 (q * t) q - f0 t q = 0 := by
  rw [f0, f0, qPochInf_eq_mul_shift (q * t) hq]
  rw [show q * t * q = q * (q * t) by ring]
  ring

/-- `g⁽¹⁾` solves (19), for `t ≠ 0`, `0 < |q| < 1`, `qt ≠ 1`. -/
theorem g1_solves {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (h1 : q * t ≠ 1) :
    (1 - q * t) * g1 (q * t) q - g1 t q = 0 := by
  have hqt : q * t ≠ 0 := mul_ne_zero hq0 ht
  have hshift : qPochInf (q * t)⁻¹ q = (1 - (q * t)⁻¹) * qPochInf t⁻¹ q := by
    rw [qPochInf_eq_mul_shift _ hq]
    congr 2
    field_simp
  rw [g1, g1, jacobiTheta_mul_q ht hq0 hq, hshift]
  have hne : (1 : ℂ) - (q * t)⁻¹ ≠ 0 := by
    rw [sub_ne_zero]; intro h; apply h1; rw [eq_comm, inv_eq_one] at h; exact h
  by_cases hP : qPochInf t⁻¹ q * qPochInf q q = 0
  · rcases mul_eq_zero.mp hP with h | h <;> simp [h]
  · have hP' : (1 - (q * t)⁻¹) * qPochInf t⁻¹ q * qPochInf q q ≠ 0 := by
      rw [mul_assoc]; exact mul_ne_zero hne hP
    have h1' : q * t - 1 ≠ 0 := sub_ne_zero.mpr h1
    obtain ⟨hA, hB⟩ := mul_ne_zero_iff.mp hP
    rw [inv_eq_one_div] at hne ⊢
    field_simp
    ring

/-- The monodromy `M(t; q) = V⁻¹U = f⁽⁰⁾/g⁽¹⁾ = (qt; q)_∞ (t⁻¹; q)_∞ (q; q)_∞ / θ(t; q)` (162). -/
noncomputable def monodromy (t q : ℂ) : ℂ := f0 t q / g1 t q

theorem monodromy_eq (t q : ℂ) :
    monodromy t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q / jacobiTheta t q := by
  rw [monodromy, f0, g1, div_div_eq_mul_div, mul_assoc]

/-- **The `M = (1)` clause of Theorem 1.5 is the Jacobi triple product**, pointwise on
`θ(t; q) ≠ 0`. -/
theorem monodromy_eq_one_iff {t q : ℂ} (hθ : jacobiTheta t q ≠ 0) :
    monodromy t q = 1 ↔
      jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q := by
  rw [monodromy_eq, div_eq_one_iff_eq hθ, eq_comm]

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

/-- With `M = 1` the two fundamental solutions coincide, `U = V`, wherever `g⁽¹⁾ ≠ 0`; so the
two cocycles `Ω_U = (U|S)U⁻¹` and `Ω_V = (V|S)V⁻¹` are built from the same function. -/
theorem f0_eq_g1_of_JTP (h : JacobiTripleProduct) {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0)
    (hq : ‖q‖ < 1) (hθ : jacobiTheta t q ≠ 0) (hg : g1 t q ≠ 0) : f0 t q = g1 t q := by
  have hM := monodromy_of_JTP h t q ht hq0 hq hθ
  rwa [monodromy, div_eq_one_iff_eq hg] at hM

/-- `e(x) = exp(2πix)`. -/
noncomputable def e (x : ℂ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

/-- The explicit cocycle value at `S` (eq. (163)): with `q = e(τ)`, `t = e(z)`, `q̃ = e(−1/τ)`,
`t̃ = e(z/τ)`, `Ω_S(z, τ) = (q̃ t̃; q̃)_∞ / (qt; q)_∞`. -/
noncomputable def omegaS (z τ : ℂ) : ℂ :=
  qPochInf (e (-1 / τ) * e (z / τ)) (e (-1 / τ)) / qPochInf (e τ * e z) (e τ)

/-- **Modularity of `Ω_S`** (the "modular" clause of Theorem 1.5, after (164)): a function `F`
agreeing with (163) for `Im τ > 0`, meromorphic in `z` on all of `ℂ` for each `τ` in the cut
plane, with poles only at `z ∈ ℤ_{≥0} + ℤ_{≥0} τ`. Named hypothesis.

Cited result: modularqholonomicmodules#theorem:1.5 (cocycle part) -/
def OmegaSModular : Prop :=
  ∃ F : ℂ → ℂ → ℂ,
    (∀ z τ, 0 < τ.im → F z τ = omegaS z τ) ∧
    ∀ τ ∈ Complex.slitPlane,
      MeromorphicOn (fun z => F z τ) Set.univ ∧
      ∀ z, (∀ m n : ℕ, z ≠ m + n * τ) → AnalyticAt ℂ (fun w => F w τ) z

/-- **Theorem 1.5** of Garoufalidis–Wheeler, as proved here up to its two named inputs: the
monodromy is trivial and the cocycle `Ω_S` is modular.

Cited result: modularqholonomicmodules#theorem:1.5 -/
def GWTheorem15 : Prop := GWTheorem15Monodromy ∧ OmegaSModular

theorem GWTheorem15_of (hJ : JacobiTripleProduct) (hΩ : OmegaSModular) : GWTheorem15 :=
  ⟨monodromy_of_JTP hJ, hΩ⟩

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
