# C9-Λ: preregistration (written 2026-12-03 13:17Z, before the probe was run)

## What C9-Λ asserts, exactly

Given C9-F (factorised saddle) and C9-H (Hopf quantum carried), the Lean theorem
`nine_strand_release` gives `Q_β = 2Λ·ln q₀`, where Λ converts the KMS free energy
`F = −Λ·ln Z` into MeV. C9-Λ (`NineStrandKMSScale`) is the single equation

    Λ = m_e · Vol(𝓑₃) = 8G · m_e.

Equivalent form: the K-grade `2u − n` changes by 2 when d → u, so the release is
`2ε_K` with `ε_K := Λ·ln q₀`, the energy per unit of K-grade. C9-Λ ⇔ `ε_K/m_e = 8G·ln q₀`.
Since the Markov trace is a KMS state at β = 1 for the modular generator `−ln ρ`, the
categorical data fix the grading, not the energy unit. So C9-Λ is purely the claim that the
dimensionless ratio Λ/m_e equals 8G. Any forcing principle must produce that ratio.

## Candidates and expectations (fixed before running the probe)

Rough hand estimates were made while listing the candidates, so this list is fixed before
the script ran but is not blind to orders of magnitude. Each is a principle, not a fit.

| id | principle | Λ/m_e | expectation |
|---|---|---|---|
| P1 | one KMS temperature for the whole corpus: decay core = ruled binding scale E₀ | 1/(q(q−1)) (order 0), tower | +11.7 % / +12.8 % (already on record) |
| P2 | one unit of K-grade costs the CAL-1 energy: ε_K = m_e | 1/ln q₀ | Q_β = 2m_e, about +31 % |
| P3 | the KMS temperature is the CAL-1 energy: Λ = m_e | 1 | about −86 % (on record) |
| P4 | Λ/m_e = q-volume of the 3-strand core, the Poincaré polynomial of S₃; three normalisations: (a) balanced `[2][3]` with `[n] = (qⁿ−q⁻ⁿ)/(q−q⁻¹)`, (b) `Σ_w q^{ℓ(w)}`, (c) `Σ_w q^{2ℓ(w)}` (the repo's σ eigenvalue q) | see column | spread from about −17 % to +14 %; the normalisation is a choice, so not forced whatever the numbers |
| P5 | the corpus's own volume→energy map `m(K) = m_e·Vol·ρ/ℏ_q²` with ρ = 1 | 8G/ℏ_q² | about 100× too large: C9-Λ is not the corpus mass map |
| P6a | quantum pressure fixes the temperature: Λ = m_e/|Q_bulk|, `Q_bulk = −(q^½ − q^−½)²` | 1/(q^½−q^−½)² | about 19 m_e, ×12 too large |
| P6b | quantum pressure fixes ε_K: ε_K = m_e·√|Q_bulk| | (q^½−q^−½)/ln q₀ | equals P2 up to O(τ²): about +31 % |
| P7 | volume conjecture: 8G as the Kashaev-invariant growth rate of 𝓑₃ | 8G | reproduces the number but at roots of unity, not at q₀; does not remove the choice of 𝓑₃'s volume over other scales |

Prediction for the overall result: no candidate both is forced and lands within 1 %.
The only principle that is forcing rather than chosen (P1, one temperature) is expected to
refute 8G at scope (a), conditional on C9-F and C9-H. Quantum pressure is dimensionless and
scale-invariant, so it is expected not to fix Λ.
