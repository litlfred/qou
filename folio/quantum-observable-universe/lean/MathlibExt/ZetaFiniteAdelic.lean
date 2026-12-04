import MathlibExt.PadicZetaKummer

/-!
# The finite-adelic half of `ζ`: one rational sequence, a compatible system at every prime

The adelic split of `ζ` (speculations remark `rem:rh-adelic-split`): the finite adeles
`𝔸_f = Ẑ ⊗ ℚ`, `Ẑ = lim ℤ/N = ∏_p ℤ_p`, carry everything that is algebraic; the real place
carries one archimedean cut (`QOU.Transcendental.Zeta.ArchimedeanExpCut`,
`QOU.Transcendental.Zeta.ArchimedeanGammaCut`).

This file packages the finite-place data, algebraically, as one structure per prime `p` and
admissible residue class `i` (`FiniteAdelicZetaData`):

* **The diagonal rational.** `globalZetaNeg k = −B_k / k`, i.e. `ζ(1 − k)`, is one rational
  number, the same at every place (`ℚ ↪ 𝔸_f` diagonally).
* **The Euler factor at `p`.** Along the class `k = i + (p − 1) n`, the value at `p` is
  `ζ*(1 − k) = (1 − p^{k−1}) · ζ(1 − k)` (`euler`).
* **The compatible system on the tower `ℚ / p^e ℤ_(p)`.** Kummer's congruences at every level
  (`kummer`; `MathlibExt.KummerAdams.kummerCongruence`, including `p ∣ k`).

The structure holds only the compatible system, which is algebra over `ℚ`. Its completion, the
unique continuous `ζ_{p,i} : ℤ_p → ℚ_p` with these values, is `PadicZetaKummer.padicZeta` (in `QOU.Transcendental.Zeta.PadicZetaKummer`)
(`padicZeta_natCast`, `padicZeta_unique`); that step is non-archimedean and stays in its own
module.

`finiteAdelicZetaData` builds the structure from those theorems for every prime `p` and every
admissible class. Every field is proved; no field is a hypothesis.

The link to Mathlib's `riemannZeta` is `PadicZetaKummer.zetaReg_eq_riemannZeta` (in `QOU.Transcendental.Zeta.PadicZetaKummer`); this file does
not use it, so it contains no analysis.

Sorry-free, axiom-free.
-/

namespace QOU.Infra.ZetaFiniteAdelic

open QOU.Infra.Kummer QOU.Infra.PadicZetaKummer

/-- `ζ(1 − k) = −B_k / k` as a rational number, independent of the place. -/
def globalZetaNeg (k : ℕ) : ℚ := -bernoulli k / k

/-- **The finite-adelic data of `ζ` at the prime `p` on the class `i`.** -/
structure FiniteAdelicZetaData (p i : ℕ) [Fact p.Prime] where
  /-- The values `ζ*(1 − k)` along `k = i + (p − 1) n`. -/
  value : ℕ → ℚ
  /-- The Euler factor at `p` removed from the diagonal rational `ζ(1 − k)`. -/
  euler : ∀ n, value n = (1 - (p : ℚ) ^ (weight p i n - 1)) * globalZetaNeg (weight p i n)
  /-- Kummer: a compatible system on the tower `ℚ / p^e ℤ_(p)`, every level `e ≥ 1`. -/
  kummer : ∀ e n n' : ℕ, 1 ≤ e → ((p : ℤ) ^ (e - 1)) ∣ ((n : ℤ) - n') →
    padicNorm p (value n - value n') ≤ ((p : ℚ)⁻¹) ^ e

variable {p i : ℕ} [Fact p.Prime]

/-- The regularised value is the diagonal rational with the Euler factor at `p` removed. -/
theorem zetaReg_eq_euler (k : ℕ) :
    zetaReg p k = (1 - (p : ℚ) ^ (k - 1)) * globalZetaNeg k := by
  unfold zetaReg globalZetaNeg
  ring

/-- **The finite-adelic data exist at every prime and every admissible class**, built from
Kummer's congruences (`KummerAdams.kummerCongruence`, every level, including `p ∣ k`). -/
noncomputable def finiteAdelicZetaData (hi : Admissible p i) : FiniteAdelicZetaData p i where
  value n := zetaReg p (weight p i n)
  euler n := zetaReg_eq_euler _
  kummer _ _ _ he hdiv := padicNorm_zetaReg_weight_sub_le hi he hdiv

/-- **One rational, every place.** Two primes `p, q` see the same diagonal value `ζ(1 − k)`:
their data differ only by their Euler factors. -/
theorem euler_quotient {q : ℕ} [Fact q.Prime] (k : ℕ) :
    (1 - (q : ℚ) ^ (k - 1)) * zetaReg p k = (1 - (p : ℚ) ^ (k - 1)) * zetaReg q k := by
  rw [zetaReg_eq_euler, zetaReg_eq_euler]
  ring

end QOU.Infra.ZetaFiniteAdelic
