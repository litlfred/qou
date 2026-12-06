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
