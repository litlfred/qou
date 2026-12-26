---
# qou-aq30
$schema: bean/1.0.0
title: 'vacuum-aether axiom audit red on main: 67 new or grown over-hypothesis findings'
status: in-progress
type: task
created_at: 2026-12-22T17:20:28Z
updated_at: 2026-12-23T01:25:00Z
parent: qou-trd0
---

Gate re-measure 2026-12-22 on main 44cb18e907: `python3 scripts/vacuum-aether-axiom-audit.py --check` reports FAIL (67 new/grown over-hypothesis debt findings), spread one or two per block across the .md narratives (for example dynamics-of-the-vacuum/braiding-eigenvalue-extraction.md field_on_ring_algebra 1 -> 2). Full list: re-run the command. Done when: each finding is restated on the vacuum ring, or recorded as a field-bound exception with its reason, and --check is green. Content change; owner card first.

_2026-12-23T17:13:17Z_ — Claimed by aq30 — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Claimed by thread 'Drain the open-conjectures backlog lane': FIRST HALF, C-locale sorted findings 1-181 of `python3 scripts/vacuum-aether-axiom-audit.py --check` on main 0581a9b2f1 (363 findings now, not 67; ends at QOU/MathlibExt/Plucker/Places.lean). Second half: thread 'Prove cited formal-group results in Lean'. Restated (local branch aq30, patch in /mnt/project-files/open-conjectures-lane/aq30/): ExactJetRemainders vertexTrace_exact/singletCorrection_exact, KestenFusionGap kesten_ratio_sq_add, BaryonPressureLadder h_sq_eq_pressure now on (k, δ, h) with h^2 = δ^2 - 4; DECNavierStokes viscosity section over CommRing with inverses of q and 2. Remaining 138 files: hand-reviewed reasons in vacuum-aether-exceptions-first-half.json, to land in docs/audits/vacuum-aether-exceptions.json once the other thread's PR adds that file. Owner card posted 2026-12-23.

## 2026-12-23, second half (thread 'Prove cited formal-group results in Lean', https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o)

Restated over a commutative ring, on branch claude/project-thread-6o5ijh: uniqueness of the Markov weights, characters of braids side by side, the trace identity with its weights, the splitting of the tensor powers, conjugation of the shell blocks, the three-strand Casimir, Jimbo's trace, the centre of H_n(q), the Plancherel weights, the spectral sequence and the symmetric point. The other 161 files are in `docs/audits/vacuum-aether-exceptions.json` with a reason each, and `scripts/vacuum-aether-axiom-audit.py` reads that file. After this lands, the first half adds its 138 entries and its restatements, and then `--check` is green.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

First half landed: PR #18559 merged 2026-12-24 (restatements in ExactJetRemainders, KestenFusionGap, BaryonPressureLadder, DECNavierStokes, FuchsianFormal, GLnResidues, CupChangeOfGenerators; 138 entries in docs/audits/vacuum-aether-exceptions.json; DR-2535). Second half and the script change: PR #18579 (thread 'Prove cited formal-group results in Lean'), which also carries the three late entries of this range. Close this bean when #18579 merges and `python3 scripts/vacuum-aether-axiom-audit.py --check` is clean.

## 2026-12-24 (thread 'Prove cited formal-group results in Lean')

PR #18579 merged 07:31Z. On main a63cb6210b `--check` still reports 8 findings, all from pull requests merged since the count: Fig8WadaKitano.lean, GaugeTheory.lean, and six .md blocks. I take these; the bean closes when they have landed.

## 2026-12-26 (thread 'Prove cited formal-group results in Lean')

The 8 findings above landed with PR #18819. Since then 95 new findings came in with other pull requests. 30 or more of them were fields that `docs/audits/base-ring-exceptions.json` already reviews; PR #20085 makes the audit read that list, which leaves 65: wording such as "over a field" in text blocks (many are credits to prior work) and `gratuitous_post_tau_fibre`, `chiral_q_on_bar_even`, `overbundled_qou_axiom`. These 65 need a reading one by one; text changes and new exceptions need an owner card.

19 statements over a field are restated over commutative rings with complete Lean proofs, on one branch (bundle `/mnt/project-files/field-statements-2026-12-26/field-statements-over-rings-2.bundle`, bundle and branch refreshed as main moves). The owner card for the pull request is open. Left after it: credits and remarks that need a written exception, two `overbundled_qou_axiom`, and about 24 findings in Lean files that are not read yet.

The rest is read. Merged into the same local branch and bundle (`claude/field-statements-over-rings-2`), one owner card for all of it: the octet and singlet split of matrices (n a unit), the pair-counting energy (2 not a zero divisor, new file `QOU/Nuclear/PairClassEnergyRing.lean`), the indefinite trace form (ordered commutative ring) and two sentences are restated; the field-only Deligne-factor theorem is dropped, because `deligneFactor_intended_of_domain` contains it; 41 files get a written reason in `docs/audits/vacuum-aether-exceptions.json`. With this branch, the 19 statements and PR #20085 together the audit should be clean, up to findings from later pull requests.
