---
# qou-xes2
$schema: bean/1.0.0
title: 'Formalise martelli2016 non-hyperbolicity of unlinks and the unknot in Lean (lem:degree-one-braid-trivial-volume, provedIn)'
status: scrapped
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-15T16:00:00Z
---

lem:degree-one-braid-trivial-volume (folio/quantum-observable-universe/mass-theory/degree-one-braid-trivial-volume.ts) is provedIn martelli2016: Cor. 9.2.17 (hyperbolic 3-manifolds are irreducible) with §11.2 (a link complement is reducible exactly when the link is split), and Ex. 11.2.4 with Thm. 14.1.10 and the remark after it (the unknot is a torus knot; torus, satellite and hyperbolic knots are mutually exclusive). Owner card 2026-12-11 (cite textbooks + Lean beans, recommended option), and owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The Lean today (degree-one-braid-trivial-volume.lean) proves only the non-linearity clause (linearVol_eq_zero_of_mem_span); there is no braid closure, link complement or hyperbolic volume in the Lean tree.

## Done when

Lean states and proves that the closure of a braid word with at most one crossing is an unlink and that an unlink is not hyperbolic (so its volume is 0 by the Kashaev convention), and lean.ref points at it.

## Fill-lean 2026-12-11 (qou PR #13692, branch claude/fill-lean-D2-2026-12-11)

Partial: closureLink_of_length_le_one (QOU/Transcendental/BraidKnotOctonion/DegreeOneClosureComponents.lean): n - length components; components away from the crossing are PL unknots. Open: crossing component unknotted and split (est. 1-2k lines PL geometry); non-hyperbolicity stays cited (martelli2016).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).


## 2026-12-15 — scrapped (owner card, round 3 slice 01, tapped "B. Scrap 5 cited, keep 8 gaps")
The result block already cites its proof from the literature. Under the three-status rule (proved, conjecture with beans, or citation), the citation is a complete status, so a Lean formalisation is optional. Nothing is deleted, and the block and its citation stay as they are. Reopen this bean if a Lean version is wanted later.
