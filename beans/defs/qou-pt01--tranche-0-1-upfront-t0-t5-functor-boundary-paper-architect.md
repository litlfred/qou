---
# qou-pt01
$schema: bean/1.0.0
title: Tranche 0+1 — Move upfront T0..T5 functor-boundary architecture into paper (Ch. 0 / Ch. 2 / App. G citing Bruguières & Bressler–Gorokhovsky–Nest–Tsygan), wire pre-transcription 12th strict ratchet in lean-qa.py/strangler-ratchet-diff.py, split FunctorialQOUModelsAndNaturality.lean across T0..T4, lift pre-fibre Dirac modules, & generate 3,529-module triage
status: completed
type: task
priority: high
created_at: 2026-12-08T21:51:01Z
updated_at: 2026-12-08T23:07:51Z
parent: qou-5vkl
---

Tranche 0+1 under `qou-5vkl` / `qou-pt00`:
1. Move upfront `T0..T5` functor-boundary architecture into paper exposition (Ch. 0, Ch. 2, App. G) citing Bruguières modularization and Bressler–Gorokhovsky–Nest–Tsygan gerbe/algebroid structure;
2. Wire `pre-transcription` as the 12th strict ratchet in `scripts/lean-qa.py` and `scripts/strangler-ratchet-diff.py`;
3. Split `QOU/Core/FunctorialQOUModelsAndNaturality.lean` cleanly across `T0..T4` functor-boundary modules;
4. Lift pre-fibre categorical Dirac / Woronowicz / Bismut biproduct modules to `T2` (`0` `ModuleCat`, `0` `LinearMap`, `0` `Matrix`, `0` `[Field]`);
5. Generate full `3,529`-module `T0..T5` classification triage baseline for Tranche 2 (`qou-pt02`).

- 2026-12-08T23:07Z (merge-steward): Completed Tranche 0+1 (upfront Ch. 0 + Annex E T0..T5 Functor-Boundary Architecture + 10 CrossRef bib entries + QOU/PreTranscription/{T0RingFree,T1ObservableQuotient,T2BraidedPreFibre}.lean + HabiroPochhammerCountingTower.lean + categorical Dirac/Hecke uplifts + 0 field_simp in FunctorialQOUModelsAndNaturality.lean + 12th strict ratchet pre-transcription across 6,498 modules, 12/12 strangler-ratchet-diff clean) and landed on origin/main via PR #13269 (999d858788cf42ed0659846d154fda97fe8122ea -> e6947c1675d60b7ce41af92a2613e771eadf321c).
