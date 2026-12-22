# Results: γγ ladder read in the flavour weight sectors (bean qou-4f8t)

**Run:** 2026-12-22, against the [preregistration](2026-12-19-qou-4f8t-flavour-sector-tower-preregistration.md), with no amendments.
**Probe:** `computations/probes/gg_flavour_sector_tower/flavour_sector_tower_probe.py`.
**Witness:** `flavour-sector-tower.witness.json`, beside it. Every S_μ(W, m) is stored as an exact Laurent polynomial in q.

A first run on 2026-12-19 was recorded on the bean, but its files were not kept. This probe was written again from the preregistration and gives the same answers. Literature is in §2 of the preregistration.

No measured value is used, and no word is ranked or selected.

## Answers

| | Question | Answer |
|---|---|---|
| H1 | Is S_μ(W, m) ≥ 0 in every flavour sector? | Yes, for all 1,276 one-nucleon and 2,720 two-nucleon sector values, at q = 11/10, 23/20 and the proton q₀. |
| H2 | Does the R-matrix agree with the Kostka formula? | Yes, 1,276 of 1,276 at both rational points. The other side is computed in the Hecke algebra, not from the R-matrix. |
| H3 | Do the flavour sectors split? | At m = 3 the p/n split is nonzero for all 58 words and equals −h(χ_(3) + χ_(2,1)). At m = 6 the pp, pn and nn values are pairwise different for all 58 words. |
| H4 | At what order in h does the interface cube move the m = 6 sectors? | Order 4, in all 48 cases (16 pairs, 3 sectors). |

Here h = q − q⁻¹, and the strand weight is K = q⁻¹ on u and q on d.

## Two exact identities

**Mirror identity.** For every one-nucleon word and every level, S_(b,a) = q^{2(a−b)} S_(a,b). It follows from H2. The Kostka number depends only on the unordered composition, so exchanging u and d changes only the pivotal weight. So the word itself does not tell a proton from a neutron; the pivotal factor does.

**The interface is a scalar.** The cube (σ₅σ₆⁻¹)³ meets the first six strands in strand 5 only. After the conditional expectation closes strands 6 to 11, what is left lies in the endomorphisms of one strand, which are scalars. So joining the two nucleons multiplies S_μ(A ⊗ B, m) by one factor c_B(q) for every m ≤ 6. The factor depends on B, not on A, not on the flavour sector and not on the level. H4 is the statement that c_B − 1 vanishes to order 4 at q = 1.

## Scope

These are statements about the 58 frozen words, the 32 two-nucleon words and the sectors listed in the preregistration. H1 is checked at three values of q, not for every q > 1. The mirror identity for general n is not proved in Lean.
