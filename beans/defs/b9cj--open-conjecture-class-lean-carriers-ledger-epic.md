---
# b9cj
$schema: bean/1.0.0
title: 'Open conjectures (formal mathematics)'
status: in-progress
type: milestone
priority: normal
created_at: 2026-07-05T13:20:00Z
updated_at: 2027-01-01T05:22:00Z
---

Ledger of all 23 open §3b conjecture-class Lean carriers (`instance : X := sorry`) across the QOU lean tree. Per AGENTS.md §3b/§1a these are HONEST conjecture placeholders — the `sorry` IS the conjecture, not missing proof; filling with a fabricated instance is an audit-dodge. Beans below track each for status/backing; famous-open encodings (RH/BSD/Collatz/…) are aspirational and NOT action items to 'prove'. Corpus also has ~153 conj: content-block labels (58 already bean-referenced); this epic scopes the open LEAN carriers specifically. One child bean per carrier.

- `BorelZagierQouVolumes` — folio/quantum-observable-universe/lean/QOU/Archimedean/BorelZagierQouVolumes.lean:45 — framework/substrate §3b carrier
- `BringFigureEightDepth2Witness` — folio/quantum-observable-universe/lean/QOU/BraidKnot/BringFigureEightDepth2Witness.lean:39 — framework/substrate §3b carrier
- `BringTrilogDepth3Witness` — folio/quantum-observable-universe/lean/QOU/BraidKnot/BringTrilogDepth3Witness.lean:114 — framework/substrate §3b carrier
- `ClassicalRiemannHypothesis` — folio/quantum-observable-universe/lean/QOU/BraidKnot/ClassicalRiemannHypothesis.lean:43 — famous-open (aspirational §3b encoding)
- `ConfinementNfStructureForcing` — folio/quantum-observable-universe/lean/QOU/BraidKnot/ConfinementNfStructureForcing.lean:47 — framework/substrate §3b carrier
- `DiophantineBirthday` — folio/quantum-observable-universe/lean/QOU/AppendixSurreals/DiophantineBirthday.lean:50 — **NOT famous-open (corrected 2026-09-03)**: the block itself says in bold *"this should not be recorded as an open conjecture. Roth proved it in 1955. What is missing is a formalisation, not a proof."* The separation follows from Thue–Siegel–Roth, which Mathlib does not carry (searching for "Roth's theorem" finds the unrelated additive-combinatorics result). The carrier is content-bearing with no instance and encodes only the unhedged algebraic half, deliberately — see its header. Status: unformalised, not unproved.
- `He4DemandClosure` — folio/quantum-observable-universe/lean/QOU/Interactions/NuclearOperatorRegimes.lean:141 — framework/substrate §3b carrier
- `LocalInfinitesimalField` — folio/quantum-observable-universe/lean/QOU/AppendixSurreals/LocalInfinitesimalField.lean:49 — framework/substrate §3b carrier
- `QBirchSwinnertonDyer` — folio/quantum-observable-universe/lean/QOU/AppendixSurreals/QBirchSwinnertonDyer.lean:49 — famous-open (aspirational §3b encoding)
- `QCollatz` — folio/quantum-observable-universe/lean/QOU/AppendixSurreals/QCollatz.lean:39 — famous-open (aspirational §3b encoding)
- `QouInfraDischargesGoncharovZeta5` — folio/quantum-observable-universe/lean/QOU/AppendixSurreals/QouInfraDischargesGoncharovZeta5.lean:45 — famous-open (aspirational §3b encoding)
- `QouPNeqNp` — folio/quantum-observable-universe/lean/QOU/Information/QouPNeqNp.lean:55 — framework/substrate §3b carrier
- `SingleVolumeIrrationality` — folio/quantum-observable-universe/lean/QOU/Archimedean/SingleVolumeIrrationality.lean:50 — famous-open (aspirational §3b encoding)
- `SpectralNormalForm` — folio/quantum-observable-universe/lean/QOU/AppendixSurreals/SpectralNormalForm.lean:49 — framework/substrate §3b carrier
- `TorusKnotMass` — folio/quantum-observable-universe/lean/QOU/BraidKnot/TorusKnotMass.lean:123 — framework/substrate §3b carrier
- `TwoFiltrationBridge` — folio/quantum-observable-universe/lean/QOU/BraidKnot/TwoFiltrationBridge.lean:69 — framework/substrate §3b carrier
- `archimedean_agreement` — folio/quantum-observable-universe/lean/QOU/BraidKnot/HabiroResidueSumEquivalence/archimedean_agreement.lean:39 — framework/substrate §3b carrier
- `jet_convergence_classical_limit` — folio/quantum-observable-universe/lean/QOU/BraidKnot/jet_convergence_classical_limit.lean:44 — framework/substrate §3b carrier
- `jet_filtered_knot_factor` — folio/quantum-observable-universe/lean/QOU/BraidKnot/jet_filtered_knot_factor.lean:67 — framework/substrate §3b carrier
- `q_gl_classical_limit` — folio/quantum-observable-universe/lean/QOU/QGeometricLanglands/q_gl_classical_limit.lean:50 — framework/substrate §3b carrier
- `q_gl_fiber_functor` — folio/quantum-observable-universe/lean/QOU/QGeometricLanglands/q_gl_fiber_functor.lean:39 — framework/substrate §3b carrier
- `q_gl_kummer_filtration` — folio/quantum-observable-universe/lean/QOU/QGeometricLanglands/q_gl_kummer_filtration.lean:47 — framework/substrate §3b carrier
- `q_oper_hecke` — folio/quantum-observable-universe/lean/QOU/QGeometricLanglands/q_oper_hecke.lean:45 — framework/substrate §3b carrier



---
**Hygiene pass 2026-08-01 (PR #4489, branch claude/b9cj-conjecture-carrier-hygiene-2026-08-01).**
Classified all 23 carriers: **14 genuine** (content-bearing, verified no change), **3 fixed** (cj421 ConfinementNf + cj118 QBSD: residual=0 → content-bearing; cj8c jet_convergence: removed fabricated laundering instance), **6 needs-owner** (cj46f SpectralNormalForm, cj52 LocalInfinitesimalField, cj1b7 DiophantineBirthday — real claim not faithfully encodable without inventing; cj27e BringFig8, cj434 archimedean_agreement, cj4df QouInfraGoncharov — Habiro-dilog/polylog frontier owned by other agents, deferred). NO instances fabricated. Full per-carrier table: docs/audits/2026-08-01-b9cj-conjecture-carrier-hygiene.md



## Reorganisation 2026-10-04

Umbrella for every open FORMAL conjecture, one epic per family. Owner ruling 2026-10-04: blocks that state a physical identification are routed to the L2 programme or the SM milestone, so no formal family inherits an empirical premise. Register of 182 conjecture blocks (108 formal, 74 identification) measured 2026-10-04.

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.

### Round 51 Update (PR #8206)
- [x] Devacuified `qou-zzhw`, `qou-1vu3`, `qou-w61k`, `qou-sz98`, `qou-00c5` in PR #8206 (`aecfe3f528c442bfb5e105f53d801fa139604119`).

## 2026-12-07 claim (thread "Close open formal conjectures", session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV)

Claimed by the b9cj milestone sibling. Milestone owned by this sibling: mechanical items first (p88a, 5p7n, za1a), then one research front by owner card.

## Pass-2 Archived Speculative Digests (2027-01-01, Owner Option B)

Preserved before deprecating `qou-b1je` (P≠NP-in-QOU) and `qcz14` (q-Collatz) so zero technical context is lost; full narrative prose lives in `folio/speculative-open-problems/`:

### 1. P≠NP-in-QOU (`qou-b1je`, 10 child items archived)
- **Core conditional framing:** Always conditional on a QOU (`Given a QOU, then P≠NP-in-QOU`), never bare P≠NP.
- **Preserved open walls & probes:** `qou-iv9f` / `qou-yi7h` (`JetHorizonTransfer.transfer` counting→decision wall in `QOU/InformationTheory/JetHorizonTransfer.lean`); `qou-l1h5` (faithfulness leg / no Mathlib P/NP/\#P infra); `qou-151z` (Aaronson–Wigderson algebrization barrier); `qou-0ylf` (Kontsevich-integral tail / Vogel $\Lambda$ non-Lie weight); `qou-dilv` (Xuhua He cocenter $\to \mathrm{HH}^1$ class-polynomial lift); `qou-qd27` (Bring $\Sigma_4$ adjoint Reidemeister torsion as non-algebraic $\mathrm{HH}^1$ pairing); `qou-cwdx` / `qou-l525` / `qou-f9wl` (weaker counting / monotone-depth / GCT models).

### 2. q-Collatz on $\mathbb{Z}[q^{\pm 1}]$ (`qcz14`, 5 conjecture items archived; `qcz15` proved)
- **Proved on `origin/main` (`636d864766`):** All 5 finite Lean gaps under `QOU/Observations/` (`DomainStableOrbit`, `reaches_of_descent_of_forward`, `qTwoDvd_oddBranch`, `qcollatz_vTwo`) plus `qcz15` (Hecke algebra q-Collatz lift & Markov trace).
- **Preserved open conjectures:** `cj317` (`QCollatz.lean` §3b conjecture carrier), `qcz6` / `qcz7` (`reaches_cycle` convergence over the domain-stable cone and affine $A\neq 1$ cycle exclusion), `qou-hrom` / `qou-i5so` (shared Skein length-filtration descent measure $\mu$, candidate $[2]_q$-adic valuation, linking q-Collatz halting and q-NS regularity).

## Update (2027-01-01, Owner Speculative Separation)

Per owner refinement (*"move SPECulative out of core QOU"*), `qou-b1je` (P≠NP-in-QOU + `qou-j0kz`), `qcz14` (q-Collatz), `qou-spm1` (RH/q-RH/Vol(4_1) transcendence), and `qou-spm2` (q-Geometric Langlands/Clay walls/speculative paper sections) have been restored to `todo` and moved cleanly out of core `b9cj` into dedicated 8th milestone **`qou-spec`**.
