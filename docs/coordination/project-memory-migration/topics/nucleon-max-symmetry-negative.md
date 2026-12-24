---
name: nucleon-max-symmetry-negative
description: 2026-12-04 largest-symmetry nucleon word rule picks V^3 (Borromean), drops census letters, Q_beta unchanged; PR 11213, issue 11210
metadata:
  type: project
  modified: 2026-12-04T07:18:40.919Z
---
- Neutral arm-B γγ words ≤12 crossings are exactly V^1..V^6 (V = σ0σ1⁻¹).
- Rule S (max Whitten-group symmetry, 3 comps, non-split), preregistered: picks V³ uniquely; |Sym(Borromean)| = 48 (index 2 in Γ3, ε1ε2ε3 = sgn π); V⁶ = 12.
- No quark/gluon letter is γγ-admissible. CORRECTED: scored element is already V³ (since 2026-11-20) under C1 flavour weighting, so Rule S leaves Q_β = 0.3254 MeV (−58.4 %, conditional on C1–C3); the earlier 'Q_β = 0' claim was wrong. Rule is flavour-blind.
- Reading only (Michel's theorem needs a smooth action, not a discrete word set). No Lean, nothing wired. qou-99qc open.
- Probe computations/probes/nucleon_max_symmetry/ (needs pip snappy). See [[gg-photon-product-selection-result]].
- 2026-12-04 full-chain red team: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (+ gg-red-team/A–F), commit cb63ce10c, same PR. Top gaps: E₀ underived, flavour C1, geometry→Hecke empty class, mass=|tr_M| unbuilt, q₀ pin structure (−12), step-7 '2=2', 6↔6↔6 rank:=5.
