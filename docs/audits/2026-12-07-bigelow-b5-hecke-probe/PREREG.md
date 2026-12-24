# Preregistration: Bigelow's B₅ Burau-kernel word in the irreducible H₅(q) modules

Date: 2026-12-07. Written and committed **before** the probe was run. Lead: row 3 of
`docs/coordination/2026-12-07-open-questions-literature-leads.md`
(`conj:gauge-hecke-realization`). Exact arithmetic over ℚ(q); no measured value enters.

## Object

Bigelow, *The Burau representation is not faithful for n = 5*, Geom. Topol. 3 (1999),
arXiv:math/9904100 (`bigelow1999`, held). The kernel element, transcribed from the paper:

- ψ₁ = σ₃⁻¹σ₂σ₁²σ₂σ₄³σ₃σ₂
- ψ₂ = σ₄⁻¹σ₃σ₂σ₁⁻²σ₂σ₁²σ₂²σ₁σ₄⁵
- β = [ψ₁⁻¹σ₄ψ₁, ψ₂⁻¹σ₄σ₃σ₂σ₁²σ₂σ₃σ₄ψ₂], with [a, b] = a⁻¹b⁻¹ab (word length 120).

## Method

H₅(q) with (T_i − q)(T_i + 1) = 0, σ_i ↦ T_i. All seven irreducible modules
(5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1⁵) in Young's seminormal form over ℚ(q).
Checks before use: quadratic and braid relations hold exactly; dimensions are
1, 4, 5, 6, 5, 4, 1; at q = 1 the character equals the S₅ character.

## Control (must pass, or the transcription or the modules are wrong)

C1. ρ_(4,1)(β) = I (the (4,1) module is the reduced Burau representation, t ↔ q up to sign).
C1′. Same for (2,1,1,1) (its conjugate).
C2. ρ_(5)(β) = ρ_(1⁵)(β) = 1 (β has exponent sum 0).

## Questions and outcomes, fixed in advance

Q1. Is ρ_λ(β) = I for λ = (3,2), (2,2,1), (3,1,1)?
- If ρ_λ(β) ≠ I for some λ: β is not in ker(B₅ → H₅(q)); this element does **not** refute
  Hecke faithfulness. Certificate: one rational q where a matrix entry differs from I,
  plus the exact entry in ℚ(q).
- If ρ_λ(β) = I for all seven: β is in ker(B₅ → H₅(q)) and `conj:gauge-hecke-realization`
  is refuted for n = 5. (Prior: very unlikely; it would also make the Jones
  representation of B₅ unfaithful, an open problem.)

Q2. Commutator variants [x, β] for x ∈ {(σ₁σ₂)³, (σ₁σ₂σ₃)⁴}. Note in advance: the kernel
of each ρ_λ is normal, so [x, β] lies in ker ρ_λ whenever β does, and otherwise exactly
when ρ_λ(x) commutes with ρ_λ(β). The variants can only enlarge the set of modules that
kill the word. (σ₁σ₂σ₃σ₄)⁵ is central, so [Δ², β] = 1 and is not tested.

Prior for Q1: ρ_(3,2)(β) ≠ I. Reading of the outcome is limited to this single element;
no statement about faithfulness in general follows from a non-identity result.

## Note on the outside review that proposed this probe

The review attributes a "commutator trick into the Jones kernel" to Bigelow,
arXiv:math/0012086. That paper's abstract concerns a computer search for a 4-strand
Burau-kernel braid; it does not describe such a trick. Q2 is run anyway, because it is
cheap, with the expectation above stated from normality alone.
