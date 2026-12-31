---
# qou-agvb
$schema: bean/1.0.0
title: Witness provenance is spelled THREE ways (scriptFile / computation / producer) — 139 live witnesses carry none; every orphan count so far keyed on one field
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-30T13:03:01Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
targets:
    - 'sim:multi-level-jet-sum'
---

Found while cross-checking PR #6215 against sibling commit 6f39734ea3 (qou-bake), which landed on main minutes earlier and corrects ITS OWN orphan claim: 'The qou-tekx triage put these in a "producer not found" bucket on the strength of scriptFile: None. That read the WRONG FIELD -- the provenance was in `computation` all along.'

THAT CORRECTION IS ITSELF INCOMPLETE. There is a THIRD spelling, `producer`, which neither scriptFile nor computation catches. Measured on main 2026-08-30 over 2939 live witnesses (excluding _deprecated):

  neither computation nor scriptFile          145
  of those, carrying a top-level `producer`     6   <- ALL SIX name a .py that EXISTS
  genuinely carrying none of the three         139

So an orphan count keyed on any ONE field OVER-reports: it calls provenanced witnesses orphans. scriptFile alone was wrong (qou-bake's own finding); scriptFile+computation is still wrong by 6.

The six: neutrino-mass-volume-exclusion, charm-mass-tower, charm-composite-volume,
h4-markov-character-decomposition, mu3-target-robustness-audit,
qbeta-meridian-holonomy-anchor-swing.

CAUTION ON THE NUMBER 6. A first pass reported 10 by substring-matching the key
names anywhere in the JSON; only 6 have a TOP-LEVEL `producer` naming a real
script. Quote 6, and say the method.

MY OWN CLAIM SURVIVES THE CORRECTION, checked explicitly rather than assumed.
a4-interface-magnitude-one-scalar-gate.witness.json (PR #6215) has NO
`computation`, NO `producer`, NO `scriptFile`; there is no
docs/audits/scripts/ script matching it (the pattern qou-bake's five follow);
and its cited audit doc, which exists, names no script. It is a genuine orphan
and is a SIXTH instance of qou-bake's class, distinct from its five keystones.

NEXT: a single detector checking all three spellings, replacing the per-field
greps. This is entry N of the detector-blindness taxonomy
(docs/audits/2026-08-15-detector-blindness-taxonomy.md) -- same shape as the
convention-C sqrt-variable spelling and the sys.path[:0] miss: a detector that
keys on ONE way of writing a thing, in a corpus that writes it several ways.

NOT DONE HERE. #6215 fixes one witness at its producer; this bean is the class.


RESOLVED 2026-08-30. Detector: computations/audits/witness_producer_resolution_audit.py
(--selftest, 7 checks). Audit: docs/audits/2026-08-30-witness-producer-resolution.md.

THE ANSWER IS 19, and every prior count -- INCLUDING THIS BEAN'S OWN -- over-reported:

  scriptFile only (qou-tekx)                298   15.7x
  + computation (qou-bake's correction)     145    7.6x
  + producer (THIS BEAN, last turn)         139    7.3x   <- my published number
  value-based, 'cites a real .py'           233   12.3x
  + convention + producer-call (final)       19      --

TWO CORRECTIONS TO THIS BEAN'S OWN CLAIMS.

1. TITLE IS WRONG: 'THREE ways'. There are NINE candidate keys, FIVE live
   (scriptFile 2642, computation 2679, producer 64, source 51, scriptPath 8).
   witness_provenance_attribution_audit.py already carried a DIFFERENT three
   (scriptFile/script/scriptPath) -- so the union was five before I started and
   I had not grepped for the prior detector.

2. '139 live witnesses carry none' is an OVER-REPORT BY 7x. The real figure is
   19. And the framing 'an orphan count keyed on ONE field OVER-reports' was
   directionally right but useless in magnitude.

THE INTERESTING RESULT: my value-based method (233) was WORSE than the key-based
one it replaced (139) -- the opposite of what I predicted. 'Does the witness
CITE a real .py' is STRICTER than 'does a provenance key exist', so it flags
more. Strictness is not accuracy. The key-based count was accidentally closer
because the `computation` key is present on 91% of witnesses and a witness with one
usually does have a producer, for reasons unrelated to that field's contents
(it holds the witness ID, not a script -- it names a producer on only 46 of
2679, i.e. 1.7%).

TWO BUGS IN MY OWN DETECTOR, opposite directions, both now fixed and recorded:
 - ORPHAN over-reported: missed the '_probe' SUFFIX (gswz_52_symmetrization ->
   gswz_52_symmetrization_probe.py), and the mention index tokenised only
   HYPHENATED ids so every underscore-named witness was invisible. Most of a
   30-item list.
 - FOUND_BY_MENTION over-reported: 4he-binding-full-pipeline, whose own
   scriptFile says '(legacy -- no matching producer found)', was rescued by
   witness_provenance_audit.py -- an audit that READS it and writes its own
   witness. 'Mentions the id and writes something' is not a producer signature.
   Now requires WitnessBuilder("<id>") or writing <id>.witness.json.

ALL 19 VERIFIED INDIVIDUALLY, not sampled. Six had a similarly-named script and
each was checked by hand: canonical_mass_table_extended.py writes
canonical-mass-table-extended and mass-table-ppb, NOT -242ppb;
meson_spectrum_predictions.py writes meson-spectrum-predictions, NOT
meson-spectral-analysis; tau_hat_n_proton_realisation.py writes -realisation,
NOT -level-1-empty; forward_ref_classifier.py, hecke_core_symbolic.py and
whitehead_volume_search.py write no witness at all.

SCOPE: says a producer EXISTS, not that it REPRODUCES the witness -- that is
witness_provenance_audit.py, strictly stronger where it applies but blind to the
213 resolved here by convention or producer-call. Nothing rewritten; no
canonical spelling proposed (owner's call).


NOTE ON THIS BEAN'S OWN TEXT: two words above were eaten by shell backtick
expansion when this body was appended (`computation` and `_probe` ran as
commands). Repaired. The committed audit doc and commit message used a quoted
heredoc and were never affected.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-30 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

In-progress in Round 99 PR litlfred/qou#8444.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

2026-12-19: claimed by thread 'Drain citation and exposition beans' (session_0151ZZJyjnZMK9NuavehPVTU). First step: measure which provenance key the tooling reads.


2026-12-19 owner card A (scriptFile is the one key; fix producers, re-run cheap ones, hold number changes). PR 15858 commit 9f0aef9f74, issue #15863.
- 78 producers now write scriptFile; boost-tiering probes wrote to cwd, fixed.
- 58 witnesses committed (key-only, or precision tail / timing / mp_dps 60->70).
- HELD, numbers move on re-run (still spelled producer on disk): computations/deltalambda/a4-h12-brunnian-deficit-measure.witness.json computations/deltalambda/borromean-h9-magnitude-lift.witness.json computations/deltalambda/brane-tower-level-coordination-edge.witness.json computations/deltalambda/c-knot-not-universal.witness.json computations/deltalambda/milnor-exact-coefficient.witness.json computations/deltalambda/s5so3-geometric-wlambda-borromean-lift.witness.json computations/deltalambda/s5so3-wlambda-borromean-lift.witness.json computations/deltalambda/vol-t-he3-snappy.witness.json computations/probes/a3_connected_channel/a3_pauli_column_cap.witness.json computations/probes/deuteron_descent_split/deuteron_descent_split_probe.witness.json computations/probes/edge_share_triangle_count/cell-share.witness.json computations/probes/edge_share_triangle_count/corpus-coulomb-share.witness.json computations/probes/edge_share_triangle_count/edge-share-t.witness.json computations/probes/edge_share_triangle_count/markov-cells.witness.json computations/probes/edge_share_triangle_count/shell-share.witness.json computations/probes/lone_edge_share/lone-edge-share.witness.json computations/probes/round74-devacuify-6qbv-b9cj.witness.json 
- NOT REWRITTEN (3-min cap, needs args, or writes elsewhere): computations/chi-helium-4-h12-at-qinv-50dps-colour-weighted.witness.json computations/chi-helium-4-h12-at-qinv-50dps.witness.json computations/deltalambda/helium-four-body-cluster.witness.json computations/h4-markov-character-decomposition.witness.json computations/probes/aomega-m3-pretzel-block-orthogonality.witness.json computations/probes/edge_share_triangle_count/weighted-network.witness.json computations/probes/large-a-trace-network-extension.witness.json folio/quantum-observable-universe/computations/probes/np-two-term-qed-mup-tension-probe.witness.json computations/probes/qcd_octonion_colour_strand/g2-hecke-search.witness.json computations/probes/word-level-epsilon.witness.json docs/audits/2026-08-26-borrowed-name-audit.witness.json 
- Non-Python producers not touched: tools/hecke-engine two_row_tower_trace.rs / tower_trace.rs, scripts/lean audit-driver; chi-helium-4-h12-at-q0-50dps-binding names 'chi-q-atomic-binding-lossless' (no such file).
Lists: /mnt/project-files/ad4t-triage-2026-12-19/agvb/.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22: claimed (thread "Clear stalled milestone items, part 1").

## 2026-12-22: scriptFile, second pass (thread "Clear stalled milestone items, part 1")
Measured on main 5aeaa30991: 3980 witnesses carry scriptFile, 718 do not (588 no provenance key, 111 `computation`, 19 `producer`). For 565 the producer is unique by file name; 281 of those already write scriptFile. Re-ran the 281 (60 s cap, mpmath 1.4.1): 133 kept because only metadata changed, about 50 have moved values and were left alone, the rest timed out or need missing inputs. They go in with the compute PR that follows #17502.
Fixed: four scripts read Lean files from QOU/Machinery, which moved to HeckeTemperleyLieb; three run again with no value moved (qbeta_wedderburn_bridge_probe also needs a retired proof block, left as is).
Left: 284 witnesses whose producer does not write scriptFile yet, 151 with no unique producer.
Moved values:
- me-additive-term-structure.witness.json
- multi-level-jet-sum.witness.json
- never-raises-dps-audit.witness.json
- one-loop-ambiguity-group.witness.json
- one-loop-triangulation-invariance.witness.json
- probes/b3-asym-over-sym-is-alpha-free.witness.json
- probes/beta_asymmetry_shape/beta-asymmetry-shape.witness.json
- probes/beta_bond_class_split/beta-bond-class-split.witness.json
- probes/beta_conversion_strong_split/beta-conversion-strong-split.witness.json
- probes/beta_conversion_strong_split/mirror-placement.witness.json
- probes/beta_difference_scaling/beta-difference-scaling.witness.json
- probes/beta_difference_scaling/beta-difference-slope.witness.json
- probes/beta_error_drivers/beta-error-drivers.witness.json
- probes/beta_light_band/beta-light-band.witness.json
- probes/beta_scope_drip_line/beta-scope-drip-line.witness.json
- probes/beta_tail_drivers/beta-tail-coulomb.witness.json
- probes/beta_tail_drivers/beta-tail-drivers.witness.json
- probes/beta_tail_drivers/beta-tail-extensive.witness.json
- probes/beta_tail_drivers/beta-tail-offset-origin.witness.json
- probes/beta_tail_drivers/beta-tail-pairing.witness.json
- probes/beta_tail_drivers/beta-tail-shell.witness.json
- probes/beta_tail_drivers/beta-tail-slope.witness.json
- probes/binding_error_anatomy/binding-error-anatomy.witness.json
- probes/binding_error_structure/binding-error-structure.witness.json
- probes/bpp-a-dependence-bound.witness.json
- probes/cable_cut_rank/cable-cut-rank.witness.json
- probes/cluster-substructure-edgeset.witness.json
- probes/count-channel-carrier-locus.witness.json
- probes/edge_share_unknown_mechanism/downstream.witness.json
- probes/electron-mass-origin-probe.witness.json
- probes/error_attribution/error-attribution.witness.json
- probes/framing_weights_binding_test/framing-binding.witness.json
- probes/framing_weights_binding_test/framing-degeneracy.witness.json
- probes/inter_alpha_cap/total-D.witness.json
- probes/isospin_bond_classes/isospin-bond-classes.witness.json
- probes/ladder_scale_law_h/law-h-ladder.witness.json
- probes/leray-dss-galerkin-search.witness.json
- probes/lone_edge_share/lone-edge-share.witness.json
- probes/pair-locality-shortfall.witness.json
- probes/strong_deficit_octahedral_cells/octahedral-cells.witness.json
- probes/su4_casimir_cusp_replacement/su4-casimir-cusp-replacement.witness.json
- qbeta/qbeta-ck-c5-slot-and-size-mismatch.witness.json
- qbeta/qbeta-counit-trace-transport-overshoot.witness.json
- qbeta/qbeta-fibre-projection-and-rou-sublocus.witness.json
- qbeta/qbeta-fibre-reality-selects-n.witness.json
- qbeta/qbeta-fibre-unit-circle-opens-route5.witness.json
- qbeta/qbeta-required-phase-target-provenance.witness.json
- qserre-gs-basis-check.witness.json
- rev-bounded-excess-lower-bound.witness.json
- rev-sqrt-n-upper-bound.witness.json
- whitehead-c0-tower.witness.json

## 2026-12-22 moved values traced (thread "Update the shape-of-a-drum work for the vacuum ring")
Causes of all 51 "Moved values", plus the leftovers from qou-vn63 and phase-b-lr-branching-constraint, are in /mnt/project-files/moved-results-2026-12-22/README.md. Each producer was re-run at its own commit and on main, and 17 moves were bisected to their commits. In summary:
- 26 moved with the binding rulings: site-sum Coulomb (#12889, 2026-12-07), the shell-term Richardson extrapolation (9aa0b994832, 2026-12-11) and the mass-table refresh ec9ff86bc18.
- 10 moved with constants: CODATA parse precision (69786ab2195) and CODATA 2022 inputs.
- 7 are bugs: multi-level-jet-sum gives nan (cited by sim:multi-level-jet-sum), bpp-a-dependence-bound fails 4 assertions, and others crash or fail on imports.
- 15 are noise or run settings.
No committed value has been changed. The owner card on how to refresh them is pending.

2026-12-22: PR #17570 merged: 133 witnesses gained scriptFile and three scripts read the H3/H4 Lean files from their new folder. PR #17625 merged: the compound-shift part is retired. Open: the witnesses listed above and the owner card on the 51 moved values (other thread).

## 2026-12-24 no owner question left on the 51 moved values (thread "Clear stalled milestone items, part 1")
Measured on main 6dec31ca1a8. The owner already answered: card tap 2026-12-22 22:07:01Z, "Refresh, work items for bugs" (docs/coordination/owner-rulings.md). PR #17734 merged 2026-12-22 23:18Z refreshed 45 of them, with the six flipped preregistered verdicts recorded. The bug items qou-mece, qou-ca27, qou-rpl3 and qou-pa02 are completed; only qou-b56c (bpp-a-dependence-bound, retire or re-baseline) is open and has its own question. The 17 files held on 2026-12-19 all carry scriptFile on main. Left over: ElectronCountRigidity.lean lines 36-37 still quote the old 806421x and 6.0000012400 in the docstring, and the scriptFile spelling work of 2026-12-22.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

## 2026-12-27 17:10Z (thread "Drain stability beans, slice 1")
PR #20831: ElectronCountRigidity docstring now quotes the refreshed witness (3.8e8 separation, best real 5.9999999974); scriptFile added to 9 witnesses whose computation/producer field names an existing script. Measured on main: 392 witnesses carry no provenance field at all, 41 name a producer that does not resolve to a file, 2 more named scripts the provenance audit rejects (markov-trace-two-row-tower, lean-axiom-field-and-mathlib-gap-audit), left alone. Remaining: the 392 + 41, which need per-witness tracing.

## 2026-12-27 17:40Z share claimed (thread "Drain stability beans, slice 4 of 5")
Coordinator asked slice 4 to take a share. Slice 4 takes the TRACING of the 392 witnesses with no provenance field: find each producer by the script that names the witness file, and write a ledger (witness, producer, evidence). Slice 1 keeps the 41 unresolved producer names and any witness edits; slice 4 hands the ledger over rather than editing witnesses.

2026-12-27 17:5xZ (slice 4): ledger written, /mnt/project-files/agvb-trace-2026-12-27/ (README.md + trace.tsv). Of the 392 no-provenance witnesses, 365 have a named producer (317 unique writer by name, 16 by name tiebreak, 32 by the adding commit touching one .py), 27 need a read (7 ambiguous, 7 multi-.py commit, 13 commit with no .py). No witness edited; handed to slice 1 for the scriptFile edits.

2026-12-27 18:0xZ (slice 4): the 27 were read by hand; all 392 now have a named producer (ledger updated, verdict read-by-hand). 15 use computed names, 3 generic names in pairing_strand_scale, 4 chi caches from per_irrep_pole_atom.py, 1 audit. 3 already record a producer under spellings no count checks: nested witness.scriptPath, nested provenance.producer (a Lean file, old content/ path), and a C program named in the description. Ledger: /mnt/project-files/agvb-trace-2026-12-27/.

2026-12-27 18:2xZ (slice 4, PR #20785 0cfa3d1e26): unresolved producer names: 36 on main (15 resolve loosely). 21 given scriptFile (renamed/moved scripts, crates/ move, computed names); 2 stale top-level audit copies to fsh-guts retired-witnesses/2026-12-27-superseded-top-level-audit-copies; left with reasons: 4 h2plus (producers in bin), canonical-mass-table-242ppb (hand-authored, adjudicated), meson-spectral-analysis (orphan, still cited), alpha-cluster-recursion (_deprecated) and 2 .sage producers (the audit cannot resolve them). Provenance audit NOT_A_PRODUCER 0, SCRIPT_MISSING 5 unchanged. Table: /mnt/project-files/agvb-trace-2026-12-27/unresolved36.md.

## 2026-12-27 18:50Z, thread "Drain stability beans, slice 1 of 5"

From slice 4's ledger (/mnt/project-files/agvb-trace-2026-12-27/trace.tsv): scriptFile added to 354 witnesses on PR #20831 (commit 84a8adc2d2). 11 ledger rows not applied because the provenance audit rejects them: 5 NOT_A_PRODUCER (hh1-h5-dim, bring-quotient-ramification, racah_sg_check, qcollatz_cycle_census, qcollatz_divergence_probe) and 6 scripts outside computations/ that a bare basename does not resolve (keystone-step1-gate, composite-beta-error-split B_3d_cas and B_pred, qbeta-chain4 demazure and wenzl-qpoch, qbeta-daha-macdonald). Audit after: NOT_A_PRODUCER 0, SCRIPT_MISSING 5 (= main). Remaining: those 11, slice 4's 27 hand-read rows, and three witnesses that record a producer under another spelling (nested scriptPath, a Lean provenance.producer, a C program); the audits should learn those spellings rather than get a Python scriptFile. Unresolved producer names went to slice 4, PR #20785.

## 2026-12-28 (thread "Drain stability beans, slice 1 of 5", PR #20831)
- scriptFile added to 22 of slice 4's 27 hand-read rows, where the producer is in the same folder.
- Reverted b283a3a288: the 5 NOT_A_PRODUCER rows (hh1-h5-dim, bring-quotient-ramification, racah_sg_check, qcollatz_cycle_census, qcollatz_divergence_probe) stay without scriptFile. Their producers print or write under another name. To fix this, either each producer writes its own witness, or the audit learns that spelling. Branch audit: NOT_A_PRODUCER 1 (markov-trace-two-row-tower, pre-existing), SCRIPT_MISSING 7 (none touched).
- Not applied, still open: mu-lambda-content-casimir (slice 4's pick mu_lambda_probe.py READS it; the true producer is unknown); 2 _deprecated leray copies; cyclotomic-boundary-s1-scan (written by a C program); weak-isospin-t3-grading (written by a Lean file); 6 rows whose producers sit outside computations/.

2026-12-29: PR #20831 merged (main 0d29dd84dd), which carries the slice-1 work above. The open items listed above stay open.

## 2026-12-29 — consequence of 84a8adc2d2 (PR #21510, issue #21509)

Adding `scriptFile` to a witness whose producer never stamps a `scriptHash` makes the
accuracy scorecard judge it, and it then reads `self_unverifiable` = SELF-stale. Nine such
witnesses blocked `generate-accuracy-scorecard.py --check` (site publish). Lesson: when a
scriptFile is added, the producer must also call
`WitnessBuilder.stamp_staleness_metadata(...)` and be re-run in the same PR.

- 8 producers now stamp provenance (#21510).
- `min-rule-simplex-cap`: producer cannot run on main (patches the source text of
  `precompute_complex_for_a` that qou-sdx0 rewrote to exact radicals). Its scriptFile is
  removed again. OPEN: rewrite the min-rule arm for the radical form, or retire it.
- `one-density-three-radii`: its `coulomb_ball` arm called `coulomb_energy_mev(Z, A)`, whose
  default became the FCC site sum on 2026-12-07, so the "ball" arm read the site sum scaled by
  q0^2/c. Fixed with `cell="q0sq"` (E_C(208Pb) back at 556.02 MeV).

## 2026-12-30 — Wave-2 `qou-5vkl` Reconciliation Note
- **Ruling & landed state (`origin/main` @ `1416b836a58e`):** Canonical `scriptFile` provenance migration is ruled (`docs/coordination/owner-rulings.md:301,2066`) and merged via PRs `#20785`, `#20831` (`0d29dd84dd`), and `#21510`. Remaining ~11 non-Python/external/unresolvable witness rows and `min-rule-simplex-cap` are mechanical tooling/provenance hygiene, not waiting on an owner ruling.

## 2026-12-30 Wave-7 Post-`#21664` Live Measurement & Ready PR `#21744` (`qou-sw29` S1)

Measured cold on post-`#21664` `origin/main` (`1416b836a58`) across `5,208` live dict witnesses (excluding `_deprecated/`):

- **Pre-`#21744` key distribution across `5,208` live witnesses:**
  - `scriptFile`: `5,164` (`99.16%`), `computation`: `4,166`, `producer` (top-level + `provenance.producer`): `121`, `source`: `80`, `witness.scriptPath`: `8`, `script`: `1`, `command`: `1`.
  - Missing `scriptFile`: `44` witnesses (`17` carrying no provenance key + `27` carrying an alternate key).
- **Landed in Ready PR `#21744` (`Closes #21743`, HEAD `4a9e6f70e1b4b3c0864aff00567a4caf9669dc82`, `0` numerical/algebraic data drift):**
  1. Extended `computations/audits/witness_producer_resolution_audit.py` (`14/14` `--selftest` checks passing) to inspect nested `provenance.<key>` (`42` live witnesses) and `command` fields and to index/resolve `.lean` and `.c` producers across legacy `content/ -> folio/` moves (`weak-isospin-t3-grading.witness.json` -> `WeakIsospinT3Grading.lean`, `cyclotomic-boundary-s1-scan.witness.json` -> `computations/cyclotomic_boundary_s1_scan.c`), bringing **`RESOLVED` to `5,167 / 5,208`** (`FOUND_BY_CONVENTION: 14`, `FOUND_BY_PRODUCER_CALL: 9`, `NAMED_BUT_MISSING: 4` [all 4 fixed in open PR `#21654`], `PRODUCER_DEPRECATED_ONLY: 0`, `ORPHAN: 14`).
  2. Normalized `5` fast disjoint `qou-agvb` / `NOT_A_PRODUCER` producers (`aomega_m2_bps_cohomology.py`, `uehling_a50_probe.py`, `bring_quotient_ramification.py`, `racah_sg_check.py`, `qcollatz_divergence_probe.py`) to write their `.witness.json` directly via `atomic_write_json` with repo-relative `scriptFile`, `q0Anchor`, and `WitnessBuilder.stamp_staleness_metadata`:
     - Missing `scriptFile` drops `44 -> 42` (plus `-1` in open PR `#21645` -> `41`, and `-4` in open PR `#21530` -> `37`).
     - `witness_provenance_audit.py` **`NOT_A_PRODUCER` drops `5 -> 1` corpus-wide** (leaving only `min-rule-simplex-cap.witness.json`, whose producer fails to import on `main` and feeds `ACCURACY.md`).
- **Complete categorization of the remaining `42` non-`scriptFile` live witnesses (`37` after `#21645` & `#21530` merge):**
  - `5` in-flight in open PRs: `stage5_exact_moment` (`#21645`); `stage1_selfenergy_realstate`, `stage2b_virtuality_dispersion`, `stage3_realstate_cut`, `qanalog-of-twelve` (`#21530`).
  - `1` unmounted-library fast probe (`lone-edge-share-paired.witness.json`: producer `lone_edge_share_probe.py --paired` already stamps `scriptFile`, needs `QOU_LIBRARY_DIR` mounted to re-run).
  - `2` `ACCURACY.md` upstream inputs (`composite-beta-error-split-B_3d_cas_MeV`, `composite-beta-error-split-B_pred_MeV`).
  - `4` producers outside `computations/` (`docs/audits/scripts/`: `keystone-step1-gate-wrt-vs-wlambda`, `qbeta-chain4-demazure`, `qbeta-chain4-wenzl-qpoch`, `qbeta-daha-macdonald` — resolve once `#21654`'s repo-root fallback in `computations/witness_provenance_audit.py` lands).
  - `4` non-Python producers (already `RESOLVED` in `witness_producer_resolution_audit.py`): `2` Sage (`bring-jacobian-isogeny-factors`, `lever1-bring-period-trB`), `1` C (`cyclotomic-boundary-s1-scan`), `1` Lean 4 (`weak-isospin-t3-grading`).
  - `2` contended audit witnesses (`qou-v0t8`: `e0-calibration-audit`, `lean-axiom-field-and-mathlib-gap-audit`).
  - `10` long-running / specialized multi-hour physics sweeps (`4` `h2plus-*`, `mu-lambda-content-casimir`, `4he-binding-full-pipeline`, `4` heavy nuclear/molecular tables).
  - `14` true historical / hand-authored orphans (`canonical-mass-table-242ppb`, `meson-spectral-analysis`, `7` `chi-*-at-q40219d50-50dps`, etc. — tracked for archival/producer decision).

Claimed by Swarm-1 (2026-12-31 15:29Z)
