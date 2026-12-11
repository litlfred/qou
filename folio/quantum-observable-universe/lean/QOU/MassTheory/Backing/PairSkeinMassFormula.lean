import HeckeTemperleyLieb.HeckeH2AlgebraInstance
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `lem:pair-skein-mass-formula`

Work in the rank-two Hecke algebra `H₂(q) = span{1, σ}` with `σ² = h·σ + 1`,
`h = q − q⁻¹` (`QOU.Machinery.H3.H2A`), and its Markov trace
`tr_M(a + b·σ) = a + z·b` (`H2A.trace₂`) at `z = q³/(q² + 1)`. The inverse
crossing is `σ⁻¹ = σ − h`. The pair Skein mass
`𝒮_ab = tr_M(μ_a·σ + μ_b·σ⁻¹)` then has

1. the closed form `(q³ μ_a + q⁻¹ μ_b)/(q² + 1)`;
2. the exchange difference `𝒮_ab − 𝒮_ba = (q − q⁻¹)(μ_a − μ_b)`;
3. at `q = 1`, the mean `(μ_a + μ_b)/2`.

The nucleon sum `m_N` is a definition in the statement and needs no proof.
The same objects are defined in `QOU.MassTheory.PairSkeinD`; they are restated
here over the `H2A` algebra directly.

Base ring: any commutative ring; `q`, `q² + 1` (and `2` for part 3) are units,
and `⁻¹` is `Ring.inverse`.
-/

namespace QOU.MassTheory.Backing.PairSkeinMassFormula

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The Hecke parameter `h = q − q⁻¹`. -/
noncomputable def hP (q : R) : R := q - Ring.inverse q

/-- The Markov parameter `z = q³/(q² + 1)`. -/
noncomputable def zP (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- The crossing `σ ∈ H₂(q)`. -/
def sig (q : R) : H2A R (hP q) := ⟨0, 1⟩

/-- The inverse crossing `σ⁻¹ = σ − h`. -/
noncomputable def sigInv (q : R) : H2A R (hP q) := ⟨-(hP q), 1⟩

/-- The pair Skein mass `tr_M(μ_a·σ + μ_b·σ⁻¹)`. -/
noncomputable def pairSkein (q μa μb : R) : R :=
  H2A.trace₂ (h := hP q) (zP q) (μa • sig q + μb • sigInv q)

theorem pairSkein_eq (q μa μb : R) :
    pairSkein q μa μb = μa * zP q + μb * (zP q - hP q) := by
  simp [pairSkein, H2A.trace₂, sig, sigInv]
  ring

/-- **`lem:pair-skein-mass-formula`.** `σ⁻¹` is a genuine inverse of `σ` in
`H₂(q)`, and the Markov trace of `μ_a σ + μ_b σ⁻¹` at `z = q³/(q² + 1)` has the
stated closed form, the stated species-exchange difference and the stated
`q = 1` value. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/pair-skein-mass-formula.md
theorem pair_skein_mass_formula (q μa μb : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    sig q * sigInv q = 1 ∧
    pairSkein q μa μb
        = (q ^ 3 * μa + Ring.inverse q * μb) * Ring.inverse (q ^ 2 + 1) ∧
    pairSkein q μa μb - pairSkein q μb μa = (q - Ring.inverse q) * (μa - μb) ∧
    (IsUnit (2 : R) → pairSkein (1 : R) μa μb = (μa + μb) * Ring.inverse 2) := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have e2 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp [sig, sigInv]
  · rw [pairSkein_eq]
    unfold zP hP
    linear_combination (μb * (-q ^ 3 * Ring.inverse (q ^ 2 + 1)
      + q ^ 2 * Ring.inverse q * Ring.inverse (q ^ 2 + 1) + q
      + Ring.inverse q * Ring.inverse (q ^ 2 + 1) - Ring.inverse q)) * e1
      + (μb * q * Ring.inverse q * (q - Ring.inverse q)) * e2
  · rw [pairSkein_eq, pairSkein_eq]
    unfold hP
    ring
  · intro h2
    have e3 : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
    rw [pairSkein_eq]
    unfold zP hP
    have h12 : ((1 : R) ^ 2 + 1) = 2 := by norm_num
    rw [h12, one_pow, Ring.inverse_one]
    linear_combination (-(μa + μb) * Ring.inverse 2 + μa * Ring.inverse 2 + μb * Ring.inverse 2) * e3

end QOU.MassTheory.Backing.PairSkeinMassFormula
