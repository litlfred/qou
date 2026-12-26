#!/usr/bin/env python3
"""Spectral form of the weaving-knot Kashaev value at every Galois conjugate (bean qou-pc7n).

<W(3,m)>_N = sum_{s in S0} clos(s) (M^m)[s,s], M = transfer matrix of V0 = s0 s1^-1
on the reachable 3-strand states. Writing M = sum_i lam_i R_i L_i^T gives
<W(3,m)>_N = sum_i mu_i lam_i^m, mu_i = sum_{s in S0} clos(s) R_i[s] L_i[s].
A uniform-in-m (hence uniform over 4_1, 8_18, 10_123) positivity certificate would
follow from lam_i real (> 0 for odd m) and mu_i >= 0. This probe measures whether
that holds. Numeric only (mpmath, dps 50), not a proof.

RESULT (2026-11-29, run N = 3..6, scope (a) negative): the spectral form does NOT
reconstruct the value. At N = 6, a = 1 (dim 181, 77 live modes) it gives
<m2> = -3.860 against the true <4_1>_6 = 89 (Habiro control). The live eigenvalues
collapse onto three values, lam ~ 2.1537, 1, 0.4643 (lam * 1/lam = 1, lam + 1/lam
~ 2.618), each with large multiplicity, so M is numerically defective (Jordan blocks)
and mp.eig's left/right eigenvectors are meaningless. The exponential growth of
<W(3,m)>_N in N therefore sits in the NILPOTENT part of M (polynomial-in-m binomial
terms), not in lam^m. A certificate of the form sum mu_i lam_i^m with mu_i >= 0 is not
available; a uniform certificate must work with the Jordan structure (or the Habiro /
Hermitian-square route), not the semisimple spectrum.
"""
import math, sys
import mpmath as mp
import weaving_kashaev_probe as W
from galois_conjugate_state_sum_probe import RingA
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(50, mp.mp.dps))

def run(N, a):
    R = RingA(N, a); F = W.f_table(R); n = R.n
    S0 = [(0, r1, r2) for r1 in range(n+1) for r2 in range(n+1)]
    states, idx, frontier = [], {}, list(S0)
    for s in S0: idx[s] = len(states); states.append(s)
    rows = {}
    while frontier:
        s = frontier.pop()
        row = W.transfer_rows(s, W.PERIOD, n, F); rows[s] = row
        for t in row:
            if t not in idx: idx[t] = len(states); states.append(t); frontier.append(t)
    d = len(states); M = mp.zeros(d, d)
    for s, row in rows.items():
        for t, v in row.items(): M[idx[s], idx[t]] += v
    E, L, Rr = mp.eig(M, left=True, right=True)
    out = []
    for i in range(d):
        mu = mp.mpc(0)
        for s in S0:
            k = idx[s]; mu += W.clos(R, s[1:]) * Rr[k, i] * L[i, k]
        out.append((E[i], mu))
    vals = {m: sum(mu * lam**m for lam, mu in out) for m in (2, 4, 5)}
    return d, out, vals

for N in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
    for a in range(1, N//2 + 1):
        if math.gcd(a, N) != 1: continue
        d, out, vals = run(N, a)
        sig = [(lam, mu) for lam, mu in out if abs(mu) > mp.mpf(10)**-30]
        nonreal = sum(1 for lam, mu in sig if abs(lam.imag) > 1e-25*max(1, abs(lam)))
        negmu = sum(1 for lam, mu in sig if mu.real < -1e-25)
        neglam = sum(1 for lam, mu in sig if lam.real < 0 and abs(lam.imag) < 1e-25)
        print(f"N={N} a={a} dim={d} live={len(sig)} nonreal_lam={nonreal} mu<0={negmu} lam<0={neglam} "
              + " ".join(f"<m{m}>={mp.nstr(v.real,12)}" for m, v in vals.items()), flush=True)
        if N <= 5:
            for lam, mu in sig: print("   lam", mp.nstr(lam, 10), " mu", mp.nstr(mu, 10))
