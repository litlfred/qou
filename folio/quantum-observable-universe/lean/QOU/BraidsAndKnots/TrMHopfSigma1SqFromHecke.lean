import HeckeTemperleyLieb.MarkovTraceUnique
import HeckeTemperleyLieb.HeckeRankTwoMarkov
import Mathlib.Tactic.FieldSimp

/-!
# `tr_M(σ₁²)` computed from the Hecke relation and the Markov property

Owner ruling 2026-12-11 ("Formalise now"). The older module
`BraidKnotOctonion/TrMHopfSigma1SqClosedForm.lean` stores the value of `tr_M(σ₁²)` as a class
field. This module computes it on the presented Iwahori–Hecke tower
`QOU.SchurWeyl.Hecke K q qi n` (a `RingQuot` of the free algebra by the quadratic, braid and
far-commutation relations), for **every** Markov trace family on that tower.

* `trM_sigma0_sq` — on every level `H_{m+2}(q) = Hecke K q qi (m+1)`, and for every
  `MarkovTraceFamily` with parameter `z`,
  `tr(σ₁²) = (q - qi)·z + q·qi`.
  The proof uses the quadratic relation (`σ_quadratic`), linearity, `tr 1 = 1`, the Markov
  axiom at the bottom level (`param_eq`: `tr(σ₁) = z`), and the consistency axiom `tr_incl`
  to move up the tower. Nothing about the value is assumed.
* `trM_sigma0_sq_conventionD` — over a field, with `qi = q⁻¹` and the convention-D parameter
  `z = q³/(q²+1)`, the value is `(q⁴ + 1)/(q² + 1)` on every level.
* `trM_sigma0_sq_level_independent` — the value does not depend on the level.
* `hecke2_trace_sigma_sq_conventionD` — non-vacuity at the first level: the concrete Ocneanu
  trace on the rank-two Hecke algebra `R[σ]/(σ² = hσ + 1)` takes this value.

## What is not proved here

The existence of a Markov trace family on the whole tower for a general parameter `z`
(Ocneanu's theorem, [jones1987]) is not formalised in this repository: `MarkovTraceUnique.lean`
proves uniqueness but builds no instance at `z ≠ 0`. The theorems below are therefore stated
for every Markov trace family, which is the honest form: they hold for the Ocneanu trace as
soon as it is constructed. Bean: see the block's author note.

Base ring: generic `CommRing` for the main computation (§7c); a field only for the
convention-D division.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.BraidsAndKnots.TrMHopfSigma1SqFromHecke

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset

variable {K : Type*} [CommRing K] {q qi z : K}

/-- The first braid generator `σ₁` (index `0`) at level `m + 1` of the tower, i.e. in
`H_{m+2}(q)`. -/
noncomputable abbrev sig1 (K : Type*) [CommRing K] (q qi : K) (m : ℕ) : Hecke K q qi (m + 1) :=
  σ K q qi (m + 1) 0

/-- The inclusion `H_{m+2} ↪ H_{m+3}` sends `σ₁` to `σ₁`. -/
theorem heckeIncl_sig1 (m : ℕ) :
    heckeIncl K q qi (m + 1) (sig1 K q qi m) = sig1 K q qi (m + 1) := by
  simp only [sig1, heckeIncl_σ]
  rfl

/-- **The trace of `σ₁²` on every level, for every Markov trace family.**
`tr(σ₁²) = (q - qi)·z + q·qi`. -/
theorem trM_sigma0_sq (T : MarkovTraceFamily K q qi z) :
    ∀ m : ℕ, T.tr (m + 1) (sig1 K q qi m * sig1 K q qi m) = (q - qi) * z + q * qi
  | 0 => by
      have hz : T.tr 1 (σ K q qi 1 0) = z := T.param_eq
      simp only [sig1]
      rw [σ_quadratic, map_add, map_smul, map_smul, hz, T.tr_one, smul_eq_mul, smul_eq_mul,
        mul_one]
  | m + 1 => by
      rw [← heckeIncl_sig1, ← map_mul, T.tr_incl]
      exact trM_sigma0_sq T m

/-- With `q·qi = 1` (so `σ₁` is invertible): `tr(σ₁²) = (q - qi)·z + 1`. -/
theorem trM_sigma0_sq_of_unit (T : MarkovTraceFamily K q qi z) (hqi : q * qi = 1) (m : ℕ) :
    T.tr (m + 1) (sig1 K q qi m * sig1 K q qi m) = (q - qi) * z + 1 := by
  rw [trM_sigma0_sq T m, hqi]

/-- The value does not depend on the level of the tower. -/
theorem trM_sigma0_sq_level_independent (T : MarkovTraceFamily K q qi z) (m n : ℕ) :
    T.tr (m + 1) (sig1 K q qi m * sig1 K q qi m) =
      T.tr (n + 1) (sig1 K q qi n * sig1 K q qi n) := by
  rw [trM_sigma0_sq T m, trM_sigma0_sq T n]

/-- **Convention D.** Over a field, with `qi = q⁻¹` and `z = q³/(q² + 1)`, every Markov trace
family gives `tr(σ₁²) = (q⁴ + 1)/(q² + 1)` on every level `H_{m+2}(q)`. -/
theorem trM_sigma0_sq_conventionD {F : Type*} [Field F] {q : F} (hq : q ≠ 0)
    (hq2 : q ^ 2 + 1 ≠ 0)
    (T : MarkovTraceFamily F q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) (m : ℕ) :
    T.tr (m + 1) (sig1 F q q⁻¹ m * sig1 F q q⁻¹ m) = (q ^ 4 + 1) / (q ^ 2 + 1) := by
  rw [trM_sigma0_sq_of_unit T (mul_inv_cancel₀ hq) m]
  field_simp
  ring

/-- The other two closed forms of the block, `q·[2]_{q²}/[2]_q` and `1 + q²(q²−1)/(q²+1)`, as
identities of rational functions. Here `[2]_t = t + t⁻¹`. -/
theorem conventionD_alt_forms {F : Type*} [Field F] {q : F} (hq : q ≠ 0)
    (hq2 : q ^ 2 + 1 ≠ 0) :
    (q ^ 4 + 1) / (q ^ 2 + 1) = q * (q ^ 2 + (q ^ 2)⁻¹) / (q + q⁻¹) ∧
      (q ^ 4 + 1) / (q ^ 2 + 1) = 1 + q ^ 2 * (q ^ 2 - 1) / (q ^ 2 + 1) := by
  have h2 : q + q⁻¹ ≠ 0 := by
    intro h
    apply hq2
    have : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp
    rw [← this, h, mul_zero]
  constructor
  · field_simp
  · field_simp
    ring

/-! ## The `ε`-expansion at `q = 1 + ε`

The Taylor coefficients of `tr(σ₁²) − 1 = (q⁴ − q²)/(q² + 1)` at `q = 1 + ε` through `ε⁹` are
fixed by one ring identity: `16(q⁴ − q²) = (q² + 1)·16P(ε) + ε¹⁰(1 + ε)`. Since `q² + 1` is a
unit of the power-series ring when `2` is invertible, the coefficients of `P` are the Taylor
coefficients: `ε + (3/2)ε² − (1/4)ε⁴ + (1/4)ε⁵ − (1/8)ε⁶ + (1/16)ε⁸ − (1/16)ε⁹`. In particular
the `ε⁴, ε⁶, ε⁸` coefficients are `−1/4, −1/8, +1/16`. Stated over any commutative ring, with
the denominators cleared. -/

/-- The cleared-denominator Taylor identity at `q = 1 + ε`, over any commutative ring. -/
theorem eps_expansion (ε : K) :
    16 * ((1 + ε) ^ 4 - (1 + ε) ^ 2) =
      ((1 + ε) ^ 2 + 1) *
          (16 * ε + 24 * ε ^ 2 - 4 * ε ^ 4 + 4 * ε ^ 5 - 2 * ε ^ 6 + ε ^ 8 - ε ^ 9) +
        ε ^ 10 * (1 + ε) := by
  ring

/-! ## Non-vacuity at the first level -/

open QOU.MathlibExt.HeckeRankTwoMarkov in
/-- On the concrete rank-two Hecke algebra `R[σ]/(σ² = hσ + 1)` with `h = q - q⁻¹`, the
Ocneanu trace with the convention-D parameter gives `tr(σ²) = (q⁴ + 1)/(q² + 1)`. -/
theorem hecke2_trace_sigma_sq_conventionD {F : Type*} [Field F] {q : F} (hq : q ≠ 0)
    (hq2 : q ^ 2 + 1 ≠ 0) :
    Hecke2.ocneanuTrace (h := q - q⁻¹) (q ^ 3 / (q ^ 2 + 1)) (Hecke2.sigma * Hecke2.sigma) =
      (q ^ 4 + 1) / (q ^ 2 + 1) := by
  rw [Hecke2.sigma_sq]
  simp only [Hecke2.ocneanuTrace_apply, Hecke2.add_const, Hecke2.add_gen, Hecke2.smul_const,
    Hecke2.smul_gen, Hecke2.sigma_const, Hecke2.sigma_gen, Hecke2.one_const, Hecke2.one_gen]
  field_simp
  ring

end QOU.BraidsAndKnots.TrMHopfSigma1SqFromHecke
