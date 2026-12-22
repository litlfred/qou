# Result: preregistered peel-weight test, 2026-12-22

**Outcome: not run. The first step of the preregistration cannot be done.**

The preregistration (committed 2026-12-15, before any evaluation) says the run first fixes `λ_A ⊢ 3A`, for A = 2, 3, 4, as "the partition whose character the production pipeline records as the level-A character", and only then computes `w`.

The production pipeline records no such partition. `computations/canonical_tr_m_via_branching.py` (`compute_tr_m_via_branching`, the loop after `y_table = y_lambda_at(n, q_val)`) computes the Markov trace

    tr_M(β_atom) = Σ_{λ ⊢ 3A} y_λ · χ^λ(β_atom)

over every partition of 3A. `compute_chi_lambda_via_branching` takes λ as an argument and is called for each one in turn. The A ≥ 3 route (`tr_m_atom_via_transfer.tr_m_atom_zn`) also sums over all p(3A) partitions. Elsewhere in `computations/`, `λ_A` names a fitted density constant (`canonical_mass.py`, line 31), not a partition.

So `cv(A) = χ^{λ_A}(β_atom)` is not defined by the block's data. Choosing a partition now, after seeing this, would be a post-hoc choice, which the preregistration rules out. No value of `cv` or `w` was computed.

What is needed is an owner decision on what `cv(A)` is, for example the Markov trace `tr_M(β_atom)` that the pipeline does compute. Any new candidate `w(A)` for that quantity has to be preregistered again before it is run.

Work item: qou-qkev. Issue #14939.
