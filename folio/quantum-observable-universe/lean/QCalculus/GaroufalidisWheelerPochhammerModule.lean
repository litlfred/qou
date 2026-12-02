import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Field.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# QCalculus.GaroufalidisWheelerPochhammerModule — algebraic q-Pochhammer difference module (`[CommRing R]` / `[Field K]`)

-- Ref: [garoufalidis-wheeler-modular-q-holonomic] Theorem 1.5 (§1.5, p. 8); proof §4.1,
-- eqs. (153)–(164), pp. 31–32.

Pure algebraic core (§7c / `qou-dk7p`) of `QCalculus/GaroufalidisWheelerPochhammerModule.lean`,
with **zero** complex-analytic or transcendental imports (`0` `Complex.exp`, `0` `Real.pi`,
`0` `MeromorphicOn`, `0` `QPochhammerTheta`):

1. **Over `[CommRing R]` (`qPochFin`, `qPochFin_shift`, `qPochFin_solves_residual`):**
   Finite Pochhammer `(x; q)_k = ∏_{i < k} (1 - x q^i)` satisfies the multiplicative shift
   `(1 - x) (q x; q)_k = (1 - x q^k) (x; q)_k`, so `(q t; q)_k` solves `(1 - qt) f(qt) - f(t) = 0`
   modulo `q^{k+1} t` (`0` `noncomputable`, `0` division).
2. **Over `[Field K]` (`f0Alg`, `g1Alg`, `f0Alg_solves`, `g1Alg_solves`, `monodromyAlg_eq_one_iff`,
   `f0Alg_eq_g1Alg`):**
   For any `poch theta : K → K → K` satisfying the algebraic 1-step shift laws
   `poch x q = (1 - x) * poch (q * x) q` and `theta (q * t) q = -(t⁻¹ * theta t q)`, both
   `f⁽⁰⁾(t) = poch (qt) q` and `g⁽¹⁾(t) = theta t q / (poch t⁻¹ q · poch q q)` solve
   `(1 - qt) f(qt) - f(t) = 0`, and the monodromy `M(t) = f⁽⁰⁾(t) / g⁽¹⁾(t)` equals `1` if and only
   if the Jacobi triple product relation `theta t q = poch (qt) q · poch t⁻¹ q · poch q q` holds.

The complex-analytic instantiation (`qPochInf`, `jacobiTheta`, `omegaS`, `OmegaSModular`,
`GWTheorem15`) lives in `QOU/Transcendental/QCalculus/GaroufalidisWheelerPochhammerModuleReal.lean`.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

section CommRingPochhammer

variable {R : Type*} [CommRing R]

/-- Computable finite `q`-Pochhammer symbol `(x; q)_k = ∏_{i < k} (1 - x q^i)` over `[CommRing R]`. -/
def qPochFin (x q : R) (k : ℕ) : R :=
  ∏ i ∈ Finset.range k, (1 - x * q ^ i)

/-- One-step `q`-shift identity `(1 - x) (q x; q)_k = (1 - x q^k) (x; q)_k` over `[CommRing R]`. -/
theorem qPochFin_shift (x q : R) (k : ℕ) :
    (1 - x) * qPochFin (q * x) q k = (1 - x * q ^ k) * qPochFin x q k := by
  induction k with
  | zero => simp [qPochFin]
  | succ k ih =>
    simp only [qPochFin, Finset.prod_range_succ] at ih ⊢
    calc (1 - x) * ((∏ i ∈ Finset.range k, (1 - q * x * q ^ i)) * (1 - q * x * q ^ k))
        = ((1 - x) * ∏ i ∈ Finset.range k, (1 - q * x * q ^ i)) * (1 - q * x * q ^ k) := by ring
      _ = ((1 - x * q ^ k) * ∏ i ∈ Finset.range k, (1 - x * q ^ i)) * (1 - q * x * q ^ k) := by
          rw [ih]
      _ = (1 - x * q ^ (k + 1)) * ((∏ i ∈ Finset.range k, (1 - x * q ^ i)) * (1 - x * q ^ k)) := by
          rw [pow_succ]; ring

/-- Exact `q^{k+1}` residual of the truncated `t = 0` solution `(qt; q)_k` in eq. (19) over `[CommRing R]`. -/
theorem qPochFin_solves_residual (t q : R) (k : ℕ) :
    (1 - q * t) * qPochFin (q * (q * t)) q k - qPochFin (q * t) q k =
      -(q ^ (k + 1) * t) * qPochFin (q * t) q k := by
  rw [qPochFin_shift (q * t) q k, pow_succ]
  ring

/-- **Divided-power `q`-exponential recurrence residual (`_phi_q_util.phi_q` algebraic core):**
Over any `[CommRing R]`, if `c : ℕ → R` satisfies the divided-power recurrence
`(1 - p ^ (n + 1)) * c (n + 1) = p * c n`, then the degree-`N` polynomial
`S_N(z) = ∑_{n ≤ N} c n * z ^ n` satisfies the compact `q`-dilogarithm `q`-difference equation
`(1 - p z) Φ(z) = Φ(p z)` up to the single degree-`(N + 1)` monomial `- p * c N * z ^ (N + 1)`. -/
theorem qExp_divided_power_qdiff_trunc (p z : R) (c : ℕ → R)
    (hc : ∀ n, (1 - p ^ (n + 1)) * c (n + 1) = p * c n) (N : ℕ) :
    (1 - p * z) * (∑ n ∈ Finset.range (N + 1), c n * z ^ n) -
        (∑ n ∈ Finset.range (N + 1), c n * (p * z) ^ n) =
      -(p * c N * z ^ (N + 1)) := by
  induction N with
  | zero =>
    rw [show 0 + 1 = 1 from rfl, Finset.sum_range_one, Finset.sum_range_one]
    ring
  | succ N ih =>
    rw [Finset.sum_range_succ _ (N + 1), Finset.sum_range_succ _ (N + 1), mul_pow,
      pow_succ z (N + 1)]
    linear_combination ih + z ^ (N + 1) * hc N

end CommRingPochhammer

section FieldMonodromy

variable {K : Type*} [Field K]

/-- Algebraic `t = 0` solution `f⁽⁰⁾(t; q) = poch(qt; q)` (eq. (156)). -/
def f0Alg (poch : K → K → K) (t q : K) : K := poch (q * t) q

/-- Algebraic `t = ∞` solution `g⁽¹⁾(t; q) = theta(t; q) / (poch(t⁻¹; q) poch(q; q))` (eq. (161)). -/
def g1Alg (poch theta : K → K → K) (t q : K) : K := theta t q / (poch t⁻¹ q * poch q q)

/-- `f⁽⁰⁾` solves `(1 − qt) f(qt) − f(t) = 0` from the Pochhammer 1-step shift over `[Field K]`. -/
theorem f0Alg_solves (poch : K → K → K) (t q : K)
    (hshift : poch (q * t) q = (1 - q * t) * poch (q * t * q) q) :
    (1 - q * t) * f0Alg poch (q * t) q - f0Alg poch t q = 0 := by
  rw [f0Alg, f0Alg, hshift, show q * t * q = q * (q * t) by ring]
  ring

/-- `g⁽¹⁾` solves `(1 − qt) g(qt) − g(t) = 0` from the Pochhammer and Jacobi-theta shift laws over `[Field K]`. -/
theorem g1Alg_solves (poch theta : K → K → K) {t q : K} (ht : t ≠ 0) (hq0 : q ≠ 0)
    (h1 : q * t ≠ 1)
    (hpoch : poch (q * t)⁻¹ q = (1 - (q * t)⁻¹) * poch ((q * t)⁻¹ * q) q)
    (htheta : theta (q * t) q = -theta t q / (q * t)) :
    (1 - q * t) * g1Alg poch theta (q * t) q - g1Alg poch theta t q = 0 := by
  have hqt : q * t ≠ 0 := mul_ne_zero hq0 ht
  have hshift : poch (q * t)⁻¹ q = (1 - (q * t)⁻¹) * poch t⁻¹ q := by
    rw [hpoch]; congr 2; field_simp
  rw [g1Alg, g1Alg, htheta, hshift]
  have hne : (1 : K) - (q * t)⁻¹ ≠ 0 := by
    rw [sub_ne_zero]; intro h; apply h1; rw [eq_comm, inv_eq_one] at h; exact h
  by_cases hP : poch t⁻¹ q * poch q q = 0
  · rcases mul_eq_zero.mp hP with h | h <;> simp [h]
  · obtain ⟨hA, hB⟩ := mul_ne_zero_iff.mp hP
    have h1' : -1 + q * t ≠ 0 := by intro e; exact h1 (by linear_combination e)
    have h1'' : q * t - 1 ≠ 0 := sub_ne_zero.mpr h1
    rw [inv_eq_one_div] at hne ⊢
    field_simp
    ring

/-- Algebraic monodromy `M(t; q) = f⁽⁰⁾ / g⁽¹⁾` (eq. (162)). -/
def monodromyAlg (poch theta : K → K → K) (t q : K) : K :=
  f0Alg poch t q / g1Alg poch theta t q

theorem monodromyAlg_eq (poch theta : K → K → K) (t q : K) :
    monodromyAlg poch theta t q = poch (q * t) q * poch t⁻¹ q * poch q q / theta t q := by
  rw [monodromyAlg, f0Alg, g1Alg, div_div_eq_mul_div, mul_assoc]

/-- **Pointwise equivalence of `M = 1` and the Jacobi triple product over `[Field K]`.** -/
theorem monodromyAlg_eq_one_iff (poch theta : K → K → K) {t q : K} (hθ : theta t q ≠ 0) :
    monodromyAlg poch theta t q = 1 ↔
      theta t q = poch (q * t) q * poch t⁻¹ q * poch q q := by
  rw [monodromyAlg_eq, div_eq_one_iff_eq hθ, eq_comm]

theorem f0Alg_eq_g1Alg (poch theta : K → K → K) {t q : K}
    (hθ : theta t q ≠ 0) (hg : g1Alg poch theta t q ≠ 0)
    (hJTP : theta t q = poch (q * t) q * poch t⁻¹ q * poch q q) :
    f0Alg poch t q = g1Alg poch theta t q := by
  have hM := (monodromyAlg_eq_one_iff poch theta hθ).mpr hJTP
  rwa [monodromyAlg, div_eq_one_iff_eq hg] at hM

end FieldMonodromy

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
