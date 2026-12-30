---
# qou-rlct
$schema: bean/1.0.0
title: "Repair stale/dangling corpus lean.refs (8 sidecar-only Tier-d refs, conj:p-vs-np-qou, poisoned/2-key QA hashes)"
status: in-progress
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "conj:p-vs-np-qou"
  - "thm:two-component-seifert-orbital-and-spin-stats"
  - "prop:mobius-energy"
  - "prop:quantum-peter-weyl"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-5 corpus-wide `lean.ref` audit on `origin/main @ 6e5cfaac6633`; sequence after `#21664` and `qou-f4ej`)

Even after `resolveCanonicalFormal` (`qou-f4ej`), `qou-2b8w` (`SL2ClebschGordan` case collision, which also restores `prop:sym2-adjoint-traceless-spin-two` `qou:SL2.unitary_sym2_adjoint` on macOS APFS), and `qou-lk0b` (`prop:q-ilp-crystal-limit`) land, the corpus itself contains concrete `lean.ref` & attestation defects measured on `origin/main @ 6e5cfaac6633`:

1. **1 genuinely dangling `lean.ref` (`0` declarations anywhere in `folio/` or `MathlibContrib`):**
   - `folio/speculative-open-problems/p-vs-np-framing/p-vs-np-conjecture.ts:6` (`conj:p-vs-np-qou`): `lean: { ref: "qou:QOU.BringsSurface.PvsNPQou", validation: "stub" }` — `PvsNPQou` does not exist anywhere in `folio/` or `MathlibContrib`.

2. **8 Tier-`(d)` blocks whose `.ts` `lean.ref` names a `*_complete` / `*_statement` theorem under a library module path, when that theorem exists ONLY in the co-located `.lean` sidecar:**
   - `thm:two-component-seifert-orbital-and-spin-stats` (`folio/quantum-observable-universe/knots-particles-confinement/two-component-seifert-orbital-and-spin-stats.ts` -> `QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats.two_component_seifert_orbital_and_spin_stats_complete`; library file `TwoComponentSeifertOrbitalAndSpinStats.lean` lacks `..._complete`, and `.attestations.json` carries 2 entries hashed against the library file!)
   - `prop:categorical-jet-prolongation` (`lifting-and-descent/categorical-jet-prolongation.ts` -> `QOU.LiftingDescent.JetProlongation.categorical_jet_prolongation`)
   - `prop:mass-tower-coefficient-stratification` (`mass-archimedean-realisation/mass-tower-coefficient-stratification.ts` -> `QOU.MassTheory.StratifiedMass.mass_tower_coefficient_stratification`)
   - `prop:mtower-nucleon-colour-recurrence-and-jtp` (`mass-archimedean-realisation/mtower-nucleon-colour-recurrence-and-jtp.ts` -> `QOU.MassTheory.MTower.NucleonColourTowerRecurrence.nucleon_colour_tower_statement`)
   - `thm:groebner-shirshov-energy` (`nuclear-interactions/groebner-shirshov-energy.ts` -> `QOU.MassTheory.Archimedean.groebner_shirshov_energy_statement`)
   - `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb` (`nuclear-interactions/kashiwara-crystal-a3-d3-and-watson-fcc-coulomb.ts` -> `QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_complete`)
   - `prop:qbeta-convention-d-bar-parity` (`nuclear-interactions/qbeta-convention-d-bar-parity.ts` -> `QOU.Nuclear.QBetaConventionDBarParity.qbeta_convention_d_bar_parity_complete`)
   - `prop:tetrahedron-edge-q-weyl-bridge` (`nuclear-interactions/tetrahedron-edge-q-weyl-bridge.ts` -> `QOU.Nuclear.TetrahedronEdgeQWeylBridge.tetrahedron_edge_q_weyl_bridge_complete`)

3. **5 `speculative-open-problems` refs omitting intermediate `MathlibContrib` namespaces (failing `LeanIndex.resolves` in `result-completeness-ratchet.py`):**
   - `rem:bsd-bring-h1-and-kummer-torsion-wall` (`qou:BraidKnotOctonion.KummerObstruction.not_detects_kummer`)
   - `rem:rh-braid-functional-equations` (`qou:MathlibExt.BraidModular.three_term_iff`)
   - `rem:rh-cech-patching` (`qou:MathlibExt.QuantumModularCech.cechOfGroup_defect`)
   - `rem:rh-quantum-modular-continuation` (`qou:MathlibExt.QuantumModularCocycle.defect_sub_mem_coboundary_iff`)
   - `rem:rh-tate-local-factors` (`qou:MathlibExt.TateLocalFiniteFourier.local_functional_equation_sum`)

4. **Poisoned / truncated QA `field_hash` entries to re-stamp after `qou-f4ej` lands:**
   - `prop:mobius-energy` (`2` `.attestations.json` entries hashed against old context-stub `QOU/BraidsAndKnots/mobius_energy.lean` `a17e62a4ffdd` instead of `MathlibContrib.LowDimTopology.MobiusEnergyClassicalLimit.mobius_energy`);
   - `prop:quantum-peter-weyl` (`legacy_qa` 3-key `['lean','md','ts']` `pass` hashed against 1-line `import` shim `QOU/FluidDynamics/quantum_peter_weyl.lean` instead of `OqSU2PeterWeylL2.lean:96`);
   - `138` blocks without sibling `.lean` carrying 2-key (`['md','ts']`) or 0-key (`[]`) `proof-narrative-lean-equiv` attestations due to `MathlibContrib` `undefined` returns.

## Done when
- [ ] Sequenced after `#21664` (5-volume `folio/` split) and `qou-f4ej`: `conj:p-vs-np-qou`, the 8 Tier-`(d)` sidecar-vs-library refs, and the 5 `speculative-open-problems` namespace prefixes are reconciled.
- [ ] `prop:mobius-energy`, `prop:quantum-peter-weyl`, `thm:two-component-seifert-orbital-and-spin-stats`, and the 138 2-key/0-key attestation blocks carry fresh 4-key (`md, ts, lean, lean_statement`) hashes against their true target declarations.

## Progress (`2026-12-30T11:35Z` — Owner Card `A2` Approved, Ready PR `#21721` Opened + Post-`#21658` Follow-Up Pre-Approved)
- Owner approved Card `A2` (`2026-12-30 ~11:28Z`, Options 1 & 2).
- **Option 1 (Opened Now):** Ready PR **[`#21721`](https://github.com/litlfred/qou/pull/21721)** (`Refs #21720` / `Closes #21720` for `qou-lk0b`, branch `claude/lk0b-rlct-repair-stale-lean-refs-2026-12-30` @ `0d1eac0e1edc8854efb280e61099b35e2f77a3a4` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`), repairing `prop:q-ilp-crystal-limit` (`qou-lk0b`), all 6 disjoint Tier-`(a)`/`(b)`/`(c)` stale `lean.ref` propositions, and 4 Tier-`(d)` sidecar-only propositions.
- **Option 2 (Pre-Approved Post-`#21658` Trigger):** Immediately after overlapping PR **`#21658`** merges onto `main`, open the pre-approved follow-up Ready PR promoting the remaining 2 Tier-`(d)` sidecar-only propositions (`two-component-seifert-orbital-and-spin-stats` and `qbeta-convention-d-bar-parity`) into `folio/quantum-observable-universe/lean/` library modules and updating their `.ts` `lean.ref` fields.

## Progress Reconciliation (`2026-12-30T17:35Z`)
- Reconciliation (`2026-12-30T17:35Z` on `origin/main @ 50ff25cfb8c`): Items 1–3 are **100% landed on `origin/main`** via PR `#21721` (`34f8f16e5db`, `dd20bb615c9`: `conj:p-vs-np-qou` dangling ref + 6 Tier-(d) sidecar promotions + 5 `speculative-open-problems` namespace prefixes + `prop:mobius-energy` & `prop:quantum-peter-weyl` re-attestations) and PR `#21792` (`bef581d6800`, `286b29ac015`: remaining 2/8 Tier-(d) sidecar promotions `two-component-seifert-orbital-and-spin-stats` and `qbeta-convention-d-bar-parity` + 4-key attestations). **Still open (Item 4):** re-stamp the `138` 2-key/0-key `MathlibContrib` attestation blocks once upstream `folio-assistant-sci` `qou-f4ej` lands.
