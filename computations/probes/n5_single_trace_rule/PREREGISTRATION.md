# Pre-registration — N5: can one braid-trace rule give both the muon rung and the Koide relation?

Bean `qou-mqag`. Owner card tap 2026-12-31 (relayed): "A Test one trace rule (Recommended)".
Written and committed before any evaluation or proof attempt is recorded.

## Question

The charged lepton of generation g is the two-strand word σ^{2g}, g = 1, 2, 3. Is there a single
rule, the same for all three g, that reads the three masses from the braid and for which the three
masses satisfy the Koide relation?

## Classes of rules, fixed in advance

Throughout, R is a strictly ordered commutative ring, q ∈ R with q·q⁻¹ = 1, h = q − q⁻¹, and σ is an
element of an R-algebra H with the Hecke quadratic σ² = hσ + 1. No value of q is used in class C1.

- **C1 (linear readout, any functional).** m_g = L(σ^{2g}) for one R-linear map L : H → R that does
  not depend on g. This contains every trace on the two-strand Hecke algebra, the Markov trace at any
  Markov parameter, every stabilised presentation t(σ₀^{2g}·w) with a fixed word w and a fixed trace
  t on a larger Hecke algebra, and every R-linear combination of these.
- **C2 (logarithm of the normalised Markov trace, no free weight).** m_g = −log tr_z(σ^{2g}) with the
  Markov trace at the rank-two parameter. Transcendental; evaluated, not proved. NOT run in this
  registration: it is listed so that its omission is visible. It needs its own entry before it runs.

Not in scope: the vacuum volume scale (already excluded for both rungs in
`rem:lepton-ladder-details`), rules that differ between generations, and any rule with a weight
chosen to match a measured mass.

## What counts as an answer

- **Admissible triple:** 0 < √m₁ < √m₂ < √m₃ in R (masses positive and strictly ordered by
  generation) with the cleared Koide relation `koideDefect3 = 0` of
  `QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge`.
- **C1 prediction to test (formal, in Lean, no numerics):** σ⁴ = (h² + 2)σ² − 1, hence
  m₃ = (q² + q⁻²)·m₂ − m₁ for every L. With the proved bound 1369·m₂ < 100·m₃ for admissible
  triples, C1 admits an admissible triple only if 100·(q² + q⁻²) > 1369.
- **Outcome "no on a range":** the Lean theorem above, sorry-free, plus the corollary that no
  admissible triple exists for 1 ≤ q ≤ 3. Scope (a): it is a no for class C1 only.
- **Outcome "yes":** an explicit L and q in the allowed range with an admissible triple.
- The measured lepton masses are not used anywhere. The muon rung enters only through the ordering
  m₁ < m₂ < m₃; its calibrated value is not needed for a no.

## Koide circularity guard

L is not defined from the Koide relation, from the lepton masses, or from any quantity fitted to
them. The Koide relation is used only as the property being tested.

## Reporting

Whatever the outcome, it is reported as found, including a failed proof. No class is added after
the fact to rescue a yes.
