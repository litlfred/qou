# V2: where the sign and the factor 2 of the one-cup magnetic coefficient come from

2026-12-18. Follows V1 (`../V1-vacuum-ring/REPORT.md`). Exact algebra only; no measured value used,
nothing fitted, no option chosen by its miss.

## Result
For the magnetic vertex V = σ₀σ₁⁻¹ and ANY additive R-linear trace t with t(e₀) = t(e₁) = tₑ:

    C · t(1) = −d · tₑ            (Lean `firstV_trace_eq`; the letter sum αβ' + βα' = −d at every rank)

So V1's "−1" is not a property of the vertex. It is −d times the trace weight of one cup.
Writing tₑ = d·π (π = trace of the pair projection e/d): C · t(1) = −d²·π.

| trace used to read the response | tₑ / t(1) | C | at q = 1 |
|---|---|---|---|
| Markov (V1) | 1/d | −1 | −1 → −α/(4π) |
| spin-½ cell module of TL₃ (the lepton's spin) | d/2 | −d²/2 = −[2]²/2 | −2 → −α/(2π) |

- **Size: derived.** Reading the response in the spin-½ block (the lepton is spin ½) gives
  |C| = [2]²/2 → 2, the Schwinger magnitude, for e, μ, τ alike (sympy `spin_half_block_probe.py`, Lean
  `coeff_spin_half_block`, `coeff_spin_half_classical`). The Markov trace dilutes it by the
  spin-3/2 (vacuum) block, which carries no cup.
- **Sign: no-go for every positive trace** (Lean `coeff_nonpos_of_pair_weight_nonneg`). If the pair
  channel is weighted non-negatively (π ≥ 0: every non-negative mix of irreducible characters, the
  Markov trace at real q, any single block) then C ≤ 0. No trace or normalisation choice of that
  kind gives the positive sign. The sign must come from one of:
  1. the readout map from response to g (A1 defined g = 2ρ; an energy reading, Zeeman E = −μ·B,
     would give a = −C·αλ). This is a definition and needs Carl's tap.
  2. a signed (super) trace weighting the pair channel negatively;
  3. a different first-order deformation (V1's ε-line is not braid-preserving).
- **Linking-number obstruction:** irrelevant at this order. The one-cup coefficient is
  lepton-universal (V1 `cupWeighted_response_universal`), so lk enters only at ε².
- **Caveat (comparison, not a choice):** at q₀ the spin-½ value is [2]²/2 ≈ 2.022, and with
  λ = [2]/(8π) the one-loop term is [2]³α/(16π) = ([2]³/8)·α/(2π) ≈ 1.016 × α/(2π). That 1.6 % excess would be far outside
  the electron g−2 precision, so only the q = 1 reading of this coefficient is viable as written.

## Lean
`MagneticCupTraceWeight.lean` (namespace `QOU.StandardModel.MagneticCupTraceWeight`), `import Mathlib.Tactic`
only, CommRing; the order appears only in the no-go. Checked with `lean -DautoImplicit=false` on
qou main's toolchain v4.24.0: exit 0, no sorry. Not yet in the repo (math PR needs Carl's tap).
