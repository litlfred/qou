# The Haar form of α: what it removes and what stays assumed (2026-12-26)

Issue #18833. Lean: `QOU/QuantumGroup/HaarConsecutiveDegrees.lean`, no `sorry`, only Lean's three standard axioms.

**This rewrites the paper's coupling. It does not derive it.** The owner chose to open it on 2026-12-26 ("Open it, Lean and note").

## Proved

h is the Haar functional of O_q(SU(2)); α̂, δ are the diagonal generators (α̂ is not the coupling). Over a commutative ring where the q-integers involved are units:

- [n+1] · h(α̂ⁿ δⁿ) = q⁻ⁿ
- [n+1] · h(δⁿ α̂ⁿ) = qⁿ
- [n+1][n+2] · h(δⁿ α̂ⁿ) · h(α̂ⁿ⁺¹ δⁿ⁺¹) = q⁻¹

At n = 8 the last product is q⁻¹/([9][10]) (`coupling_eq_haar`).

## Why 9 and 10 are consecutive

For a torus knot on p < r strands the crossing number is c = (p−1)r and twice the genus is 2g = (p−1)(r−1), so c = 2g + p − 1. At equal genus, one more strand is one more crossing. With g = 4: T(2,9) has c = 8 + 1 and T(3,5) has c = 8 + 2. This is arithmetic (`torus_crossing`, `carrier_crossings`).

## Still assumed

| Item | Status |
|---|---|
| Genus 4 for a force carrier | hypothesis of the paper (`force-carrier-bring-uniqueness`) |
| The crossing number c is the dimension of the representation, that is, degree c − 1 | not derived, not in the paper |
| The order of the factors. The four orders give q⁻¹, q, q¹⁷, q⁻¹⁷ | picked to match q⁻¹; agrees with the ruling of 2026-12-21 (one forward step), which does not mention the Haar integral |
| The product is the strength of the force between two charges | not derived (the charge premise) |

## Why a step of this kind is needed

[9][10] is not a unit of R = ℤ[q^{±1/2}, (q − q⁻¹)⁻¹] (`qInt9_mul_qInt10_not_isUnit_R`), so no quantity with values in R, such as a trace of a braid word or a crossing eigenvalue, equals the coupling. The Haar integral divides by such integers. It is one operation that does; whether it is the only one in the postulates is not shown.

## Literature

- The Haar weights 1/[k+1] are the classical orthogonality relations of the matrix coefficients of SU_q(2) (Woronowicz 1987; Klimyk and Schmüdgen 1997, `klimyk-schmudgen1997`). The Lean proof uses the division-free form already in `QuantumPlaneSchurPairing`.
- A web search on 2026-12-26 returned papers on this Haar functional, for example Koelink and Verding ([arXiv:math/9412225](https://arxiv.org/abs/math/9412225)). Only the search results were read, not the papers.
