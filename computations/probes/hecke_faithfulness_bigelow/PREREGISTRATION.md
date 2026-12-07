# Preregistration: Bigelow's B₅ Burau-kernel element in the Hecke algebra H₅(q)

Committed before any probe in this directory runs (owner rule: preregistration in its own commit).

## Question

`conj:gauge-hecke-realization` needs the generic Iwahori–Hecke map
ρ: B_n → H_n(q)^×, σ_i ↦ T_i, over ℚ(q), to be faithful. For n ≥ 5 this is open
([Big99]; see also the open Question 1 in arXiv:math/0505064). The kernel of ρ is the
intersection of the kernels of the irreducible H_n(q)-modules S^λ, λ ⊢ n, and the
reduced Burau representation is S^{(n-1,1)}.

Bigelow (Geom. Topol. 3 (1999) 397–404, arXiv:math/9904100, `bigelow1999`) gives a
non-trivial braid β₅ ∈ ker(Burau) ⊂ B₅. Is β₅ in ker ρ?

## Element (transcribed from [Big99] §3; commutator [a,b] = a⁻¹b⁻¹ab)

- ψ₁ = σ₃⁻¹ σ₂ σ₁² σ₂ σ₄³ σ₃ σ₂
- ψ₂ = σ₄⁻¹ σ₃ σ₂ σ₁⁻² σ₂ σ₁² σ₂² σ₁ σ₄⁵
- β₅ = [ψ₁⁻¹ σ₄ ψ₁, ψ₂⁻¹ σ₄σ₃σ₂σ₁²σ₂σ₃σ₄ ψ₂]

n = 6 follow-up (Bigelow, Figure 4 example): ψ₁ = σ₄σ₅⁻¹σ₂⁻¹σ₁,
ψ₂ = σ₄⁻¹σ₅²σ₂σ₁⁻², β₆ = [ψ₁⁻¹σ₃ψ₁, ψ₂⁻¹σ₃ψ₂].

## Method (exact arithmetic only; no floats anywhere)

1. **Transcription check.** Compute the reduced Burau matrix of β₅ over ℤ[t^{±1}]
   exactly. It must be the identity; if not, the transcription is wrong and the probe stops.
2. **Whole Hecke algebra.** Compute ρ(β₅) in the standard basis {T_w : w ∈ S₅} with
   T_i² = (q−1)T_i + q, coefficients in ℤ[q^{±1}] (Laurent polynomials with integer
   coefficients). β₅ ∈ ker ρ iff ρ(β₅) = T_e. Scaling σ_i ↦ cT_i does not change the
   answer because β₅ has exponent sum 0.
3. **Per irreducible.** Compute ρ_λ(β₅) − I for λ = (3,2), (3,1,1), (2,2,1) (and, for
   completeness, every λ ⊢ 5) in Young's seminormal form over ℚ(q), certified by exact
   evaluation at rational q where the seminormal form is defined: a non-zero entry at one
   such q proves ρ_λ(β₅) ≠ I over ℚ(q). A zero result at sample points is NOT taken as a
   proof of triviality; triviality is decided only by step 2 / exact symbolic computation.
4. If β₅ ∉ ker ρ, repeat steps 1–3 for β₆ in H₆(q).

## Predictions and decision rule (fixed before running)

- Expected: ρ(β₅) ≠ 1, non-trivial in at least one of (3,2), (3,1,1), (2,2,1), so β₅
  does **not** refute faithfulness of ρ. This is a negative-for-refutation result: it
  does not prove faithfulness, and the conjecture stays open (status unchanged).
- If ρ(β₅) = 1 exactly, that refutes faithfulness of B₅ → H₅(q) and
  `conj:gauge-hecke-realization` at n = 5; this would be reported to the owner before any
  content change.
- Either outcome gets an issue and a PR. No content block changes status from this probe.
