---
# qou-elwi
$schema: bean/1.0.0
title: "One Lean theorem for every item: sign character of S_n, photon filtration depth, Hecke-Markov transitions"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T14:40:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21299

Pages: pontryagin-dual-coxeter-character; hecke-markov-transition; macdonald-hook-telescope; fcc-up-tetrahedra-count; casimir-polynomial-n-strands.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at c648136afd, on 3 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at c648136afd: the five page texts with their proofs, the five theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

Signed as they stand: the sign character of `S_n`, and the hook-content telescope.

Signed on three clauses:

1. **Hecke-Markov, the proof.** Item (ii) of the proof says that the stationary law of `K_i` is the uniform measure on `S_n`. A single `K_i` has many stationary laws: every measure that is invariant under `s_i`. Write that the uniform measure is stationary for every `K_i`, and that a Mallows measure with `Q ≠ 1` is not. Also, the docstring of `hecke_markov_transition_every_item` says that the braid relation fails "over an ordered domain", and the header of the file says "if `q ≠ 0`". The theorem has it over every non-zero ring; correct both.
2. **Up-tetrahedra.** The paragraph after item (b) says that the `t(v)` and their mirror images are all the tetrahedra of nearest neighbours, and that `A` nucleons form at most `2A` of them. The theorem has the bound for each orientation, but not that there are no other tetrahedra. `fcc-nearest-neighbour-cells.lean` proves both (`cells_every_item`). Add it.
3. **Casimir polynomial.** The last paragraph says that `p_k` projects on the part of highest weight `n - 2k`, and that `C` is a polynomial in `J` with coefficients in `R`. The theorem has neither. `casimir-highest-weight.lean` proves both (`highest_weight_every_item`): `p_k` is the identity on everything that `E, F, K, K⁻¹` generate from a highest weight vector of weight `n - 2k`, and `0` on the others. Add it.

The files are in the project folder `second-readings/`, with the same three axioms.

**Three clauses settled, read at 5b4a7b9390.** (1) The proof of the Hecke-Markov page now says which measures are stationary, and `stationary_iff` proves it; the docstrings are corrected. (2) `cells_every_item` proves that the tetrahedra of nearest neighbours are the `t(v)` and their mirror images, and the bound `2A`. (3) `highest_weight_every_item` proves the last paragraph of the Casimir page. The author notes name the three theorems. All five pages are signed, with no open clause. Compiled here; axioms propext, Classical.choice, Quot.sound.
