# Deuteron unlike-pair share from the spin–isospin channel split: not derived

**Date:** 2026-12-13 · issue #14126 · attack 4 of `2026-12-13-recent-results-vs-accuracy-gaps.md` §3.4 (PR #14125) · scope (a), nothing wired, no Conditional row · prereg [`PREREGISTRATION.md`](../../computations/probes/deuteron_spin_isospin_share/PREREGISTRATION.md) (committed `b0d479853` before the run) · probe [`probe.py`](../../computations/probes/deuteron_spin_isospin_share/probe.py), mpmath 50 dps.

## Question
Production ²H is the one edge at share 1/2: 1.139 MeV, −48.8 %. Share 1 gives +2.4 % (#13741, #13738). Does the spin–isospin channel split (`QOU.Nuclear.SpinIsospinEdgeChannelSplit`, #13407) derive share 1 for the deuteron, or is it a choice?

## Literature and corpus
Wigner 1937 (SU(4) supermultiplets; pair exchange sums); #13407 (channel split in Lean), #13741 (deuteron on the cup–cap bond, addendum 4 on spin vs isospin), #13746 (H₂ shape tracks spin), #13738 parts 2–3 (bond-class shares from counting: none derived), PR 12136 (lone-edge share from Stokes walk geometry, same light-nucleus pattern), `conj:bond-share-is-contact-count`.

## The derivation (reading R1)
The Lean split, with the edge weight as the unpolarised mean over the contact states, gives V₀₁ = w_like and V₁₀ = (4 w_pn − w_like)/3. A spatially symmetric A ≤ 4 nucleus has n_t triplet-even and n_s singlet-even pairs with n_t − n_s = C(A,2)/2 + S(S+1) − 3A/4: ²H 1/0, A = 3 3/2 each, ⁴He 3 each. Replacing the unpolarised edge sum by V₁₀ n_t + V₀₁ n_s, with the contact share 1/2 kept:

* **A = 3, 4 do not move at all.** (3/2)(V₁₀ + V₀₁) = 2w_pn + w_like and 3(V₁₀ + V₀₁) = 4w_pn + 2w_like are identities of the split. So the committed unpolarised edge weights are already exact for ³H, ³He and ⁴He.
* **The deuteron moves by (4 − r)/3 = 1.0706** (r = w_like/w_pn = 0.78810): 1.2196 MeV, **−45.2 %**. Its pair is pure (S,T) = (1,0), not the 3:1 mean.

So the spin–isospin split gives an effective unlike share of 0.535 for ²H, not 1. The +2.4 % is **not** derived by it.

## Backup readings
| Nucleus | R1 (derivation) | R2 share = contact-sector fraction | R3 share 1 (the fitting cell) |
|---|---|---|---|
| ²H | −45.18 % | +9.65 % | +2.41 % |
| ³H | −29.78 % (= production) | +7.67 % | +7.67 % |
| ³He | −32.80 % (= production) | +8.35 % | +8.35 % |
| ⁴He | −28.73 % (= production) | −6.28 % | −6.28 % |

R2 reads the bulk share 1/2 as the fraction of a free pn pair's spin–isospin basis in the contact sector (4 of 8), so a pair that is surely in contact has share 1. In A ≤ 4 every pair is, which doubles all the light edges and brings ³H, ³He, ⁴He within 8.4 % (P3, which predicted this would over-bind, is falsified). But R2 is a new object: the same count gives a free like pair 1/4, not the committed 1/2, and it puts ²H at +9.65 %, further from AME than share 1 because the deuteron's channel weight is 7 % above the mean. It fails the preregistered pass criterion. R2 and R3 agree exactly at A = 3, 4 and differ only at ²H.

## Verdict
Scope (a). The spin–isospin channel split alone does not derive the deuteron's unlike share; it gives a 7 % weight correction to ²H and none to A = 3, 4. The remaining factor of about 1.87 on the deuteron is not a spin–isospin effect. It is the contact share itself (a light nucleus whose pairs are all in contact), which is what the geometric lone-edge share (PR 12136) and the R2 count both point at. Neither is derived; the light-nucleus improvement from share 1 stays a choice.

## Open (for a later card, not raised here)
* R2 generalises to "share = probability the pair sits in the spatially even sector". For A ≥ 5 that needs the per-nucleus spatial symmetry (Wigner supermultiplet), i.e. the G5 isospin-state reading, which stays an owner decision.
* R1 is a correct, small fix to the deuteron weight that changes no other light nucleus. Wiring it would need a compiled Lean class and an owner call; it moves ²H by 3.6 points only.

## Addendum (owner, 2026-12-13 15:24Z, "can we derived?"): share 1 on A ≤ 4 is already a proved occupancy

No new compute; this reads existing Lean and the evaluator.

* `QOU.Nuclear.ThreeStrandPortCapDerivation.occupancy_eq_cap3Strand` (sorry-free) proves that a nucleon of degree d places its strand pairs with per-bond occupancy `min(1, 3/d)`, from three premises: P1 one strand pair per bond (`bond_uses_one_pair`, from the 6-port density web plus the reading that ⁴He = K₄ uses all ports), P2 saturation (energy minimisation, owner ruling 2026-11-22), P3 bond symmetry (derived from P2).
* Every nucleon of ²H, ³H, ³He and ⁴He has degree ≤ 3, so every edge there has occupancy **1**. The evaluator's capped rule (`evaluate()["b_strong_MeV"]`) does exactly this: ²H 2.2783 MeV, ³H 9.1324, ⁴He 27.2186 (all edge caps 1.0, checked).
* The scored model instead uses R-b (`strong_contact_budget_mev`, `conj:bond-share-is-contact-count`, no instance): a uniform 1/2 on every edge. On A ≤ 4 that **contradicts** P1, whose own derivation assumes the K₄ bonds are fully occupied.

So the deuteron's share 1 is derived, conditional on the same K₄-saturation reading that gives the port cap; it is not a new choice. Combined with the R1 channel weight (also conditional, on the "unpolarised mean" reading of #13407, owner question 2 there still open): ²H **+9.65 %**, ³H +7.67 %, ³He +8.35 %, ⁴He −6.28 %. With the unpolarised weight kept: ²H +2.41 %, the rest unchanged.

**What is not derived is the bulk.** The same theorem gives 3/12 = 1/4 at degree 12 (`bulk_share_eq_quarter`), and the scored 1/2 there needs `BulkBondPortHalving` (no instance). A rule "cap3Strand for small degree, 1/2 in bulk" has an underived jump, the same finding as the one-cell-edge share rule (PR 12425). Re-scoring A ≤ 4 on cap3Strand is an owner call because it changes scored rows.
