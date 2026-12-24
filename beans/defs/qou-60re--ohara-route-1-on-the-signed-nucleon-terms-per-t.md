---
# qou-60re
$schema: bean/1.0.0
title: 'O''Hara route 1 on the SIGNED nucleon terms, per term, no combining (issue #10885 part 2) — topology done, energies unfinished'
status: todo
type: task
priority: normal
created_at: 2026-12-05T09:30:00Z
updated_at: 2026-12-05T09:30:00Z
parent: qou-v2om
---

Owner, 2026-12-02: "correct, then redo". The correction is done: PR #10886, merged, withdrew route 1's sign-erased candidate rows and its conjugacy claim. This bean is the **redo**: route 1's link Möbius energy (`computations/probes/ohara_link_energy/`), run on the four signed braid terms of each nucleon (`pyhecke.atom.build_nucleon_nf`). Results are reported **per term with no combining**, because owner default B4 defines no energy for a sum.

## State: the run stopped at a usage limit on 2026-12-02

All saved on branch `claude/ohara-route1-signed-terms-wip-2026-12-05` (`05e0c82c28`) under `computations/probes/ohara_link_energy/signed_wip/`. Read `WIP-STATUS.md` there first.

**Done, exact (`topology.json`; pre-registered before any energy was computed):**
- **Builder check:** the four terms, each weighted ¼, sum to `build_nucleon_nf_mp` within 1.3e-51 (proton) and 2.7e-51 (neutron).
- **8 terms, 5 distinct braids:**
  - P+− = N++ (verbatim);
  - P−−, N+− and N−+ are equal once freely reduced;
  - distinct: P++, P+−, P−+, P−−, N−−.
- **All five are 2-component links whose two components are each unknotted.** Linking numbers: P++ 2, P+− 2, P−+ 1, P−− 1, N−− 0.
- **The five are pairwise different links:** Jones polynomials differ, even up to mirror image, and so do Alexander polynomials.

## Done when
- [ ] Stage-1 and stage-2 flows completed (`queue.sh`). 56 stage-1 runs exist, not yet analysed.
- [ ] Calibration controls (Hopf → 2π² mutual; trefoil) re-run in the same batch.
- [ ] Analysis written in the style of `../multistart/ms_analyse.py`: per distinct link, the best upper bound ± error, the number of distinct minima, and pairwise separation under the pre-registered rule.
- [ ] `results.md`: per term, nothing combined; states that the nucleon itself has no energy under B4.
- [ ] Float64 lines annotated `# float64-ok:`, and absolute `/tmp/...` scratch paths in the scripts made relative.
- [ ] Merged by PR with the owner's "merge it"; issue #10885 then closed by the owner.

## Rules
- No Q_β, CODATA or mass number anywhere.
- Every value is a float64 upper bound from flow.
- Whether minimisers exist for links is open (FHW Theorem B covers prime knots only).
- An embedding energy is a link-type quantity, so it cannot see the ½ coefficients.

## Open questions (owner)
- **"No gluon" and the γγ letters.** Does the 2026-08-30 "no gluon" ruling cover the gluon letters in the γγ nucleon words? Owner answer on 2026-10-10: "don't think so", tentative, with the implications wanted both ways. That is recorded on `qou-cds1` / `qou-99qc`. It does not block this bean.
- **B4.** Is a sum of braids ever to be given an energy? If so, by what rule? Until the owner rules otherwise, per-term reporting is the most this route can say about the nucleon.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
