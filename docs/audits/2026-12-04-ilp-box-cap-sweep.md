# Sweep: do the corpus ILPs depend on their box caps?

Date 2026-12-04. Follows the owner's ruling (ILP pick = ground state, Z(q0) = its spread) and the finding
that the reading-3 photon-pair ILP had an unstated box cap (k ≤ 6, m ≤ 3).
Inventory: every `computations/**/*.py` that runs an ILP (grep `\bILP\b|integer linear`), 41 files.

## The general argument

If the cost is strictly increasing in each capped variable and a feasible state exists strictly inside
the cap, no state beyond the cap can be cheaper, so **the cap cannot change the ILP optimum**. It can
change only Z (the spread), because Z sums over all allowed states.

## Files with an explicit cap

| File | Cap | Cost monotone in capped variable? | Optimum inside cap? | Effect |
|---|---|---|---|---|
| `probes/photon_pair_chain_hadic_probe.py` | k ≤ 6, m ≤ 3 | yes (2k, 4m) | yes (3,3,3,1,2) | optimum safe; Z changes (15.7 % → 4.8 % at k ≤ 12, m ≤ 4) |
| `probes/chain_reaction_cascade_probe.py` | KMAX 6, MMAX 3 | yes (2k), lexicographic after violation | yes (k = 3) | optimum safe; allowed set beyond k = 22 is Sturmian, not 3ℤ |
| `qbeta/qbeta_knot_operator_ilp_h6_tower_probe.py` | word length ≤ 3 | E ≥ 0 and a 1-letter word attains E = 0 | yes | optimum safe |
| `qbeta/qbeta_knot_operator_ilp_ohara_cost_probe.py` | word length ≤ 4 | **no** (O'Hara energy, not length) | not shown | **cap-sensitive in principle**; the file itself limits its claim to short operators |
| `qbeta/qbeta_adjunction_ilp_probe.py` | cap 2–14 tabulated | — | reports per cap | already cap-aware |
| `qbeta/qbeta_nl84_provenance_probe.py` | cap tabulated | — | — | already cap-aware |
| `lever1_qholonomic_reverify.py` | MMAX 13 | not an ILP selection (data range) | — | n/a |
| `build_atomic_braid_recipe_{n,p}_chain.py` | braid length 11 | fixed word, not a search | — | n/a |

The remaining files mention ILPs in prose or use a fixed finite alphabet with no cap variable.

## Findings

1. No production ILP optimum depends on its cap; the ones that could (monotone cost) are safe by the
   argument above.
2. The only cap-sensitive ILP is the O'Hara-cost knot-operator probe, and it already says so.
3. Every capped ILP's **spread** depends on the cap. Under the owner's ruling, a reported spread must state
   its cap, or use an uncapped closed form where one exists (`computations/probes/q_ilp/reading3_closed_form.py`).
