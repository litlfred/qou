---
# qou-s2cr
$schema: bean/1.0.0
title: 'Remark interpreting 1704.02352v2.pdf at conj:q-plancherel-asymptotic-skeleton'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:15Z
updated_at: 2026-11-21T13:10:00Z
parent: qou-aqfj
---

Same discipline as its companion 1402.4615: the Jack alpha-deformation is not the folio's q-deformation and hypotheses are unchecked, so this is a remark recording the precedent and the required input, not aid-proof. One remark can cover both Jack papers.

**From the source**
- §1.4-§1.6 eq. (1.1), (1.5) — For a family (chi_lambda) of characters on partitions one defines a measure P^chi on Young diagrams; taking chi = Jack characters chi^(alpha)_lambda (alpha=1 recovers symmetric-group characters) yields a one-parameter class containing the classical ensembles.
  Use here: The general P^chi construction is the abstract slot the folio's mu_n^(q) = (iota_n)_* w~_lambda occupies. Cite as the framework in which a q-analogue of part (3) would be stated, naming the character family as the input that must be supplied.
- Abstract + main theorem (§1.1) — Each such Jack-deformed random Young diagram converges to a limit shape, and fluctuations around the limit are asymptotically Gaussian.
  Use here: The template statement for the folio's open 'q-deformed Kerov-Vershik convergence'. Records that the deformed statement is a theorem for one deformation, so part (3) is plausibly reachable rather than speculative — while remaining silent on the q case.

Source: `library/arxiv-1704.02352v2/1704.02352v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1704.02352v2/  ->  [dolega-sniady2018]
  Gaussian fluctuations of Jack-deformed random Young diagrams

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [dolega-sniady2018] as the citation key when you do it.

## 2026-11-21T13:00:00Z expo-remarks drain (session_01Qmmkt7Gng13BtVDyQLMYQT)

Remark written: commit 8218d5028 on branch claude/expo-remarks-2026-11-21, draft PR #8832 (issue #8803). Exposition only: no new claim, no new number. Superseded-premise check (owner 2026-11-21 list: L-plus/minus in the photon, virtual photons, pre-Nov-15 gamma-gamma interface letters, T(2,n_s), convention C, single-term trace, trefoil as primary electron, 'c_2=-1 PROVED', chi_(2,1)=2-h^4, fitted alpha/CODATA in proofs, project memory): none found in the edited text. Status kept in-progress until #8832 merges; close as completed then.

## 2026-11-21T13:10:00Z closed

PR #8832 merged 2026-11-21T13:07Z; remark is on main.
