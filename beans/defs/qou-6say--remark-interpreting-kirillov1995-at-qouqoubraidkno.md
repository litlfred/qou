---
# qou-6say
$schema: bean/1.0.0
title: 'Remark interpreting [kirillov1995] at qou:QOU.BraidKnot.Li2qUniqueness'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:55Z
updated_at: 2026-11-22T20:51:34Z
parent: qou-vva9
---

Three of the four Lean -- Ref: locators in Li2qUniqueness.lean point at content that is not at the cited place (Propositions 2.1 and 2.3 do not exist under this paper's numbering; the q-dilogarithm is Definition 9 of Sec. 2.5, not Sec. 2.1, and in the asymmetric normalisation). The locators need correcting and the symmetric-versus-asymmetric normalisation difference needs stating. Deliberately NOT filed as aid-proof: the Sec. 2.3 classification looks like it could prune candidate dilogarithm closed forms, but I have not checked that the corpus's candidates satisfy its algebraicity and rationality hypotheses, so no claim is made that any gap closes.

**From the source**
- Sec. 2.5, Definition 9, Proposition 2 and Corollary 11 — The quantum dilogarithm Li_2(x;q) = sum x^n/(n(1-q^n)) satisfies functional equations under ab = qba and a five-term relation in the form H(Li_2(a;q), Li_2(b;q)) = H(Li_2(b;q), H(Li_2(-ba;q), Li_2(a;q))).
  Use here: The direct source for the pentagon/five-term identity that def:quantum-bloch-group displays with no citation, and the correct locator for the corpus's q-dilogarithm reference (currently pointed at Sec. 2.1, which is about partitions).

Source: `library/arxiv-hep-th-9408113v2/9408113v2.pdf` (`kirillov1995`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-22 — completed: kirillov1995 locators were already fixed on main in 5627c5d5774; checked during PR #9116.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu
