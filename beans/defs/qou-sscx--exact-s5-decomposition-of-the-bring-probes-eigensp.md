---
# qou-sscx
$schema: bean/1.0.0
title: Exact S5 decomposition of the Bring probe's eigenspaces and harmonic H1
status: todo
type: task
priority: normal
created_at: 2026-11-25T16:11:56Z
updated_at: 2026-12-18T23:29:38Z
parent: qou-qrrb
---

Riera-Rodriguez (pjm-v154-n1-p09-s, PDF p.5) gives the S5 action on H1(B,Z) as twice a 4-dim irreducible. Check that the probe's 8 harmonic 1-cochains carry the same representation, by characters on the dart action. Also decompose the Delta_0 and Delta_2 eigenspaces (multiplicities 1,11,5,4,5,4 and 1,5,5,1,6,6) into S5 irreducibles. Compare qualitatively with Fortier Bourque-Petri §9.2 (m1 >= 4) and Cook's FreeFEM multiplicities; do not equate the continuum and combinatorial lambda_1. Lean option: RR's integer identities A^5 = B^2 = (AB)^4 = I, A^T C A = C.


2026-11-30 FLR9 progress (PR #10504).
- Task_FormalisePaper / Task_TryProof → **proved**: QOU.BringsSurface.RieraRodriguez proves every relation stated on pp. 181–182 (C skew, det C = 1 via permuted-LU certificate, AᵀCA = BᵀCB = C, A⁵ = B² = (AB)⁴ = 1, (BA⁻²BA²)² = 1, and the χ₆ relations for a, b). Matrices read from the page images. lean-direct exit 0, no sorryAx.
- Task_StmtRoundTrip: faithful. Each Lean statement is the paper's displayed relation; (BA⁻²BA²)² is checked as (BA³BA²)², which is the same since A⁵ = 1.
- Task_ResultRoundTrip: the paper's 'integer representation of S5 = 2·χ₆' becomes trace_twice_chi6 on A, B, AB. A full isomorphism is not formalised.
- Call_Generalise: bring54_s5_isotypic_probe (5/5) shows the probe map's 8 harmonic 1-cochains are 2·(std⊗sign) = 2·χ₆, matching the paper. It also decomposes every Δ₀ / Δ₂ eigenspace. The Δ₀ λ=2 eigenspace (dim 11) is five ⊕ six, so that degeneracy is not forced by S5.
- Open: transcribe Ω (p. 182) to identify the harmonic cocycles with the paper's α basis; Lean statement of the character equality on our map.


2026-11-30 precision-gates.sh --changed: exit 1. Four gates are red: q0-anchor refill ratchet, raw-float64 ratchet, reference-literal ratchet, mixed mpf/f64 serializer. The full log does not name bring54_s5_isotypic or the Lean file anywhere (grep count 0); the probe is integer/rational and its witness is stamped q0Anchor=independent. The reds come from witnesses already in the tree, not from PR #10504. The audit witnesses the gate run rewrote were restored, not committed.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.


2026-12-11: PR #10504 merged. It adds the Lean file RieraRodriguezHomologyAction (sorry-free, admitted as a cited transcription) and the S5 isotypic probe (5/5). The bean stays open for its remaining item: transcribe Ω by hand from the page image of p. 182 and identify the probe's harmonic cocycles with the paper's α basis (the intertwiner space has dimension 4, so symmetry alone does not fix it).


2026-12-17: Round trip closed in Lean, PR #15432 (owner card: admit as transcription). RieraRodriguezCharacterBridge.lean: alpha = (01234) and beta = (34) satisfy the paper's presentation, and trace(word in A, B) = 2 psi(word in alpha, beta) on all 7 class reps. With BringH1Standard (tr(g|H1) = 2 psi, by siblings, qou-w8es), the paper's integral action has the character of H1 of the {5,4} map. The Python check covers all 120 elements. Still open: the Omega transcription (explicit basis identification).


2026-12-18: PR #15432 merged. RieraRodriguezCharacterBridge is on main: the paper's H1 action has character 2 psi, matching BringH1Standard. Another session made it Matrix-free (A^0), so no ratchet is crossed. The bean stays open for one item: transcribe Omega (p. 182) by hand from the page image for the explicit basis identification.
