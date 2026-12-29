# Preregistration: bond split under the q-ILP cost order (bean qou-6ldx)

2026-12-27, written before any code. Follows the coordinator's suggestion after PR 20738
(`def:fixed-strand-q-ilp`) merged, and the owner's 14:14Z messages ("We should not just be
averaging. There are weights for the graph and such." / "And also q-strand counting....").

## Question

The q-ILP with a fixed number of strands picks one optimum by a cost order: fewest crossings,
then fewest active pairs, then least action. Does applying that order to bond placements on the
production FCC clusters (⁸Be, ¹²C, ¹⁶O) share each nucleon's bonds evenly?

## What is already settled, and is not re-tested

The merged audit `docs/audits/2026-12-27-q-ilp-with-a-fixed-number-of-strands.md` (section "The
action") finds by hand that two nucleons side by side cost 12 crossings and joined cost at least
16, and that "the same count holds for any number of nucleons". So with crossings first, every
nucleus picks the empty placement: no bonds, nothing to split.

**C1 (taken from that audit, not computed here).** Crossings first gives zero bonds in every
nucleus.

## The two orders that do place bonds

- **(a) Action first.** Bond count free; choose the placements with the largest production action
  release, the sum of λ_e over placed bonds (λ_e = s_e·d_kind, as in PR 20820), at most three
  bonds per nucleon. The same audit notes that putting action before crossings is what makes
  nucleons bind at all.
- **(b) Strand count fixed, then action.** Every nucleon closes all three of its pairs, so exactly
  3A/2 bonds (a 3-factor of the contact graph). Crossings and active pairs are then equal for
  every placement, assuming one crossing per bond as in production's interface letters, so the
  action decides.

Under each, the split of a nucleon's bonds is read as the fraction of optimal placements that use
each of its contacts (uniform over tied optima).

## Predictions

- **C2.** Optima are few: at most 8 tied optimal placements in each nucleus, under (a) and (b),
  because the λ_e are generic rationals.
- **C3.** The split is far from even: for some nucleon the gap between its most-used and
  least-used contact is at least 0.5, in every nucleus, under (a) and (b).
- **C4.** Under (b), proton–neutron contacts are over-used: the pn share of placed bonds exceeds
  the pn share of contacts, in every nucleus.

A failed prediction is reported as failed. Negatives are scope (a): this reading of the cost
order, these three nuclei, production's weights at the proton q₀.
