# Preregistration: deriving the five extra premises behind H_q from the Markov-trace / Hecke axioms (written BEFORE any run)

Date 2026-12-06. Exact sympy / Fraction only; no measured value is read, compared or wired. Status of every outcome: at most Conditional. PR 12419, the N-table and the scorecards are not touched. The neutron thread's null set stays N = 12; nothing here is scanned against an observable.

## Literature first (done before predicting)
Held: arxiv-1909.06797v5 (grand canonical partition function over Young diagrams, sec. 4), arxiv-2105.09342v1 (q-deformed growth, fugacity t>0), arxiv-2106.07444v2 (Markov trace of Ocneanu and Jones as a Hecke trace, sec. 7), arxiv-0911.4494v2 (Molien series, sec. 6). Corpus: `computations/probes/ocneanu_weights_are_sl_n_quantum_dimensions.py` (convention D is the N=2 member, w_lam = dim_q(V_lam)/[2]^n, frame-general in z and z_- = z - hbar); `canonical_markov_weights_h3_are_sl2_dimensions.py`; `docs/audits/2026-12-06-hq-gap-and-hecke-series.md` (the five premises). I did not find any statement of "vertex weight = sum over the tower".

## Notation
p+ = q/[2], p- = (1/q)/[2] (K-weights over qdim V; p+ + p- = 1). h = q - 1/q. o = h/[2]. z = q^3/(q^2+1) (convention D). zb := z - h (the stabilisation parameter of sigma^-1).
y_lam^D := dim_q(V_lam^{sl_2})/[2]^n (two-row truncation; zero for >= 3 rows).
Y(s) := sum_n s^n y_(n)^D.  H_q = 1/(1+h+o^2).

## Predictions (falsifiable)
P1 (moment equations). For n = 3, solving tr(1)=1, tr(s1)=z, tr(s1 s2)=z^2 with the H_3 characters gives y_(3) = [4]/[2]^3, y_(21) = 1/[2]^2, y_(111) = 0 exactly. (Expected PASS; this is also in the corpus.)
P2 (Schur form). y_(n)^D = h_n(p+,p-) (complete symmetric), y_(1^k)^D = e_k(p+,p-) (so 0 for k>=3), exact for n <= 12. Branching: y_mu^{(n)} = sum over children y_lam^{(n+1)} for all two-row mu, n <= 10 (Markov restriction tr_{n+1}|H_n = tr_n).
P3 (reciprocity). (sum_n s^n y_(n)) * (sum_k (-s)^k y_(1^k)) = 1 exactly, i.e. Y(s) = 1/(1 - s + s^2/[2]^2); the column polynomial is finite BECAUSE y_(1^3)=0 (convention D). Exact to order 14.
P4 (identification). H_q = Y(-h) = 1/(1 + h + o^2) exactly; the left twin is Y(+h). Equivalent: 1/H_q = sum_k y_(1^k) h^k, a FINITE sum with POSITIVE fugacity h.
P5 (source of sign and of h). zb = z - h = z(1/q) exactly; z = q(1+o)/2; 1 + o = 2z/q; o = h/[2]; -o = (zb - z)/[2]; h = z(q) - z(1/q). tr(x s^-1) = zb tr(x) (Hecke relation s^-1 = s - h).
P6 (Gibbs link). y_(n+1) = p+ y_(n) + p-^(n+1) exactly; so y_(n+1)/y_(n) -> p+ = (1+o)/2 (q>1).
P7 (negative, stabilisation sum). The sum Markov stabilisation gives, sum_k t^k tr_{n+k}(b s_n...s_{n+k-1}) = tr_n(b)/(1 - t z), geometric, braid-independent; at t=-o it is 1/(1+o z), which differs from H_q at q=2 (exact rational).
P8 (decoys, each must differ from H_q and from (1+o)^-2 at q=2 exactly): D6 = 1/(1+o z); D7 = Y(-o) = 1/(1+o+o^2/[2]^2) (wrong normalisation: dimension-normalised fugacity on Markov weights); D8 = 1 + o + o^2/[2]^2 (column polynomial at fugacity o); D9 = Y(h) (left twin).
P9 (exponent). The Euler product has exactly N=2 factors because y vanishes beyond two rows: 1/((1 - s p+)(1 - s p-)). Predicted: this "2" counts modes (rows), not vertices.
P10 (what stays open, predicted before running): nothing in P1-P9 forces fugacity s = zb - z at every tower level, nor selects row-family over its reciprocal. If any probe contradicts a derived identity, report it.

## Candidate count
New candidates/decoys: D6, D7, D8, D9 = 4. If ever scanned with the neutron set: 12 + 4 = 16. None is scanned here.
