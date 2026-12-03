# C9-Λ: what it asserts, which principles could force it, and what they give

**Date:** 2026-12-03 · **Issue:** #10846 · **Preregistration:** `docs/audits/2026-12-03-c9-lambda-preregistration.md`
(commit d4695b0ec, pushed before the probe was written) · **Probe:** `computations/qbeta/qbeta_c9_lambda_scale_principles_probe.py`
(mpmath, 70 dps, proton q₀ = 1.10997858275138…; CODATA only at the comparison).

## 1. What C9-Λ asserts

Given C9-F and C9-H, `nine_strand_release` gives `Q_β = 2Λ·ln q₀`. C9-Λ (`NineStrandKMSScale`) is
the single equation `Λ = 8G·m_e`. Equivalently, with the K-grade `2u − n` changing by 2 when d → u,
`Q_β = 2ε_K` where `ε_K = Λ·ln q₀` is the energy of one unit of K-grade. The Markov trace is a KMS
state at β = 1 for the modular generator `−ln ρ`: the categorical data fix the grading and the
inverse temperature in modular units, and **not** an energy unit. So C9-Λ is the claim that one
dimensionless ratio, Λ/m_e, equals 8G. Exact agreement needs

    Λ/m_e = 7.33648655,   ε_K/m_e = 0.76549429   (8G = 7.32772475).

## 2. Candidates (fixed before computing)

| id | principle | Λ/m_e | Q_β (MeV) | error | forced or chosen |
|---|---|---:|---:|---:|---|
| C9-Λ | Borromean volume | 7.327725 | 0.781399 | −0.119 % | chosen among corpus scales |
| P1a | one temperature: decay core = ruled binding E₀, order 0 | 8.191761 | 0.873537 | +11.66 % | **forcing** (uniformity of Λ) |
| P1b | same, tower E₀ | 8.272979 | 0.882197 | +12.76 % | forcing |
| P2 | one K-grade unit costs m_e (ε_K = m_e) | 9.583986 | 1.021998 | +30.63 % | a choice of unit |
| P3 | KMS temperature = m_e | 1 | 0.106636 | −86.37 % | a choice of unit |
| P4a | q-volume of S₃, balanced `[2][3]` | 6.120579 | 0.652674 | −16.57 % | normalisation chosen |
| P4b | q-volume of S₃, `Σ_w q^{ℓ(w)}` | 7.051614 | 0.751956 | −3.88 % | normalisation chosen |
| P4c | q-volume of S₃, `Σ_w q^{2ℓ(w)}` | 8.370209 | 0.892566 | +14.09 % | normalisation chosen |
| P5 | corpus mass map `m_e·Vol·ρ/ℏ_q²`, ρ = 1 | 746.418 | 79.595 | +10074 % | corpus rule |
| P6a | Λ = m_e/\|Q_bulk\| (quantum pressure) | 91.769 | 9.786 | +1151 % | a choice |
| P6b | ε_K = m_e·√\|Q_bulk\| | 1.000454 | 0.106684 | −86.36 % | a choice |

## 3. Findings

1. **No principle on record forces 8G.** The one candidate that is forcing rather than chosen,
   a single KMS temperature for the corpus (P1), gives the ruled E₀ and misses by +11.7 % / +12.8 %.
   So under "one temperature", C9-Λ = 8G is refuted at scope (a), conditional on C9-F and C9-H.
   Keeping 8G needs a derivation that the decay core and the binding chain run at different
   temperatures; none exists.
2. **The categorical q-volume of the core (P4) does not fix Λ.** The three normalisations of the
   S₃ Poincaré polynomial span −16.6 % to +14.1 % (P4a = q⁻³·P4c exactly). P4b lands at −3.9 %, but
   it is one of three conventions and the repo's Hecke convention (σ eigenvalue q, −q⁻¹) points to
   P4a or P4c, not P4b. Picking P4b because it is closest would be selection.
3. **C9-Λ is not the corpus's own volume→energy map.** Applying `m(K) = m_e·Vol·ρ/ℏ_q²` to 𝓑₃ with
   ρ = 1 gives ×100 (P5). So Λ = 8G·m_e is a different use of the volume from the mass formula.
4. **Quantum pressure does not touch Λ.** `Q_A = deg(A) − d_X` on the fusion graph is exact and
   categorical, with bulk value `−(q^½ − q^−½)² = −0.0108969`, but it is dimensionless and
   second order in τ = ln q, while the release is first order. Both ways of turning it into a scale
   (P6a, P6b) miss by ×12 or −86 %. Its square root, the Weyl-balanced carrier
   `q^½ − q^−½ = 0.1043881`, differs from ln q₀ by 4.7·10⁻⁵; swapping one for the other is the
   #10880 `G_q^sinh` move (−0.099 %) and changes nothing about the choice of 8G.
5. **Volume conjecture (P7, no number).** 8G is the Kashaev-invariant growth rate of 𝓑₃ at roots of
   unity, so the number has a quantum-invariant origin. That does not make it the scale at real q₀,
   and does not explain why 𝓑₃'s volume, rather than E₀, sets the decay temperature.

## 4. Preregistration check

All expectations held except one, which I got wrong: I wrote that P6b "equals P2 up to O(τ²)". It
equals **P3** (ε_K = m_e·√|Q| ≈ m_e·ln q₀, so Λ ≈ m_e). The number is −86.4 %, not +31 %. No other
candidate landed within 1 %, as predicted.

## 5. Status

C9-Λ stays an open postulate. Its −0.12 % agreement rests on a scale chosen among corpus scales;
the only forcing principle found (one temperature) gives +11.7 % to +12.8 %. The ACCURACY.md row
stays Conditional on C9-F, C9-H, C9-Λ. A derivation would have to supply a map from the modular
(dimensionless) generator to MeV that is not m_e times a chosen constant.
