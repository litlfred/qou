---
# qou-xes2
$schema: bean/1.0.0
title: 'Formalise martelli2016 non-hyperbolicity of unlinks and the unknot in Lean (lem:degree-one-braid-trivial-volume, provedIn)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T22:31:31Z
---

lem:degree-one-braid-trivial-volume (folio/quantum-observable-universe/mass-theory/degree-one-braid-trivial-volume.ts) is provedIn martelli2016: Cor. 9.2.17 (hyperbolic 3-manifolds are irreducible) with §11.2 (a link complement is reducible exactly when the link is split), and Ex. 11.2.4 with Thm. 14.1.10 and the remark after it (the unknot is a torus knot; torus, satellite and hyperbolic knots are mutually exclusive). Owner card 2026-12-11 (cite textbooks + Lean beans, recommended option), and owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The Lean today (degree-one-braid-trivial-volume.lean) proves only the non-linearity clause (linearVol_eq_zero_of_mem_span); there is no braid closure, link complement or hyperbolic volume in the Lean tree.

## Done when

Lean states and proves that the closure of a braid word with at most one crossing is an unlink and that an unlink is not hyperbolic (so its volume is 0 by the Kashaev convention), and lean.ref points at it.

## Fill-lean 2026-12-11 (qou PR #13692, branch claude/fill-lean-D2-2026-12-11)

Partial: closureLink_of_length_le_one (QOU/Transcendental/BraidKnotOctonion/DegreeOneClosureComponents.lean): n - length components; components away from the crossing are PL unknots. Open: crossing component unknotted and split (est. 1-2k lines PL geometry); non-hyperbolicity stays cited (martelli2016).
