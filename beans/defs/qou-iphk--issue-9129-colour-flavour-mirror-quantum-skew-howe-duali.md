---
# qou-iphk
$schema: bean/1.0.0
title: 'Issue #9129: Colour–flavour mirror: quantum skew Howe duality on colour ⊗ flavour'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-23T16:45:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/9129 (no bean was named in it).
Merged PRs that reference it: #9130.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Follow-up to #9106 / #9107. On 2026-11-22 the owner chose "Prove it, plus fetch literature" on the card that asked whether to prove the colour–flavour mirror next.

**Goal.** Prove that, in the q-exterior states of colour ⊗ flavour, a colour shape λ pairs with the flavour shape λ′. This is quantum skew Howe duality. Start with the colour-singlet slice at n = 3, then cite the standard result.

**Literature to ingest.** These papers are not in `library/`, and arXiv returns 403 from this container, so the owner has to upload them:
- Cautis, Kamnitzer and Morrison, *Webs and quantum skew Howe duality*, Math. Ann. 2014, arXiv:1210.6437
- Jimbo 1986, *A q-analogue of U(gl(N+1)), Hecke algebra and the Yang–Baxter equation*
- Letzter, *Coideal subalgebras and quantum symmetric pairs* (arXiv:math/0103228), or Kolb, *Quantum symmetric Kac–Moody pairs* (arXiv:1207.6036)
- Greenberg 1964 (parastatistics) and Han–Nambu 1965

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. #9130 proved the colour-singlet slice at n = 3. Open: the general skew Howe pairing and its citations; Cautis-Kamnitzer-Morrison, Jimbo 1986, Letzter/Kolb, Greenberg, Han-Nambu are not in library/ (owner upload needed).

2026-12-05: row slice and eigen-tensor criterion in PR #11738; general pairing cited by Ref. Open: mixed shape (2,1), library PDFs.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-23: proved, waiting for the owner's card (thread "Prove cited quantum-group results in Lean")

`QOU.SkewHowe.quantum_skew_howe_duality` (`BraidKnotOctonion/SkewHowe/`): for any modules C, F over H_n(q), any n, any commutative ring with q and all 1 - q^m units, the q-exterior states are the sum over lambda of (pi_T C) x (pi_T' F), equivariant for commuting maps; `skewHoweGL` is the gl_d x gl_f case. No sorry; axioms propext, Classical.choice, Quot.sound. Paper: `prop:quantum-skew-howe-duality` with proof. Local branch only until PR 18094 merges and the owner says yes. Layer sizes: BalancedTensors ~370 lines, TableauUnits ~290, SkewHowe ~300.

- 2026-12-23 (R5-N1): in PR #18374, head e67891a5d3, owner card tap 13:57Z (DR-2418); handed to the merge steward. Close after the merge.

- 2026-12-23 16:45Z: CLOSED. PR #18374 merged 16:25:14Z as bf58af1439 (DR-2418). Proved in Lean: quantum skew Howe duality on n strands, over every commutative ring in which q and all 1 - q^m are units. No sorry; axioms propext, Classical.choice, Quot.sound.
