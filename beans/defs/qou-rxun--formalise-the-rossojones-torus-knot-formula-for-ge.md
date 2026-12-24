---
# qou-rxun
$schema: bean/1.0.0
title: Formalise the Rosso–Jones torus-knot formula for general r in Lean (prop:rj-canonical-inner-product, provedIn rosso-jones1993)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:46Z
updated_at: 2026-12-22T20:50:00Z
parent: qou-pcit
---

prop:rj-canonical-inner-product is case (c) for general r: provedIn rosso-jones1993 Thm 1 / §3 with wenzl1988 §2–3 Thm 3.4 (weights, radical) and jones1987 §5–6. Its lean.ref QOU.Archimedean.rj_canonical_inner_product proves z = q²/[2], a hook-product identity and part (iii) at r = 2 (r = 3, 4 in sibling files); general r is cited. Related: qou-q425.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/predicted-spectra/rj-canonical-inner-product.

## Done when

Lean proves part (iii) for every coprime (r, s) and the weight/radical statement of part (i) for general r; lean.ref points at it.


## 2026-12-22, backlog lane 2 (evening)

qou-8l68 was a duplicate and is scrapped; the work continues here. Its acceptance test, kept here: the statement in the form the block uses, no empirical values, no new axioms, lean.ref pointing at it, and the block's caveat updated.

## 2026-12-22 — claimed (thread "Define and report the T3 braid conjectures", lane R5-N7, https://claude.ai/code/session_01Qmmkt5Dgq3NpRHtuBw3sdw)
Re-measured on main 25651c4f38: part (iii) for every coprime (r, s) is already proved, sorry-free, as `QOU.Archimedean.RossoJonesGeneral.markov_rossoJones` (BraidKnotOctonion/RossoJonesMiddle.lean), for every Markov trace with z_D. The block lean.ref still names the r <= 4 declaration with validation not_checked. Plan: add the general two-row split of part (i)/(ii) in the tensor model (trace over V^r = sum over the standard modules W_{r,j}, j <= r/2, with weight q^r [r-2j+1]_q), point lean.ref at it, and state in the caveat that the identification of W_{r,j} with the Specht module S^(r-j,j) is not formalised.

## 2026-12-22 — completed
Merged in PR #17414 (owner card 20:12:04Z, "Merge all five"). https://github.com/litlfred/qou/pull/17414
