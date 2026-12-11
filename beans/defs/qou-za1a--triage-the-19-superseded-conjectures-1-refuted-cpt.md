---
# qou-za1a
$schema: bean/1.0.0
title: 'Triage the 19 ''superseded'' conjectures: 1 refuted (cpt-d6-d7-d8-closure), 4 carry a misplaced rho_q banner, 4 partial, 10 false positives'
status: completed
type: task
priority: normal
created_at: 2026-11-27T21:30:49Z
updated_at: 2026-12-07T14:20:00Z
parent: b9cj
---

Survey 2026-11-27 flagged 19 conjectures as superseded by keyword. Read each: only conj:cpt-d6-d7-d8-closure is refuted in its own text (Lean cpt_not_trace_preserving; replacement qcpt_law, no content block yet). The '> **Superseded.** The scalar aether density rho_q ...' banner is stamped on 10 blocks, including conj:kashaev-volume-conjecture whose statement has no rho_q; the banner is about prose, not the claim. Full table: project file quick-wins-2026-11-27/superseded-conjectures-triage.md. Retirement uses authorNotes kind 'deprecated' + jsonld regen. Owner decision card posted 2026-11-27.


2026-11-27: CPT-closure deprecated note merged in PR #9724. Open: owner card on whether to also fix the misplaced rho_q banners.

2026-11-27: option B (Carl's card) — rho_q banner removed from 5 blocks that never use rho_q (pre-tau-vs-post-tau, phi-q-tower-algebraic-stratification, markov-lambda-knot-operations, e-hartree, KVC with authorNote); kept on 5 that do. PR #9773.

## 2026-12-07 closed with a record (owner card tap 13:37Z, "Do all of these"; session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV)

The triage table this bean cites (`quick-wins-2026-11-27/superseded-conjectures-triage.md`) is no longer in the project files. Its two actions are done: the refuted `conj:cpt-d6-d7-d8-closure` is deprecated (PR #9724) and the misplaced rho_q banners are off the five blocks that never use rho_q (PR #9773). The other banners and false positives need nothing.

Re-survey on main e38f29984: 23 `conj:` blocks mention "superseded". Five of them say in their own notes that the claim itself is superseded or not a conjecture, but they are still stated as conjectures. Retiring or restating them is a content change, so it moves to `qou-z4ti` for an owner card: `weak-symmetric-normalization`, `six-term-mass-formula-complete`, `borromean-quark`, `mass-volume-factorization`, `algebraic-geometric-dilog-equivalence`.
