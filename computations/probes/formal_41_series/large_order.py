"""Q1/Q2 of PREREGISTRATION.md on D_1..D_K from blueprint.py output (exact rationals)."""
import re, sys
from fractions import Fraction as Fr
import mpmath as mp

D = [Fr(1)]
for line in open(sys.argv[1]):
    m = re.match(r"(\d+) \((-?\d+)(?:/(\d+))? \+ 0√3\)", line)
    if m:
        D.append(Fr(int(m.group(2)), int(m.group(3) or 1)))
K = len(D) - 1

def solve_exact(rows):
    n = len(rows); M = [r[:] for r in rows]
    for c in range(n):
        piv = next(r for r in range(c, n) if M[r][c] != 0); M[c], M[piv] = M[piv], M[c]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c] / M[c][c]; M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    return M[0][n] / M[0][0]

def extrap(seq, order):  # seq: dict k -> value (Fraction or mpf); fit in 1/k on last order+1 points
    ks = sorted(seq)[-(order + 1):]
    return solve_exact([[Fr(1, k ** j) for j in range(order + 1)] + [seq[k]] for k in ks])

with mp.workdps(80):
    vol = 2 * mp.im(mp.polylog(2, mp.expjpi(mp.mpf(1) / 3)))
    Ax = 2 * vol / mp.sqrt(3)
    print(f"K = {K};  1/A_x = {mp.nstr(1/Ax, 25)}")
    rho = {k: D[k + 1] / (k * D[k]) for k in range(1, K)}
    best = None
    for o in range(2, 7):
        r = extrap(rho, o); rv = mp.mpf(r.numerator) / r.denominator
        err = abs(rv * Ax - 1)
        print(f"Q1 order {o}: rho_inf = {mp.nstr(rv, 22)}  rel.err = {mp.nstr(err, 4)}")
        best = err if best is None else min(best, err)
    print(f"Q1 pass: {best < mp.mpf('1e-9')}  (best rel.err {mp.nstr(best, 4)})")
    Dm = [mp.mpf(d.numerator) / d.denominator for d in D]
    res = {}
    for s in (1, -1):
        Ks = {k: Dm[k] / mp.fsum(s ** m * Dm[m] * mp.gamma(k - m) * Ax ** (m - k) for m in range(k))
              for k in range(1, K + 1)}
        Kf = {k: Fr(str(mp.nstr(v, 70))) for k, v in Ks.items()}
        line = []
        for o in range(2, 7):
            v = extrap(Kf, o); v = mp.mpf(v.numerator) / v.denominator
            line.append(2 * mp.pi * v)
        res[s] = line
        print(f"Q2 s={s:+d}: K_K = {mp.nstr(Ks[K], 15)};  2pi*K_inf (orders 2..6) = "
              + ", ".join(mp.nstr(x, 10) for x in line))
    hit = {s: min(abs(x - 3) for x in res[s]) < mp.mpf("1e-3") for s in (1, -1)}
    print(f"Q2 pass: {hit[1] != hit[-1]}  (s=+1 hits 3: {hit[1]}, s=-1 hits 3: {hit[-1]})")
