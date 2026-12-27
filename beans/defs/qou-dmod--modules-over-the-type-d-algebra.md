---
# qou-dmod
$schema: bean/1.0.0
title: "Modules over the type D algebra at every level, and which are local"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:58:00Z
updated_at: 2026-12-27T09:58:00Z
parent: qou-5vkl
targets:
    - 'prop:su2-level-four-local-modules'
    - 'prop:exceptional-algebras-local-modules'
---

`prop:su2-level-four-local-modules` takes as input, from Kirillov and Ostrik, the list of local modules of L_0 + L_4 at level 4, and from Fuchs, Schellekens and Schweigert the resolved S-matrix. The lists for E_6 and E_8 are already proved (`prop:exceptional-algebras-local-modules`). Prove the list for type D at every level k with 4 | k, over every commutative ring with the hypotheses of the modular category: one module for every vertex of D_{k/2+2}; the local ones are V_j + V_{k-j} for even j < k/2 and the two modules on V_{k/2}. Then derive the resolved S-matrix from the modular relation.

## Done when

- Lean without `sorry`; page changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27, on condition of the two corrections below.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27T10:31Z, author: written, issue #20502. Lean compiled (standard axioms only): `modules_D_dual` (all modules, local ones, duality of the two modules on V_m at every level k = 2m, m even), `forced_modular_data` (the split S-matrix at level four is forced). Pages: new `type-d-algebra-local-modules` with proof; `su2-level-four-local-modules` rewritten with proved inputs. KG check pass, completeness new 0. Patch against 50cf4fc8df: round5/type-d-modules/dmod.patch in the shared folder. Waiting for: gates, a second reader, the owner's card.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read: the patch against 50cf4fc8df, both pages with their proofs, and the Lean statements and proofs of `modules_D`, `pairings_D`, `duals_D`, `modules_D_dual`, `InvariantPairing.lean`, `table_forced`, `forced_modular_data`, `twist_four`. The Lean files were not recompiled by the reader.

Signed on condition of two corrections in the text. Neither touches a theorem.

1. Level-four page, "Where the table comes from" or the scope note: say which S is meant. The relation S T S = y T^-1 S T^-1 holds for the table whose entry (i, j) is the closed double braiding of i with the DUAL of j, divided by the global dimension. With i and j themselves the double braiding gives S C, and here f+ is not self-dual: that table has first block entry r ω^2 instead of r ω and does not satisfy the relation (checked by hand and numerically with the fusion of Z/3 and twists 1, ω, ω).
2. Proof of the type D page, step 1: "nothing is left, so V_{k+1} acts by zero" is shown only for paths that start at 0. All starting vertices are needed. The Lean does it (`allD_rec`, `jw_D`, sums over all starting vertices). In words: the row of an arm vertex c, and the sum of the rows of the two end vertices, are polynomials in Γ applied to the row of 0, so they vanish too; ranks are not negative, so each end row vanishes.

Checked and right:
- θ_{k-c} = (-1)^(m-c) θ_c, trivial twist of V_k, weights and the fork, the list of local modules.
- Sign of part 3: ρ_{2j} agrees with the twists and, on the top channel, with (ιq)^(m^2); s = (-q^2)^(m(m+1)) = (-1)^(m/2). At k = 4 the pair is dual to each other, at k = 8 each is self-dual, as expected.
- Duality is by invariant perfect pairings: `IsDual M N` is an exact pairing with evaluation M ⊗ N → 1 satisfying p(am, n) = p(m, an), a moved past m by the braiding. `modules_D_dual` covers both orders of the pair, and the negative statements assume a nonzero ring.
- Steps 4 and 6 use no invertibility of α; the argument with y is right.
- The table: all steps, also when 2 is not invertible. `forced_modular_data` has exactly the hypotheses of the page. Given correction 1, symmetry, invertibility, the first row, the relation and (S^2)_11 = 1 are what a modular category supplies.
- ω = q^8 has ω^2 + ω + 1 = 0; [3] = 2 = dim A; classical dimensions of the exceptional local modules are at least 8.

Advice, not a condition: the theorem of Kirillov and Ostrik is over the complex numbers, so the scope note could say that the table is known to exist there; the comment of `local_module_modular_data` still says "Given the cited input".

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20520 opened.

Merged 2026-12-27 as PR #20520.
