---
# qou-c76x
$schema: bean/1.0.0
title: 'The ³He pair-knot probe''s ''31% covered'' Coulomb claim is stale: upstream coverage is now 5.91%'
status: completed
type: bug
parent: qou-10v9
priority: normal
tags:
    - milestone-drain-2026-12-15
created_at: 2026-12-15T14:39:35Z
updated_at: 2026-12-21T22:13:00Z
---

charge-coulomb-tn3he-derived.witness.json: fraction_of_split_covered moved 0.2897 -> 0.0591 in db484518e0 (2026-11-27, 'refresh on the ruled nucleon word'; owner ruling 2026-09-05 made the confinement core beta_Bor = (sigma_0 sigma_1^-1)^3; B_pp 2.12836 -> 0.434439 MeV, remaining factor 3.45x -> 16.91x).

computations/probes/he3_pairknot_composite_lp_probe.py still asserts 0.1 < covered < 1 (magnitude_open_partial_not_closed) and quotes '31%' in its docstring, verdict and witness prose. Re-run on 2026-12-15 (PR for bean qou-f7af): the assertion flips 1 -> 0, allPassed True -> False. Unmodified main producer gives the same 0, so the flip is upstream, not the LP migration.

Other places quoting the old figure (grep on main, 2026-12-15): computations/probes/mtower/briefs/f10j_cable_register.md:104 ('~31% of the split'); dated audits docs/audits/2026-06-03-charge-coulomb-tn3he-derived.md:34 and docs/audits/2026-07-13-mirror-split-one-third-mechanism-probe.md:62 (historical records). No paper block (folio/**) quotes it.

Done when: the probe's assertion and prose are restated for the ruled word (decide whether 5.91% is 'partial coverage' or the route is closed), the f10j brief is corrected, and the witness passes or records a stated negative. Site-sum Coulomb owner: thread 'Probe lattice stiffness and anisotropy'.

## 2026-12-15 site-sum Coulomb does not replace this route (thread "Probe lattice stiffness and anisotropy")
The FCC site-sum Coulomb (merged #14648; Fock-Slater arm #14730) is a separate route: the direct, isospin-averaged
pair sum over the first A FCC sites, not the β_Bor pair-knot B_pp. It does not restate or supersede the coverage
claim here. For context only (diagnostic, not a replacement): its ³He direct E_C at d = (3/2)λ̄_π is 0.594 MeV
(Y½ spread), 0.673 (Y4), 0.679 (point), against the measured ³H–³He split of 0.764 MeV. In #14730 the light-phase
mirrors, ³He included, keep the producer's light-sector Coulomb.

## Filed 2026-12-15

Filed under milestone qou-10v9 (Compute & accuracy) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-21T22:13Z (thread "Work the backlog, lane 1 of 3 (evening)")
PR #16971: probe prose, assertion and the f10j brief restated for the ruled word. Coverage 5.91%: partial, not closed. The former 10% floor is reported as meets_10pct_floor: false and no longer asserted. Close on merge.

## 2026-12-22T10:15Z (thread "Work the backlog, lane 1 of 3 (evening)")
PR #16971 merged 09:57Z. The restatement this bean asked for is on main; the 5.91% coverage is a recorded partial result, not a closure.
