---
# qou-u7cl
$schema: bean/1.0.0
title: Formalise the analytic step of prop:cyclotomic-l-value-decomposition (sum the Gauss-sum coefficients against m^-n)
status: in-progress
type: task
priority: normal
tags:
    - lean
    - result-completeness
    - analytic-number-theory-bridge
created_at: 2026-12-18T15:34:34Z
updated_at: 2026-12-22T11:20:27Z
parent: qou-rtxm
targets:
    - 'prop:cyclotomic-l-value-decomposition'
---

Restale fix f1 (2026-12-18, owner decision "Fix all 14 (standing rule)", 15:24Z). The re-review (restale rs1) found `prop:cyclotomic-l-value-decomposition` had no proof block and a `lean.ref` (`beta_3_from_jonquiere`) that proves only a scalar identity.

Done in fix f1: narrative proof `prf:cyclotomic-l-value-decomposition`; Lean finite core `QOU.BraidKnot.CyclotomicLValueDecomposition.twisted_char_sum_eq_inv_mul_gaussSum` (`folio/quantum-observable-universe/lean/BraidKnotOctonion/CyclotomicLValueDecomposition.lean`): for every unit u, sum_a chi(a) psi(u a) = chi^-1(u) G(chi, psi), and the u = 0 sum vanishes for chi != 1 (Mathlib `gaussSum_mulShift`, `MulChar.sum_eq_zero_of_ne_one`).

## Scope (not yet formalised)
Sum the coefficient identity against m^-n over m >= 1, n >= 2, K prime, psi(x) = exp(2 pi i x / K):
sum_a chi(a) Li_n(zeta_K^a) = G(chi) L(chi-bar, n); the real/imaginary-part split by parity (Cl_n);
the character-orthogonality inversion with the (K^(1-n) - 1) zeta(n) term. Needs Mathlib `LSeries` / `DirichletCharacter` and a polylogarithm-at-roots-of-unity series; keep it on the archimedean side of the §7c wall, no measured values, no new axioms.

## Done when
- A Lean theorem states the full decomposition and `lean.ref` of the proposition points at it, `0` sorry, `0` new axioms.
- An agreement review (proof-narrative-lean-equiv) passes on the block.

- 2026-12-19 05:55Z: PR 15837 (head 5b008d3bd6): analytic step, parity split and both Clausen forms proved, sorry-free. Open: orthogonality inversion with (K^(1-n)-1) zeta(n); lean.ref repoint waits on owner.

- 2026-12-19 06:30Z: PR 15837 (head c4f82ceab3): inversion proved, sorry-free: sum_charPolylog, sum_one_mul_charPolylog, charPolylog_eq_sum_characters, charPolylog_eq_zeta_add_gauss. Left: beta(3) corollary (K=4 not prime, needs the mod-4 character) and the LValueDecomposition conditional class; lean.ref repoint waits on owner.

- 2026-12-19: PR 15837 (head a6128b4c99): LValueDecomposition discharged over R (instance lValueDecomposition_real, from DirichletL.beta3IsLChi4_3_holds). Only the lean.ref repoint remains, waiting on owner.

- 2026-12-19 11:5xZ: lean.ref repointed to charPolylog_eq_zeta_add_gauss on owner OK (PR 15837, head 8eed45f2e0). Done-when item 2 (agreement review proof-narrative-lean-equiv) still open.

- 2026-12-19 12:4xZ: PR 15837 (head b07acfa645): parity-restricted Clausen inversion proved (charPolylog_add_neg_eq_even / _sub_neg_eq_odd / _add_neg_eq_re). Author-side proof-to-Lean map posted on the PR; every analytic step has a Lean theorem. Not in Lean: F_{K,n} field claims, K=5 numeric instance. An independent agreement review is still owed (done-when 2).
