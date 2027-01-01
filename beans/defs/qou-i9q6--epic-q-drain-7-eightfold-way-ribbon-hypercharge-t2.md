---
# qou-i9q6
$schema: bean/1.0.0
title: 'EPIC [Q-Drain-7]: Eightfold Way, Ribbon Hypercharge T2 & Math-Only QFT / Standard Model Cores'
status: scrapped
type: epic
priority: high
created_at: 2026-11-23T20:55:49Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-0uga
blocking:
    - qou-xip2
---

**Theme:** Eightfold Way, Ribbon Hypercharge T2 & Math-Only QFT / Standard Model Cores
**Rationale:** Formalizes ribbon-twist hypercharge T2/T2b, S(U(3)xU(2))/Z_6 sin^2(theta_W)=3/8, U-spin Coleman-Glashow, octonionic 1+3 split, and sRow3.
**Child Beans (12):** `qou-qvpl`, `qou-kebu`, `qou-txc1`, `qou-pwz4`, `qou-hkgd`, `qou-jkmh`, `qou-8fw2`, `qou-gen3`, `qou-ewsb`, `qou-krgl`, `qou-nu01`, `qou-tcpx`

### Prioritized Beans in This Batch
- **`qou-qvpl`** (`critical`, `todo`) — T2: second crossing invariant (hypercharge) via ribbon twist *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-kebu`** (`high`, `todo`) — T2b: derive per-strand twist multisets from framed braid words
- **`qou-txc1`** (`high`, `todo`) — QFT-1 (math): S(U(3)×U(2)) ≅ (SU(3)×SU(2)×U(1))/Z₆ and sin²θ_W = 3/8 as a hypercharge trace ratio; Bring pushforward producing the embedding as a conjecture *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-pwz4`** (`high`, `todo`) — Formalize Eightfold Way U-Spin Charge Invariance, Microscopic Coleman-Glashow Borromean V3 QED Identity, & Lambda-Sigma0 e_{(2,1)} Sub-Projector Resolution
- **`qou-hkgd`** (`high`, `todo`) — Formalize Octonionic Colour SU(3) Le-Stable 1+3 Splitting (C + C^3) & 6D Colour Triplet Restriction
- **`qou-jkmh`** (`high`, `todo`) — Close sRow3 Derivation Seam: Prove >=3-Row Signed Springer-Dimension Table from Frame-Robinson-Thrall Hook-Length dimHLF & nStatList in Lean
- **`qou-8fw2`** (`high`, `todo`) — SM/Eightfold Worker Pkg 2 (Q-Gap-8): W_3*-Framed Hypercharge Y, Ordered Content-to-Braid Map, Lambda-Sigma Split & 2nd-Order GMO
- **`qou-gen3`** (`high`, `todo`) — SM/Eightfold Worker Pkg 1 (Q-Gap-7): N_gen=3 Bring Zero-Mode Count, S_3⊂S_5 CKM/PMNS Overlap Textures, & Satellite Tau Carrier
- **`qou-ewsb`** (`high`, `todo`) — SM/Eightfold Worker Pkg 3 (Q-Gap-9): Categorical Higgs Mechanism, EWSB Scale v_EW & m_H, and UV-to-M_Z RG Thresholds (sin^2 theta_W, alpha_s)
- **`qou-krgl`** (`high`, `todo`) — Adversarial Audit & Compute/Manuscript Sync for Eightfold Way & Standard Model Gap Closures
- **`qou-nu01`** (`medium`, `todo`) — SM/Eightfold Worker Pkg 4 (Q-Gap-10): Non-Zero Neutrino Mass Lift Above Unknot Vol(0_1)=0 & Dirac vs. Majorana Framing Test
- **`qou-tcpx`** (`medium`, `todo`) — SM/Eightfold Worker Pkg 5 (Q-Gap-11): Strong-CP theta_QCD=0 via 3x3 Singlet Writhe Cancellation & Multiscale Yang-Mills Freeze-Out *(Rule 13a: 0-instance classes: `ColorSectorCPEven`)*

### Worker Protocol
- Claim individual child beans via `beans update <bean-id> --status in-progress --body-append "Claimed by <branch> (YYYY-MM-DD)"`.
- Never mark a bean `completed` while an uninstantiated conjecture `class` or explicit `stays open` item remains (AGENTS.md Rule 13a).
- Enforce single-thread CPU caps (`LEAN_NUM_THREADS=1`, `nice -n 15`), zero float64 (`mpmath` >= 50-80 dps), and zero fitting.

Batch 7 Q-Drain-7 complete on origin/claude/backlog-drain-batch7-20261123 (615959eeda2): Su3Su2U1Z6GroupAndCommutant.lean + HopfFramingAndHirzebruchDefect.lean + 80-dps witness staged.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-hksc` -> `qou-5vkl`. An epic's parent must be a milestone; the old parent `qou-hksc` is a session epic whose parent is the milestone `qou-5vkl`. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.

## Triage Closeout (2027-01-01)

Status set to `scrapped`. Empty 2026-11-23 temporary swarm-batch index card (`Q-Drain-7`, 0 child beans parented here; 13/15 cited beans completed). Every still-open cited bean remains open under its real topical epic.
