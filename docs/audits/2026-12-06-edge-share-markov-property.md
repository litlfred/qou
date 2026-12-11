# Markov (conditional-expectation) property and the edge-share exponent (scope a, nothing wired, nothing Derived)

Preregistration committed first: `computations/probes/edge_share_markov_property/PREREGISTRATION.md`. Probe and witness in the same directory
(mpmath 30 dps, shares mpf, 2542 nuclides of `binding_error_budget/rows_cache.json`, ladder arm LE; baseline N3 reproduced: mean 3.4319 %, weighted 1.9745 %).
Literature first: `/mnt/project-files/yd-rmatrix-lit/graph-sum-alternatives.md` (junction-tree factorisation, 2-trees: n_t = V-2, n_e = 2V-3).

## Angle
Not a braid word, graph sum or cell count: the Markov property of the trace as a conditional expectation. For x, y in H_n, tau(x s_n y) = z tau(xy), so the
tau-preserving conditional expectation onto H_n sends the new generator to the scalar z. Read as a junction tree: gluing one new vertex (strand) onto an existing edge
costs exactly z_D, and the edge algebra (the separator) contributes 1. This is a derivation for that gluing step, not a restatement.

## What it gives
1. **Derived part.** One z_D per ADDED STRAND. A connected complex on V vertices has derivable exponent V-2 (the 2-tree triangle count). Separators contribute nothing, which also
   explains why the junction-tree weight is prod T / prod e^(t_e-1) only for an exponent bookkeeping, not an extra factor.
2. **Not derived part.** Triangles beyond V-2 close cycles and add no strand. The Markov property is silent on them. The production premise (one step per triangle) is therefore derived only for 2-trees.
3. **Measured size of the gap** (counts only, no fit): derived fraction (V-2)/n_t is 0.617 (A<=6), 0.460 (A 7-8), 0.345 (A 9-20), 0.250 (A 21-59), 0.193 (A>=60); bulk FCC limit 1/8
   (n_t/n_e -> 4/3, (V-2)/n_e -> 1/6). Exactly one nuclide has n_t = A-2 (A=3). So the premise is derived on 1 of 2542 rows.
4. **Arm D** (share z_D^((A-2)/n_e), derived part only): mean |error| 34.35 %, weighted 37.64 % against N3 3.43 / 1.97, median signed +34.8 %. Bulk share 0.922 against 0.520. It over-binds everywhere
   from A=20; the cycle-closing triangles carry about 7/8 of the bulk exponent and the data want them.

## Verdict
No derivation of the per-triangle factor. New and checkable content: the Markov property fixes the exponent to the strand count V-2 and nothing more; the whole of the heavy-nucleus exponent
(80 % of it for A>=60, 87.5 % in the bulk) sits in cycle-closing triangles, whose factor needs an argument that is not a Markov step: a skein relation at the 2-cell, or a handle (2-handle on a cycle) evaluation.
That is the sharpened open problem: the factor for a triangle attached along a CLOSED cycle of existing strands. Previous routes (12245, 12251, 12264) were all fresh-strand or word routes and could not see this split.
Not tried: a 2-handle / Kirby-colour evaluation (would give a Delta-type factor, and no corpus object computes it for this complex); the dense TL check of closing triangles for A<=5 (infeasible to define without a letter rule, see 12251).
Premise wording only: the connected-complex assumption is used for V-2; disconnected complexes would give V-components.
Not wired; no Lean class added (the compiled class EdgeShareIsMarkovPowerOfCellsUncapped already carries the premise; this audit shows its hypothesis exceeds the Markov property by 80 %+ of its exponent).
