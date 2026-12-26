# Confinement (S6): inputs the area law still takes, after PR #19416

Date: 2026-12-25. Each input is marked as one of:
* **D**: derivable from main;
* **C**: standard and citable;
* **P**: a real physical or modelling premise.

| # | Input | Status | Where |
|---|---|---|---|
| 1 | Leading colourings do not cancel (`hlead`) | **Derived over ℤ**. It fails in characteristic 2 | `ColourCharacterExpansionOrder` |
| 2 | Twist weight versus the paper's block energy | **Derived at leading order** (same leading surfaces). Beyond that it needs identifications I1–I3 | `ColourPlaquetteWeightBridge` |
| 3 | Full series rather than a truncation | **Derived**, given finite exponent fibres | `ColourStrongCouplingSeries` |
| 3a | Finite exponent fibres | **C**: vacuum bubbles (closed components away from the loop) make the fibres infinite. They cancel in ⟨W⟩ = Z_W / Z by the cluster (polymer) expansion. Osterwalder–Seiler, Ann. Phys. 110 (1978) 440; Drouffe–Zuber, Phys. Rep. 102 (1983) §3 | not formalised |
| 4 | Plaquette = inverse full twist | **P** (named premise; the core does not force it) | `ColourTwistContentBridge` |
| 5 | Link integral (Haar on O_q(SL₃)) | **D in degree ≤ 3**: everything the leading-order area law uses (this branch). **C** in every degree: Woronowicz; Klimyk–Schmüdgen; Jimbo–Wenzl | `ColourHaarDegreeThree`, `ColourHaarLinkGluing`, `ColourAreaLawTraceInputs` |
| 5a | Weyl closed form = paper's trace in degree ≥ 4 | **D, plausibly**, from `OcneanuWeightWenzl` (Schur principal); open | degree-6 branch |
| 6 | Colour W centre Λ³W ≅ 𝟙 (triality) | **P**, named hypothesis (Carl, Dec 4) | `ColourScreeningTriality` |
| 7 | Physical scale of the tension | **P**: it would need a measured value, which may not enter a proof | none |
| 8 | Roughening and continuum limit | **C/P**: outside the ring-statable range | none |

## Attacked on this branch: input 5 at the order the area law uses

`ColourAreaLawTraceInputs.lean`. The leading-order surfaces are flat discs with V/V* plaquettes, so the link integral is evaluated only on {V, V*}, {V, V} and {V*, V*}. From the library's Jimbo–Markov trace, in the balanced normalisation:
* `balanced_fund`: d_V = [3].
* `alt2_sq`, `jTrace_alt2`, `balanced_antifund`: d_{V*} = [3].
* `raw_dual_ratio`: in the raw normalisation d_{V*} = q² d_V, so the duality that Schur orthogonality needs fails. This is a second, independent reason for the balanced form, besides the column check.
* The coupling {V, V*} is `haarProj` (degree 3). {V, V} and {V*, V*} have degree 2 and 4, so they vanish by triality.

**So every link datum the leading-order area law uses is derived from the paper's trace.** The only remaining non-derived input at that order is premise 4.
