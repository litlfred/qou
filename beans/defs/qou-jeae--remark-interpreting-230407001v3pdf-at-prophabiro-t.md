---
# qou-jeae
$schema: bean/1.0.0
title: 'Remark interpreting 2304.07001v3.pdf at prop:habiro-tail-archimedean-action'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:25Z
updated_at: 2026-11-21T13:32:29Z
parent: qou-vva9
---

Record the scope boundary explicitly: the strange-identity/partial-theta hypothesis of Thm 1.2 covers torus knots and not the hyperbolic 4_1 tail on which prop:habiro-tail-archimedean-action computes A_0 = pi^2/5, so the proved resurgence does not transfer to the 4_1 face. Deliberately a remark and not aid-proof, because the hypotheses demonstrably do not hold there.

**From the source**
- Sec 1, eqs (1.3)-(1.8) and Conj 1.1 — Setup identifying the Habiro ring H, the Kashaev invariant Phi_K in H, F_K(x) = Phi_K(e^{-1/x}) in C[[1/x]], its Borel transform G_K and median resummation S^med_K, and the statement of the Costin-Garoufalidis conjecture.
  Use here: Provides the standard dictionary Habiro element -> formal series -> Borel -> median resummation that prop:habiro-tail-archimedean-action uses implicitly when it reads an optimal-truncation resurgent action A_0 off the 4_1 tail, and makes explicit that 4_1 is outside the proved class.

Source: `library/arxiv-2304.07001v3/2304.07001v3.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2304.07001v3/  ->  [crew2023]
  RESURGENCE, HABIRO ELEMENTS AND STRANGE IDENTITIES

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [crew2023] as the citation key when you do it.

## 2026-11-21 — cite-remarks bean drain (thread "Interpret citation remarks", issue litlfred/qou#8806)

prop:habiro-tail-archimedean-action: scope paragraph citing crew2023 §1 eqs. (1.3)-(1.8), Conj. 1.1, Thm 1.2, Cor. 1.5; 4_1 outside the proved class.

Done on branch `claude/cite-remarks-2026-11-21` at 3b2491716; status stays in-progress until that branch merges.
Owner-ruling check (docs/coordination/owner-rulings.md, main 2ae54ab40): no superseded premise found; this is a citation item and touches none of the photon, electron, trace, convention, chi or T(2,n_s) rulings.

PR #8828 merged 2026-11-21 (rebased onto main as a8b394e108). Completed.
