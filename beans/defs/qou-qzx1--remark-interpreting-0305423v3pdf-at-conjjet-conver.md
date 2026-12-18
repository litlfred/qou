---
# qou-qzx1
$schema: bean/1.0.0
title: 'Remark interpreting 0305423v3.pdf at conj:jet-convergence-classical-limit'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:42Z
updated_at: 2026-11-21T13:10:00Z
parent: qou-aqfj
---

Record that the best PROVED distributional rate for the q = 1 character-ratio CLT is n^{-1/4} (Fulman Thm 1.2), with n^{-1/2} only conjectured — so the corpus's O(1/sqrt(k)) prose is stronger than the q = 1 literature supports and needs restating or sourcing.

**From the source**
- Thm 1.2 — For n >= 2 and all real x_0, |P(((n-1)/sqrt(2)) chi^lambda(12)/dim(lambda) <= x_0) - Phi(x_0)| <= 40.1 n^{-1/4}, with a conjectured C n^{-1/2}.
  Use here: The only explicit Berry-Esseen rate for the Plancherel character-ratio CLT. Gives a concrete q = 1 number against which the corpus's asserted O(1/sqrt(k)) / O(1/sqrt(n-3)) rates can be sanity-checked, and shows the best proved distributional rate is n^{-1/4}, not n^{-1/2} — which is weaker than what the corpus's prose implies.

Source: `library/arxiv-math-0305423v3/0305423v3.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-math-0305423v3/  ->  [fulman2003]
  Stein's method and Plancherel measure of the symmetric group

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [fulman2003] as the citation key when you do it.

## 2026-11-21T13:00:00Z expo-remarks drain (session_01Qmmkt7Gng13BtVDyQLMYQT)

Remark written: commit 6a4942ea5 on branch claude/expo-remarks-2026-11-21, draft PR #8832 (issue #8803). Exposition only: no new claim, no new number. Superseded-premise check (owner 2026-11-21 list: L-plus/minus in the photon, virtual photons, pre-Nov-15 gamma-gamma interface letters, T(2,n_s), convention C, single-term trace, trefoil as primary electron, 'c_2=-1 PROVED', chi_(2,1)=2-h^4, fitted alpha/CODATA in proofs, project memory): none found in the edited text. Status kept in-progress until #8832 merges; close as completed then.

## 2026-11-21T13:10:00Z closed

PR #8832 merged 2026-11-21T13:07Z; remark is on main.
