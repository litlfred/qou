---
# qou-vfgm
$schema: bean/1.0.0
title: 'Formalise jimbo1986 in Lean (prop:quantum-schur-weyl-duality, provedIn)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-11T14:40:00Z
parent: qou-pcit
---

`prop:quantum-schur-weyl-duality` (`folio/quantum-observable-universe/quantum-observable-universes/quantum-schur-weyl-duality.ts`) is provedIn **jimbo1986**: main theorem: the Hecke action through the R-matrix and the U_q(gl_N) action on V^{⊗n} are each other's commutants.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean, both commutant statements, for $q$ transcendental over $\mathbb{Q}$ in any field of characteristic $0$ (so $\mathbb{C}$ with $q$ transcendental, and $\mathbb{Q}(q)$): the Jimbo image of $H_n(q)$ is the commutant of the $\mathcal{U}_q(\mathfrak{gl}_N)$ operators (`QOU.SchurWeyl.QuantumGL.range_jimbo_eq_commutant_generic`), and the commutant of the Hecke action is the algebra those operators generate (`commutant_strandBraid_eq_adjoin_gens_generic`), in `BraidKnotOctonion/QuantumGLGenericField.lean`. Over an ordered field (so real $q$) both hold for every $q$ not a root of unity. The isotypic decomposition as stated is also proved (`BraidKnotOctonion/QuantumGLIsotypic.lean`): $V^{\otimes n} \cong \bigoplus_\lambda M_\lambda \otimes S_\lambda$, equivariant for $H_n(q)$ (`isotypicDecomp`, `jimbo_isotypicDecomp`); the $\mathcal{U}_q$ image is $\prod_\lambda \mathrm{End}(M_\lambda)$ in both regimes above, so each nonzero $M_\lambda$ is simple and distinct $\lambda$ give non-isomorphic ones (`uqImageEquivOrdered`, `uqImageEquivGeneric`); $\mathrm{tr}(K^{\otimes n}|M_\lambda) = s_\lambda(1, q^2, \dots, q^{2(N-1)})$ (`trace_kOp_mult`); over an ordered field $M_\lambda = 0$ exactly when $\lambda$ has more than $N$ rows (`mult_eq_bot_iff`). The abstract decomposition is stated over any commutative ring with the Wedderburn split as hypothesis (`MathlibExt/SplitIsotypic.lean`). Still pending: algebraic $q$ off the real line that is not a root of unity, and the plain dimension of $M_\lambda$. Bean qou-gl34.

Beans the block already names: qou-gl34 (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement jimbo1986 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
