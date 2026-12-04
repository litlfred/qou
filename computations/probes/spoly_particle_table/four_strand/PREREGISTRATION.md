# Pre-registration: S-polynomial table on four strands (H₄)

Date 2026-12-04, written and committed before any four-strand compute. Owner request in thread
(14:01Z): "do more strands". Extends [`../PREREGISTRATION.md`](../PREREGISTRATION.md).

## Setting

`H₄(q)` over `ℤ[h]`, `h = q − q⁻¹`, generators `σ₀, σ₁, σ₂`, `σᵢ² = hσᵢ + 1`, basis `T_w`,
`w ∈ S₄`. Leading word of an element: the deg-lex largest (with `σ₀ < σ₁ < σ₂`) among the
deg-lex-least reduced words of the `w` in its support. Compositions as in the three-strand table:
overlap `f·y/c_f − x·g/c_g` and inclusion `f/c_f − x·g·y/c_g`, coefficients cleared.

## Particle elements (no new rulings; every assignment an ansatz)

No four-strand particle word is ruled. The elements are the ruled words placed in strand slots:

- three-strand words in slot 0 (`σ₀, σ₁`) and slot 1 (`σ₁, σ₂`): `V`, `e⁻`, `μ = σ₀⁴σ₁⁻¹`,
  `τ = σ₀⁶σ₁⁻¹`, `4₁ = V²`, `β_Bor = V³`, `T₃ = σ₀³`;
- two-strand bosons in slots 0, 1, 2: `W = σ⁴`, `Z = σ⁶`, `H = σ⁸`, `π⁺ = σ²`.

## What is reported

- R1 the compositions between elements in **different** slots (same-slot ones repeat `H₃`);
  which are zero.
- R2 which equal a scalar multiple of one listed element.
- R3 the content (gcd of coefficients) of each, factored over `ℤ[h]`.
- R4 linear relations among at most 3 listed elements (over `ℚ(h)`).

No number is evaluated at `q₀`, nothing is compared with a measured value, and nothing is wired.
