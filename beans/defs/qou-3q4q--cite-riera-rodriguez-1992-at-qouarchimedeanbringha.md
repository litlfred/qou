---
# qou-3q4q
$schema: bean/1.0.0
title: Cite [riera-rodriguez-1992] at QOU.Archimedean.BringHauptmodulGate
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:22Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

BringHauptmodulGate.lean:39 attributes the Gamma_0(5) residual gauge to 'Thm 1'; in the source that is Lemma 1 (p. 184) plus the proposition immediately after it. Correct the locator — the claim itself is supported.

**From the source**
- Lemma 1 (p. 184) and the following proposition — An integral symplectic matrix commuting with the S_5-automorphism representation on H_1 lies in SpGamma_0(5) (the block form forces 5 | p), and SpGamma_0(5) is contained in the stabiliser of Bring's half-plane.
  Use here: It is the residual-gauge input BringHauptmodulGate leans on for the discrete t_5 = -10 pass/fail gate. Same content the corpus already uses — only the locator needs correcting from 'Thm 1' to 'Lemma 1'.

Source: `library/the-period-matrix-of-bring-s-curve-1hik02mwva/the-period-matrix-of-bring-s-curve-1hik02mwva.pdf` (`riera-rodriguez-1992`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `10ee5ddbf`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). RR92 Thm 1 (p.184) states stabiliser SpS5 x SpGamma0(5); Lemma 1 (pp.183-184) gives 5|p. Both cited.

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
