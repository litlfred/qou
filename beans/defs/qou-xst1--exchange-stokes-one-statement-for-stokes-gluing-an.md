---
# qou-xst1
$schema: bean/1.0.0
title: 'Exchange Stokes: one statement for non-abelian Stokes, edge gluing and the folding, from the D² pairing'
status: in-progress
type: epic
priority: normal
created_at: 2026-12-28T17:27:40Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-rtxm
---

litlfred 2026-12-28: "make sure all downstream work well. see what this can clean up and simplify in lean and expostioion"; "can we restate non-abeleain stokes proofs on this?"; flat gluing round an edge "should be something just like" Yekutieli.

Session: https://claude.ai/code/session_01Qmmkt9N9Bu2RNHT9SDKNCW. Branch claude/project-thread-sgjxdq (no PR; a math PR waits for the owner's yes).

- Done, commit fdaea286b0: NonAbelianLatticeStokes is built on GridNonabelianStokes; the statement cited by rem:cone-nonabelian-stokes is unchanged.
- Drafted outside the repo, project folder stokes-from-pairing-2026-12-28: ExchangeStokes.lean (sorry-free, standard axioms) and the page text for prop:exchange-stokes. Not to land before def:categorical-pairing is approved.
- Downstream: the pages citing def:categorical-interaction, def:categorical-time and prop:braiding-dirac-twist-defect use the definitions unchanged; none breaks.
- Open: a smooth connection on more than two points whose half turn is D; rem:yekutieli-stokes claims more than it supports; the unused grid part and outdated docstring of MathlibExt/YekutieliIntegration.
