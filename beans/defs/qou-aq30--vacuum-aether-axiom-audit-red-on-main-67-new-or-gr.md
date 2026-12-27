---
# qou-aq30
$schema: bean/1.0.0
title: 'vacuum-aether axiom audit red on main: 67 new or grown over-hypothesis findings'
status: completed
type: task
created_at: 2026-12-22T17:20:28Z
updated_at: 2026-12-27T02:55:00Z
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

2026-12-27: the owner approved both cards (00:14:33Z and 00:15:16Z, DR-2900 and DR-2902). litlfred/qou#20085 (audit reads the reviewed list) and litlfred/qou#20311 (22 restated results, 41 reasons) wait for the merge thread. After both, three findings remain, in texts that reached main later:
- `nuclear-interactions/bond-sum-trace-isospin.md` (c): "over a field of characteristic zero" can become a commutative ring in which 2, n(n-1) and f are units; (b) then divides. Needs Lean for the divided form.
- `mechanics-of-the-aether/oq-su2-little-q-jacobi-basis.md` and `nuclear-interactions/casimir-polynomial-n-strands.md`: the statement is over a ring already; "field" is only an example of the condition on q. A reviewed exception or a small rewording, on a card.
After the merge of #20311, repeat the text and Lean agreement review of the 23 pages listed as `agreement:stale`.

`bond-sum-trace-isospin` (c) is done in litlfred/qou#20320 (2026-12-27): the mean over a commutative ring, `mean_bond_sum` and `four_mul_content`.

2026-12-27 00:55Z: the owner accepted the two remarks (DR-2903); the reasons are in litlfred/qou#20085. With #20085, #20311, #20310 and #20320 merged onto main of about 01:00Z, three later findings remain: `QOU/QuantumGroup/PodlesStrongGrading.lean` (21 -> 37), `QOU/StandardModel/HeckeH3Model.lean` (49 -> 61, 4 excepted), `maps-between-strands-basis.md` (0 -> 2). Not read yet.

2026-12-27, about 02:30Z: litlfred/qou#20085 is merged; #20311 (14c148c2c9) and #20320 (fe8efcf5f2) wait for the merge thread, with the text and Lean of their 24 pages read again. On main d213ceefd3 with both, six findings are left: `PodlesStrongGrading`, `HeckeH3Model`, `StrandSumQuantisation`, `BringContact`, `BringOsculatingDivisor` and `maps-between-strands-basis.md`. All six are read and none needs a restatement. The entries with their reasons are in `/mnt/project-files/field-statements-2026-12-26/record-six-reasons.py`; with them `--check` is clean. They wait for the owner's card.

2026-12-27, closed: litlfred/qou#20311 (02:45:47Z) and #20347 (02:45:50Z, six reviewed reasons, DR-2904) are merged. On main 24f936ec4d `python3 scripts/vacuum-aether-axiom-audit.py --check` is clean. A finding from a later pull request needs a new bean, and a new exception needs the owner's card.
