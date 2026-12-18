---
# qou-qy9v
$schema: bean/1.0.0
title: 'Formalise in Lean the U_q(sl2)-H_n(q) Schur-Weyl decomposition of V^{⊗n} for q not a root of unity (cited jimbo1986 in cor:descartes-knot-eigenbasis)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T18:10:00Z
updated_at: 2026-12-14T23:39:14Z
parent: qou-pcit
---

Result-completeness drain vol3, 2026-12-11. cor:descartes-knot-eigenbasis is now provedIn jimbo1986 (main theorem at N = 2): for q not a root of unity, H_n(q) acts semisimply on V^{⊗n} (dim V = 2) and V^{⊗n} = ⊕_{λ ⊢ n, ℓ(λ) ≤ 2} V_λ ⊗ S_λ. Detection of each summand (identity braid, nonzero Markov weight) and spanning of the algebraic direct limit are argued in prf:descartes-knot-eigenbasis. The current Lean declaration descartes_knot_eigenbasis uses a placeholder trace and does not formalise any of this. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

## Done when

A Lean statement of the decomposition of V^{⊗n} under H_n(q) at q not a root of unity (at least for a fixed small n with general q, then all n), proved without context-structure fields that carry the conclusion, and cited from cor:descartes-knot-eigenbasis.

Also (prose-only steps of prf:descartes-knot-eigenbasis):
- *Detection*: on the image of H_n(q), the Jones–Markov trace equals the quantum trace of V^{⊗n} up to a nonzero factor, and its λ-component at the identity braid is y_λ · dim S_λ with y_λ a nonzero multiple of [λ₁−λ₂+1]_q, nonzero for q not a root of unity.
- *Spanning*: the summands V_λ ⊗ S_λ at all stages span the algebraic direct limit of the V^{⊗n} under the inclusions compatible with H_n ⊂ H_{n+1}.

Scope widened 2026-12-11 (vol3 fix round 2, after independent review rr-vol3 note 3): this work item covers the cited theorem AND the steps argued only in prose in the proof block, which have no Lean either.

2026-12-11 (owner card "Cite + Lean bean", class-C apply): also tracks lem:feynman-eigenbasis-decomposition (folio/quantum-observable-universe/braids-and-knots/feynman-eigenbasis-decomposition), provedIn jimbo1986 at N = 2; its lean.ref QOU.FeynmanPathIntegrals.eigenbasis_decomposition only returns the summand-count field of its input and is relabelled a wrapper.

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

RESEARCH: pieces exist (JimboGLWeyl.qtr_jimbo_blockIdempotent, WenzlWeightVanishing.schurPrincipal_eq_zero_iff, Hecke Wedderburn map). Missing: rank form of multiplicities, the H_n-module isomorphism, detection and direct-limit spanning. Est. 3-5 days.

## Fill-lean 2026-12-18 (qou PR #15527, branch claude/fill-lean-W2-2026-12-11)

The real case (q>0, q!=1, U_q(gl2) image) is proved: descartes_knot_eigenbasis_schurWeyl, cor:descartes-knot-eigenbasis (R11 pass). Remaining: the general field with q not a root of unity, and gl2 image = sl2 image (conj:descartes-knot-eigenbasis-general-q, Jimbo 1986). Also lem:feynman-eigenbasis-decomposition, which needs dim M_lambda = lambda1-lambda2+1.
