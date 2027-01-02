# Results, Addendum A: why the neighbour walk fails

Run after the addendum commit. Exact signs at q₀ (same rows as the q-ILP probe).
`PYTHONPATH=computations python3 computations/probes/qilp_lnat_convexity/avenues.py`.

| avenue | test | result |
|---|---|---|
| **Scale** | strand step size 1, 2, 3 | false local minima **14, 14, 0** (S1 holds) |
| **Constraints** | Chebyshev rows only | 72 states, every strand count in {3, 6} (C1 holds) |
| | block-character rows only | 176 states, strand counts 1..6 allowed; m restricted to the same 5 pairs |
| **Pure braids** | unit m-steps on the lattice k ∈ 3ℤ³ | every local minimum is global (P1 holds) |
| **Braid words** | — | not tested; another word changes the state space |

Reading. The failure is a scale mismatch. One Chebyshev row per strand block admits only
k ∈ {3, 6}: the powers of σ₀σ₁⁻¹ whose closure has trivial strand permutation (Lean
`RibbonFlipStokes.ruleQ_pure_iff`: pure ⇔ 3 ∣ k). A unit step in k always leaves the feasible
set. With the pure-braid step V^{±3} (writhe 0, `ruleQ_writhe_even`) the plain neighbour
walk reaches the optimum 30 from every feasible start. The m-part is still not midpoint convex,
but its 5 states have no false local minimum.

The block rows do not know about the period: without the Chebyshev rows the least cost would
be at k = 1, which is not pure.
