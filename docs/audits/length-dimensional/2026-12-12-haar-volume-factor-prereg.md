# Preregistration: Haar-integral volume factor W(V) for the bound-state condition

Written before the run. Scope (a) if negative; nothing wired; Conditional.

Literature first. `gibbs-vertex-state.md` (Lean `haar_eq_gibbs`): the SU_q(2) Haar weights at spin 1/2 are the Gibbs
weights at q -> q^-1. The Haar state of the quantum plane / SU_q(2) (Woronowicz; library arxiv-1108.5365 quantum plane,
arxiv-1203.2182 quantum volume conjecture) gives moments of |a|^2k. Using the standard Haar moment
h((a*a)^k) = (1 - Q^2)/(1 - Q^(2k+2)), Q = 1/q at the proton pin (not derived here: cited form, used as a candidate W).

Candidates (fixed before the run), volume proxy k = crossing number:
 H1: W(k) = (1 - Q^2)/(1 - Q^(2k+2)).
 H2: W(k) = 1/[k+1]_q, [n]_q = (q^n - q^-n)/(q - q^-1).
Bound condition: k (W(k+1) - W(k)) + N W(k) = 0, N = 6, 9, 12, k = 0..200.
Prediction: W is positive and non-increasing with |W(k+1)-W(k)| < W(k)/k for k >= 1, so F > 0: no root.
Null/selection: two candidates, chosen from the literature, not tuned.

## Result
H1 (Haar moment, bounded and nearly flat): F > 0 for k = 0..200, N = 6, 9, 12 (minima 1.13, 1.70, 2.26). No root.
H2 (1/[k+1]_q): sign change at k = 60, 90, 121. My prediction "no root" was WRONG for H2: W decays like q^-k, so
W(k+1)/W(k) -> q^-1 and F = W (N - k (1 - 1/q)) vanishes at k* = N/(1 - 1/q) = N/hbar_q (60.5, 90.7, 121.0 for
N = 6, 9, 12, matching the integer sign changes up to the finite-k correction). This is an exact consequence of
any single decaying channel with ratio q^-1, not a derivation of the Gibbs factor: a candidate W that decays
exponentially always has a root at N/(1 - ratio). Consistent with the earlier Lean result: a channel with
ratio > 1 never binds; a channel with ratio q^-1 < 1 always does, at k* = N/hbar_q.
What it does not give: a length. The crossing number k* is a pure count; a length needs a unit per crossing
(the free datum). Selection hazard: two candidates, so the root in H2 has no standing as evidence for H2 being the
physical volume factor; the reading k* = N/hbar_q is an identity of the decaying ansatz.
