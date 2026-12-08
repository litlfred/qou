---
# qou-o001
$schema: bean/1.0.0
title: Cite [komendarczyk2008] at docs/audits/2026-08-01-em-linking-reads-round1.md
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:11Z
updated_at: 2026-11-24T09:20:55Z
parent: qou-mub3
---

Add refid-keyed citation sites in the em-linking audit doc (and in any bean qou-o6ml artifact) so the Thm 6.1 / Rem 2.6 / eq. (43) findings stop living only in a references.ts note.

**From the source**
- Thm 6.1 + eq. (41), p. 25 — |H₁₂₃(X;T)| ≤ C_T (E₂(X))^{3/2} for a volume-preserving field with an invariant unlinked domain; C_T is estimated by geometric data (‖ω‖_{L∞}, Ω(T̃), Vol(S³), λ_{1,N}).
  Use here: A third-order-helicity energy bound DOES exist, but its constant is geometric and degrades as the handlebodies approach — exactly the regime the binding attack needs.
- Rem. 2.6, p. 12 — The third-order integral formula (9) is antisymmetric.
  Use here: Proves obstruction O1 (antisymmetry) rather than merely conjecturing it.
- eq. (43), p. 26 — E_{3/2}(X) ≥ (π/16)^{1/4} Σ_k ac(L_k, L)|Flux(X_k)| · min_k |Flux(X_k)|, where ac(L_k, L) is the asymptotic crossing number of ONE component against the WHOLE link.
  Use here: Rules out a per-pair asymptotic-crossing-number reading of the Freedman–He bound; the prefactor carries no volume factor.

Source: `library/arxiv-0808.1533v1/0808.1533v1.pdf` (`komendarczyk2008`)
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.


## 2026-11-21 — expo-chapter drain (session https://claude.ai/code/session_01Qmmkt5JeUvGF2FboRQJbLN, issue #8826)

Done on branch `claude/expo-chapter-drain-2026-11-21` (6aed9705a): `[komendarczyk2008]` written at the Round 3 heading of `docs/audits/2026-08-01-em-linking-reads-round1.md`, where Thm 6.1 / Rem 2.6 are stated. Key resolves to `library/arxiv-0808.1533v3`.

Closed via post-merge reconciliation: landed on origin/main in PR #8889 (a4bdf12e089).
