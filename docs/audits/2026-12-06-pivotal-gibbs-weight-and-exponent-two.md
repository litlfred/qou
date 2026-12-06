# Pivotal / quantum-trace reading of the Gibbs weight, and where the exponent 2 can come from

**Date:** 2026-12-06 · Scope (a), nothing wired, nothing Derived, no Conditional row. Probe `computations/probes/pivotal_gibbs_weight/` (sympy, exact). Follows the lit review (2026-12-06-braided-averaging-characters-lit-review.md); sources now uploaded by the owner and read by text extraction. The pasted analysis from the owner is treated as unverified leads.

## What was checked against the uploaded PDFs (and what was not)
Checked in the text:
- **math/0101048 (Reshetikhin-Yakimov), Def. 6.1:** the Reshetikhin-Turaev quantum trace is qtr_V(L) = tr(b_V L) with b_V the balancing morphism; multiplicative on tensor products and *-compatible. The words Gibbs, KMS, modular do **not** occur in this paper. So the paste's "Haar state is a KMS state with modular group from the pivot" is **not supported by this upload**; it would come from Woronowicz / Neshveyev-Tuset / Carey-Rennie-Tong, none of which were uploaded.
- **1904.02226 (Burciu), eq. (4.3), Lemma 4.4, (4.6)-(4.8):** global dimension dim(C) = sum_i dim(V_i) dim(V_i*) (= d^2 terms, spherical: dim V* = dim V); class sizes |C_i| = dim(C)/n_i; character-to-idempotent map F_lambda^-1(chi_j) = dim(C)/dim(V_j) E_j*. So the categorical average over irreducibles carries dim(C) and 1/dim(V_j) weights, i.e. squares of quantum dimensions.
- **Etingof lecture notes (3.34):** Kostant Z-form / distribution algebra written out for sl2.
- **0404504 (ENO, categorical Radford S^4), 25228d9a (Ha, modified trace for pivotal Hopf G-coalgebras), 1611.00071 (rotation eigenvalues):** abstracts only. 2212.13426 and 1603.05699: divided powers occur (grep only).
Not checked: 1801.00321, 1809.00499, 0802.0317, 1109.2326 (not uploaded); the Lusztig JAMS paper and EGNO section numbers (file not opened beyond grep); every "Section/§" and "Theorem" attribution in the paste.

## Test 1: is the Gibbs weight the pivotal weight? (exact)
On V = C^2, K = q^H = diag(q, q^-1), quantum trace tr_q(x) = Tr(Kx), Z = [2] = q + 1/q. Then p+ = q/[2] = (1+o)/2 with o = tanh(ln q), p- = (1-o)/2, p+/p- = q^2, z_D = q p+. All verified symbolically (`pivotal_gibbs_weight_probe.out.json`, ten identities true). **Convention flag:** which of p+ / p- carries q^{+1} swaps under g -> g^-1 (left vs right pivot); K versus K^2 changes q to q^2. The neutron thread's test uses K = q^H (q^{2m} on weight m), matching the paste's q^{2m}. This establishes the weight is the normalised pivotal (RT quantum-trace) weight; it does **not** show the Woronowicz Haar state has this weight (untested, not in the uploads).

## Test 2: where can the exponent 2 come from?
Exact identity: (1+o)^-2 = (d/(2q))^2 = 1/(2 p+)^2, d = [2] = tr(g|V); limit 1 at q = 1. Two readings give the same exponent on a single fundamental line and are not separated by this data:
(i) **d^2 reading**: the categorical weights (dim(C) = sum d_i d_i*, 1/dim V_j in the character map) are squares of quantum dimensions, so a factor (d/(2q))^2 is the dimension-squared of one line.
(ii) **vertex-count reading**: one factor 1/(2p+) per one-sided vertex, N = 2 vertices in the weak process (TwoVertexOneSided).
Discriminator (a prediction, not run): a process with N one-sided vertices on a single line type gets (1+o)^-N under (ii) but stays (1+o)^-2 under (i). The corpus has no second process scored this way, so the exponent stays a Conditional choice. Literature gives no derivation of the exponent; it gives the d^2 structure of the weights.

## Test 3 (divided powers / Hilbert series): not run
Only the setting is confirmed: Kostant Z-form and Lusztig divided powers are in the uploads. A character-sum reading of the Hilbert series H_q is not attempted; the unweighted Weyl characters are q-independent in the Z-form, which is why a pure character average of an integer is an integer (stated in the paste; not verified here).

## Bearing on proton 12
Unchanged: a q-weighted average needs slope -3.5e4 between pins (PR 12519). The pivotal weight is a smooth O(1)-slope function of q, so this reading does not help the 12.

## Addendum (same day): second pass on the files found in the project uploads folder
All of the following were located (extracted text, not the original filenames; ids differ from the chat names). Checked in the text:
- **KMS/Haar for SU_q(2): supported, qualitatively.** Carey-Rennie-Tong (arXiv 0802.0317 content: "Spectral flow invariants and twisted cyclic theory from the Haar state on SU_q(2)"): the abstract says the twisting "comes from the generator of the modular group of the Haar state", and the introduction says the Haar state "is KMS for a certain circle action (which is not the gauge action)". Kaad-Senior (twisted spectral triple for SU_q(2)): left modular automorphism sigma_L := d_{k^2}, i.e. **K^2 in their convention k, not K**. So the modular weight is K^2 there and the pivot-vs-K^2 factor is a convention to fix, as flagged.
- **Haar weights equal the Gibbs weights (exact, from CRT Prop. 1 relations and eq. (2) at n = 1).** With a*a + b*b = 1, aa* + q^2 bb* = 1, b normal, and h(b*b) = (1-q^2)/(1-q^4) = 1/(1+q^2), one gets h(a*a) = q^2/(1+q^2). The pair {1/(1+q^2), q^2/(1+q^2)} equals {p+, p-} of this audit at Q = 1/q (their q < 1, ours > 1). Which entry carries which weight is convention; the set matches.
- **Modified trace = symmetrised integral:** Beliakova-Blanchet-Gainutdinov (1801.00321) abstract: for finite-dimensional unimodular pivotal Hopf algebras, shifting by the pivotal element gives an isomorphism between right integrals and modified traces. Geer-Kujawa-Patureau-Mirand (1809.00499): m-traces for non-unimodular pivotal categories, existence and uniqueness. **Bearing:** these matter only for non-semisimple categories (roots of unity), where [n]_q can vanish. At real q0 > 1 the category is semisimple and the modified trace is the ordinary quantum trace, so they do not bear on the exponent 2 at the substrate pin.
- **Divided powers (test 3):** the only exact statement run: the Gibbs partition function on V_j equals the character at K = q: Z_j = sum_m q^{2m} = [2j+1]_q, and the weight spaces of the Kostant/Lusztig Z-form are q-independent, so averaging over weights is the character evaluated at q^H. The "Hilbert series H_q" named in the request is not identified in the corpus search done here; no series test was run. Asking the formal-group thread what H_q is.
- **Second process for the exponent (test 2):** no process other than N = 2 weak vertices (neutron beta decay, muon decay, pion decay) is scored in the corpus (grep of docs/audits and the scorecard witness found only these). A discriminating case would be N = 4 (two-neutrino double beta decay) or a process with one weak vertex; neither is scored. Not run.
