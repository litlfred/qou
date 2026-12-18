---
# qou-kd9k
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:spin-labels (provedIn kassel1995)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-15T14:50:00Z
---

Block `prop:spin-labels` (folio/quantum-observable-universe/quantum-observable-universes/spin-labels.ts) is provedIn `kassel1995` (Ch. VI (simple U_q(sl(2))-modules, q not a root of unity); Ch. V for q = 1). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-kd9k"]`.

The block's lean.ref today is `qou:QOU.SpinLabels.spin_labels`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

2026-12-15 claimed. Owner card 14:40Z, verbatim: "A: both, build U_q layer" (owner-rulings PR #14805). Plan:
1. q = 1 (Kassel Ch. V), over a field K of char 0 (simplicity needs a field: base-ring exception entry with reason): for a nonzero finite-dimensional sl₂-module, e and f are nilpotent (e^k are ad h-eigenvectors with distinct eigenvalues 2k, so finitely many are nonzero); on ker e, Π_{j<R}(h − j) = 0 (from e^r f^r x = r! Π(h − j) x), so a highest-weight vector of weight N ∈ ℕ exists; MathlibExt/Sl2HighestWeight.hwMap gives V(N) → M, injective (h-separation) and, if M is simple, surjective. Conversely V(N) is simple. So simple modules ↔ N = dim − 1.
2. U_q(sl₂): a Rep structure with E, F, K invertible, KEK⁻¹ = q²E, KFK⁻¹ = q⁻²F, EF − FE = (K − K⁻¹)/(q − q⁻¹) (stated with (q − q⁻¹)[E,F] = K − K⁻¹, q, q−q⁻¹ units). Modules V_q(n, ±) with quantum integers [l]_q; the same highest-weight argument with [r]_q[N − r + 1]_q units when q is not a root of unity; type-1 = sign +.
3. Spin-labels theorem: simple type-1 modules are the V(2j) of dimension 2j+1, in both settings.

- 2026-12-15: Lean done in PR #14829 (issue #14828): UqSl2Mod.spin_labels proves the q = 1 and generic-q classifications, standard axioms; with merge steward. Complete when merged.
- 2026-12-15: PR merged; completed.
