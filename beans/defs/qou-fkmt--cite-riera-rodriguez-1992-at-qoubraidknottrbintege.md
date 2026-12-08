---
# qou-fkmt
$schema: bean/1.0.0
title: Cite [riera-rodriguez-1992] at QOU.BraidKnot.TrBIntegerTracePrune
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:22Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

TrBIntegerTracePrune.lean:53 attributes a DIFFERENT statement (integer symplectic action on H_1 with entries 0, +-1) to the same 'Thm 1'. The integral homology action is constructed in §2; the 'entries 0, +-1' wording does not appear in the source and should either be sourced to the companion reference already cited on the next line or dropped.

**From the source**
- §2 (universal cover, canonical homology basis, induced [f]_* ) — Construction of a canonical homology basis for Bring's curve from a 20-sided non-euclidean polygon with angles pi/5, pi/4, pi/2, and the explicit integral matrices by which the automorphisms act on H_1(B, Z).
  Use here: This, not a 'Theorem 1', is where the integer homology action cited by TrBIntegerTracePrune actually lives.

Source: `library/the-period-matrix-of-bring-s-curve-1hik02mwva/the-period-matrix-of-bring-s-curve-1hik02mwva.pdf` (`riera-rodriguez-1992`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `b616bf1fd`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). Integral H1 action is RR92 §2 (pp.179-183), not Thm 1; 'entries 0,±1' not in source, dropped.

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
