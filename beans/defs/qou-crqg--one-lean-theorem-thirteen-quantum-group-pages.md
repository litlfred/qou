---
# qou-crqg
$schema: bean/1.0.0
title: "One Lean theorem stating every item: thirteen pages on quantum groups, braids and the Habiro ring"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T22:55:00Z
updated_at: 2026-12-27T22:55:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21045. Pages uq-sl2-bialgebra, uq-sl2-normal-form, oq-su2-coend, hecke-groebner-shirshov-basis, basic-module-crystal-base, modular-branching-rule, temperley-lieb-sum-open-xxz-chain, habiro-bar-involution, habiro-ohtsuki-expansion, quadratic-action-pairings, frobenius-form-scale-free, gm-primitive-distribution, suq2-weitzenbock.

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 2dd2010444e60949d2347efc8f067a5e5a4f47fd.
- [ ] Second reading (signed 2026-12-27, on one clause); owner card; merged.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 2dd2010444. I compared every item of the thirteen pages with its conjunct, looked up the definitions that the statements use, and compiled the statement files and what they import from source, including the files of the Gröbner-basis paper that the Hecke page needs. All thirteen theorems depend on at most propext, Classical.choice and Quot.sound.

**Clause (`basic_module_crystal_base`, item 2).** The page says that the operators satisfy on M the relations of U_q. The theorem states the commutation of E_i and F_j for i ≠ j and the Serre relations as conjuncts. The relation for i = j, that is E_i F_i − F_i E_i = [⟨h_i, μ⟩] on the weight space μ, and the shift of weights, which gives the relations with K, occur only inside the proof term `basic_integrable` that indexes the crystal base. Please add the statement of `basic_integrable` (the structure `Integrable` for `basic q he`) as a conjunct. It is proved already, so nothing new is needed.

Notes, no change asked:
- `suq2_weitzenbock`: c_0 = 0 and c_{n+1} = c_n + q^{-2(n+1)} for all integers n determine the numbers, and they give the closed sums on the page: q^{-2} + … + q^{-2n} for n ≥ 0 and −(1 + q² + … + q^{2(k−1)}) for n = −k. The recursion is an equivalent statement.
- `basic_module_crystal_base`: the exponents are those of the page (nodes to the left for F, to the right for E), e = 0 stands for ∞, and item 3 is an equivalence with "restricted".
- `modular_branching_rule`: the i-restriction is the maximal generalised eigenspace of the last Jucys–Murphy element, simple modules are nonzero by definition, and items 1, 2 and the closing equivalence are all stated. The example (2,1) is not in the theorem.
- `temperley_lieb_sum_open_xxz_chain`: index 1 is e_+, index 0 is e_−; the formula for the entries gives both displayed values of e_k.
- `hecke_groebner_shirshov_basis`: m = n − 1 letters, and `DecidableEq K` is no restriction classically.

## Clause settled

`Integrable` for the module of the empty partition is now the first conjunct of item 2 of `basic_module_crystal_base`. Head e323d1466e7279a91a7cd07df9e3d60347661be3, PR #21062.

**Condition settled, read at e323d1466e.** The structure `Integrable` for the module of the empty partition is now the first conjunct of item 2 of `basic_module_crystal_base`: the weight shifts, E_i F_i − F_i E_i = [⟨h_i, μ⟩] on the weight space μ, and local nilpotency. Recompiled; the axioms are still propext, Classical.choice and Quot.sound.

Merged into main 2026-12-28.
