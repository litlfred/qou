---
# qou-qek8
$schema: bean/1.0.0
title: 'Formalise in Lean the cited spectral sequence of a filtered cochain complex and its bounded convergence (prop:gb-spectral-sequence, provedIn weibel1994 Thm 5.4.1 / 5.5.1)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - spectral-sequence
    - hochschild
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-14T23:39:24Z
parent: qou-pcit
---

prop:gb-spectral-sequence (folio/quantum-observable-universe/mass-endomorphism/gb-spectral-sequence.ts) proves in Lean (QOU.BraidKnot.gb_spectral_sequence_filtration) that the length filtration is multiplicative and that the Hochschild coboundary preserves the cochain filtration F^p C^k over any filtered R-algebra, plus the finite weight window and page stabilisation. Cited, not formalised (owner card 2026-12-11 "Formalise part 1, cite Weibel"; owner 2026-12-11 verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean"): d o d = 0 for the Hochschild complex (weibel1994 §9.1); the spectral sequence of a filtered cochain complex with E_0 = F^p/F^{p+1}, E_1 = H(E_0) (weibel1994 Thm 5.4.1); convergence E_infty^p = gr^p H for a bounded filtration (weibel1994 Classical Convergence Thm 5.5.1); HH^k = 0 for k >= 1 and HH^0 = Z for separable algebras (weibel1994 §9.1-9.2). Mathlib has no spectral sequence of a filtered complex and no Hochschild cohomology. Dependents provedIn the same citation: cor:hecke-length-limit-page-vanishing, prop:spectral-sequence-collapse.

## Done when

Ring-first Lean: hochschildDiff (QOU.BraidKnot.LengthFiltration) squares to zero on cochains; a filtered cochain complex with a finite filtration has pages E_r with E_r = E_infty for r beyond the filtration span and E_infty^p ≅ F^p H / F^{p+1} H; lean.ref of prop:gb-spectral-sequence extended to these, provedIn kept as the literature source.
