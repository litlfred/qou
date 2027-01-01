# Bond split under the q-ILP cost order

2026-12-27, bean qou-6ldx. Follows PR 20738 (`def:fixed-strand-q-ilp`) and the owner's 14:14Z
messages on graph weights and q-strand counting. Preregistered in
`computations/probes/qilp_cost_order_split/PREREGISTRATION.md`. No measured value is used, and
nothing in the paper changes.

## Literature

The cost order is the paper's own (`def:fixed-strand-q-ilp`). Finding a maximum-weight b-matching
(here b = 3), and counting its optimal solutions, is standard combinatorial optimisation
(Schrijver, *Combinatorial Optimization*, ch. 31-33). The exact counts here come from an
edge-ordered dynamic programme rather than a general b-matching solver.

## Answer

**No. The cost order picks single placements, not an even split.**

- **Crossings first** (the order as written) places no bonds at all. The q-ILP audit already showed
  this by hand: joining nucleons costs crossings, for any number of nucleons. Nothing is left to
  split.
- **Action first**, or **every pair closed and then action**, picks one to seven tied placements per
  nucleus. In every nucleus some nucleon has one contact used by every optimum and another used by
  none, so the gap is 1. Even placement would need every contact to be used by the same share of
  optima.
- The optima favour proton–neutron contacts: all 24 bonds in ¹⁶O are pn, against 2/3 of the
  contacts. ⁸Be is the exception when every pair is closed: no 3-factor there uses only pn
  contacts, and the pn share equals the contact share.

## Where this leaves qou-6ldx

With 20743, 20748, 20770 and 20820, every reading tried so far gives an uneven split: the
ground-state mixture, temperature, production's graph weights, q-strand counting, and now the
q-ILP cost order. The even split stays a separate premise of the port-cap conjecture, tracked as register row F38. Scope (a):
these readings, ⁸Be, ¹²C and ¹⁶O, production's weights at the proton q₀.
