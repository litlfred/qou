# Why m_μ/m_e = Vol(4₁)/ħ_q², and is a degree missing? Preregistration (2026-12-26)

Owner questions, 2026-12-26: "Derive it, and work the proton side" (decision card); "Other scale factors? Something not accounted for on
the q^k filtration?". Written before the probe below was written or run. Notation: p = q⁻¹, ħ = 1 − p, V = Vol(4₁).

**Disclosure.** The size of the gap (−2.112·10⁻⁷ relative) was known, and rough sizes were worked out by hand before this was written:
one missing state at degree k changes the law by p^k·ħ², an overall factor p changes it by −ħ, and the chart factor in S2 is about
+ħ²/12. The candidates were chosen by structure, and all of them are reported. None can be adopted because of its size.

## Structures

- **S1 (class × multiplicity).** The mass is a scalar h(q) ∈ ℚ(q) times a class in the Bloch group B(k(q)), k = ℚ(√−3). By homotopy
  invariance, K₃^ind(k) → K₃^ind(k(q)) is an isomorphism, so up to torsion every such class is constant in q; by Borel, B(k) ⊗ ℚ has rank 1.
  Then m_μ/m_e = V·h(q) with no power series left over. What h is has to come from elsewhere.
- **S2 (weight-2 part of the state-integral readout).** In the series V/t + Σ s_k t^k, t = log q, V has weight 2 and the s_k are
  algebraic (weight 0). Keep the weight-2 part of the ħ_q-derivative. Prediction: it gives V·q/t², not V/ħ².

## Candidates for h in S1

h is the Hilbert series, in p, of a graded rank-one module M over an algebra A with two degree-one generators (the quantum plane, or
the cone ℕ² already in `MuonConeBlochMass`).

| | M | h |
|---|---|---|
| H1 | A, free | 1/ħ² |
| H2 | a nonzero proper quotient removed: an ideal of finite colength | 1/ħ² − ℓ(p), ℓ the Hilbert series of A/I |
| H3 | A shifted by s degrees | p^s/ħ² |
| H4 | generators in degrees (a, b) | 1/((1 − p^a)(1 − p^b)) |
| H5 | one relation in degree k | (1 − p^k)/ħ² |
| H6 | H2 and H3 together | p^s(1/ħ² − ℓ(p)) |

## Predictions

- P1. H1 is exact: S1 with H1 leaves no correction at all.
- P2. In H2 the correction is at least ħ² in size, because A/I always contains degree 0.
- P3. In H3 and H4, every case other than H1 changes the law by at least about ħ.
- P4. H5 needs k above 100 to be as small as the gap.
- P5. H6 with s < 0 is not excluded. It has two integers' worth of freedom per degree, so cases near any target appear by chance. The probe
  counts them by maximal degree and compares with a chance count, using the same window placed at displaced targets. A hit is not evidence.
- P6. S2 misses by about ħ²/12.

## Proofs wanted

No measured value enters: (i) an alternating pairing vanishes on the Bloch group, so the variation of the readout along a family is zero;
(ii) the bound in P2 and P3 for every ideal and shift.
