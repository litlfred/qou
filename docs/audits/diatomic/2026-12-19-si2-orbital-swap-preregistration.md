# Preregistration: does the bond-length ordering predict the Si2 orbital swap?

Written 2026-12-19, before the script is run. Scope (a), Conditional, never Derived.

## Literature first
Hund's rule on the fixed textbook order (sg su pu sg' pg su', zf1d, PR 15791) matches 15 of 16 homonuclear
diatomics; Si2 is the miss (predicted pi_u^4 singlet, NIST X 3Sigma_g-, which is sigma_g^2 sigma_g'^2 pi_u^2,
i.e. the sigma_g' level sits below pi_u). The literature agrees that Si2 and Al2 are delicate: the two lowest Si2
states (3Sigma_g-, 3Pi_u) are close enough that ab initio work had trouble ordering them
([IBM Research record](https://researcher.draco.res.ibm.com/publications/can-the-lowest-two-electronic-states-of-silessinfgreater2lessinfgreater-be-ordered)),
and Al2 has a 3Pi_u ground state in modern ab initio work
([Al2 3Pi_u](https://scilit.com/publications/8529e1e0d98e9098045709c1647be38e)) although the Huber-Herzberg table behind NIST lists 3Sigma_g-.
So the multiplicity target is firm for Si2 but the orbital order for the third row is a genuine near-degeneracy,
not a settled textbook fact.

## Hypothesis H
The sigma_g'/pi_u order is set by bond length. The only bond-length quantity the q-spiral rule provides is a monotone
function of the mean period p-bar (r_e rises 0.2277 A per period), so any r_e threshold is a p-bar threshold t:
order II (sg su sg' pu pg su') for atoms with p-bar >= t, and also for O, F, Ne (kept from zf1d), order I otherwise.

## Fixed before running
- Thresholds tried: t in {2, 3, 4}. Only t = 3 is the physically motivated one (the swap is seen at the first
  period where the long bond weakens pi overlap); t = 2 and 4 are reported as the selection-hazard control, and t is
  not chosen by the result.
- Fill: electrons in that order, Hund's first rule in an open degenerate shell, as in zf1d. Targets: the 16 NIST
  X-state multiplicities already in `diatomic-multiplicity-zf1d.witness.json`. No new data.
- Pass: S-Si2 predicts triplet; C1' count >= 15 of 16 with no new miss among the molecules zf1d matched.
- Honest-read rule: fixing Si2 while breaking another molecule is a trade, not a gain, and is reported as such.
- Explicitly NOT claimed: the rule does not derive the order, it only maps p-bar to an order. It is one switch
  chosen from three positions.
