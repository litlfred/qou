"""F2b check of F6b's colour tower (claude/mtower-f6_markov_invariant_rk @ 137d72c7a).

F6b: a nucleus is a connected sum, J_k(atom) = prod_pieces J_k / [k+1]^(A-1), the free
nucleus a disjoint union, J_k(free) = prod J_k; tower S = Sum_k f(J_k/J_{k-1}).
Question (F2b, owner "Combine"/"Record, wait F6"): is the cross-nucleon pair term zero
in this chart? Log level: yes (connected sum). f level: f is applied to the whole
nucleus ratio, so the cross-piece Ursell cluster S - Sum singles is NOT zero, and since
the singles are identical in atom and free it is the chart's entire binding.
Inputs: F6b's printed J_k(p), J_k(n), k <= 4 (out lines 15-26, 18 digits, carried as
mpf strings; the check is good to ~1e-17, limited by the printed digits).
Run from the repository root:
    python3 computations/probes/mtower/f2b_colour_ursell_check.py
"""
import sys
import f3_presentation_invariance_probe as F
mp, M, X = F.mp, F.M, F.X
q = X.q; f = M.tower_term_li2q
br = lambda k: (q**k - q**-k) / (q - 1/q)
# F6b out lines 15-26 (printed at 18 digits): framed coloured Jones of p, n, k = 0..4
Jp = [mp.mpf(1)] + [mp.mpf(s) for s in ("2.70155649739842454","4.21181984726835384","7.93761772886128178","37.4693098592124401")]
Jn = [mp.mpf(1)] + [mp.mpf(s) for s in ("3.19823008595154348","7.21655884138494986","30.7850095418122998","624.017874705499429")]
J2a = lambda k: Jp[k]*Jn[k]/br(k+1)          # connected sum (atom)
J2f = lambda k: Jp[k]*Jn[k]                  # disjoint union (free)
S = lambda J, K: mp.fsum(f(abs(J(k)/J(k-1))) for k in range(1, K+1))
rp = lambda k: Jp[k]/Jp[k-1]; rn = lambda k: Jn[k]/Jn[k-1]
for K in (1, 2, 3, 4):
    sa, sf = S(J2a, K), S(J2f, K)
    singles = mp.fsum(f(rp(k)) + f(rn(k)) for k in range(1, K+1))
    print(f"K={K}: S_atom/A={mp.nstr(sa/2,10)} S_free/A={mp.nstr(sf/2,10)} (free-atom)/A={mp.nstr((sf-sa)/2,10)}"
          f" | Ursell atom = S_atom - singles = {mp.nstr(sa-singles,10)}  free = {mp.nstr(sf-singles,10)}")
