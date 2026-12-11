---
name: bring-m1b-m3-proposal-vet
description: 2026-12-03 PR #10930 — external M1b/M3 Bring proposal vetted; no gap closed; H1(Bring;Z)_{S5}=0 kills q-deformed boundary
metadata:
  type: project
  modified: 2026-12-03T13:30:21.575Z
---
PR litlfred/qou#10930 (issue #10929), merged 2026-12-03.

- M1b proposal ((2,4,5) generates S5, least genus 4) was already in Lean on main (`closure_S_A`, `s5_least_genus_four` modulo hEuc). New: the 120 (2,4,5) generating vectors form one Aut(S5) orbit, so the genus-4 S5 surface is unique. It pins QOU's genus only given G2 plus a "least genus" postulate. Bean qou-m1bg (germ stabilisers) is a different statement and was already completed.
- M3 proposal (q-deformed cellular trace): H1(Bring;Z)_{S5} = 0, so no nontrivial S5-invariant rank-1 twist exists. H1 = 2·(2,1³). A Hecke trace built this way has nonzero (1³) weight, so it is not the convention-D trace. The claim (2,1³)|S3 = (1³)+(2,1) is wrong (dimension 4 vs 3); the earlier nine-gap review had marked it right.
- Lean: `BringM1bM3ProposalVet.lean` proves (0;3,3,3) excluded by parity and that a uniform invariant dart weight is trivial.

Still open: G2, G3, qou-yslf, and the hEuc cases (2,3,6), (2,4,4), (2,2,2,2) in Lean. See [[bring-genus-four-lean]].
