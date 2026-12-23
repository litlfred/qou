"""F3c: the polylog as a spanning-tree log-determinant, against Kenyon (math-ph/0202018, Thm 1.1).

Owner upload 2026-11-30 (Kenyon 2002). Pre-registered checks (exact, mpmath):
K1  Kenyon's per-edge term K(theta) = (2/pi)(L(theta) + L(pi/2 - theta)) + (2 theta/pi) ln tan theta
    (L = Lobachevsky, c = tan theta) equals (2/pi) Ti_2(tan theta), Ti_2(c) = Int_0^c arctan(t) dt/t,
    and dK/d ln c = 2 theta/pi = P(e in UST) (Kenyon's critical edge probability).
K2  The slot polylog is a spanning-tree log-det of an explicit network: for each radial level m,
    two vertices joined by a unit edge and an edge of conductance x q^{-(2m+1)}. Its weighted
    spanning-tree count (= reduced-Laplacian det) is 1 + x q^{-(2m+1)}, so
        f(x) = h ln prod_m det(reduced Laplacian_m) = h Sum_m ln(1 + x q^{-(2m+1)}),
    and df/d ln x = h Sum_m P_m(level-m edge in UST), P_m = x q^{-(2m+1)}/(1 + x q^{-(2m+1)}).
    Same mechanism as K1: log-det = Int P(UST edge) d ln(conductance).
K3  Hence the carried chart Sum_k f(1/r_k) is h ln of the spanning-tree count of the network with,
    per rung k and level m, the rung's input conductance 1/r_k (times the framing weight
    q^{-(2m+1)}, F3f) in parallel with a unit reference edge. (R2 of f3c_ladder_logdet_probe as a
    spanning-tree count; checked on the unknot ladder.)

K4  q -> 1 per rung vs Kenyon's edge term: f_q(x) -> -Li_2(-x), and since Re Li_2(iy) = Li_2(-y^2)/4,
        -Li_2(-x) = -4 Re Li_2(i sqrt x),   Kenyon K(c) = (2/pi) Ti_2(c) = (2/pi) Im Li_2(i c):
    the per-rung polylog (real q) and Kenyon's critical edge term are the real and imaginary parts of
    one dilogarithm Li_2(i sqrt(conductance)). Not equal as functions (different kernels:
    ln(1+t) vs (2/pi) arctan t).

Run from the repository root:
    python3 computations/probes/mtower/f3c_kenyon_ust_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q, h = X.q, X.h
f = M.tower_term_li2q


def Lob(x):
    """Exact Lobachevsky function Lambda(x) = -int_0^x log(2 sin t) dt = Cl_2(2x) / 2."""
    return mp.clsin(2, 2 * x) / 2


def Ti2(c):
    """Exact Legendre inverse tangent integral Ti_2(c) = int_0^c arctan(t)/t dt
    via the generalized hypergeometric closed form c * 3F2(1/2, 1/2, 1; 3/2, 3/2; -c^2)
    for |c| <= 1 and the exact functional identity Ti_2(c) = (pi/2) ln(c) + Ti_2(1/c)
    for c > 1 (independent of both Cl_2 in K1 and Li_2(i*c) in K4)."""
    half = mp.mpf(1) / 2
    three_halves = mp.mpf(3) / 2
    if c <= 1:
        return c * mp.hyper([half, half, 1], [three_halves, three_halves], -(c * c))
    inv_c = 1 / c
    return (mp.pi / 2) * mp.log(c) + inv_c * mp.hyper(
        [half, half, 1], [three_halves, three_halves], -(inv_c * inv_c)
    )


def kenyon(th):
    return 2 / mp.pi * (Lob(th) + Lob(mp.pi / 2 - th)) + 2 * th / mp.pi * mp.log(mp.tan(th))


def main():
    with mp.workdps(max(40, mp.mp.dps)):
        print(f"q0 = {mp.nstr(q, 25)}  dps (exact 3F2) = {mp.mp.dps}")
        print("== K1: Kenyon per-edge term = (2/pi) Ti_2(tan theta); dK/d ln c = 2 theta/pi ==")
        w1 = w2 = mp.mpf(0)
        for th in (mp.pi / 12, mp.pi / 6, mp.pi / 4, mp.pi / 3, mp.mpf("1.3")):
            c = mp.tan(th)
            w1 = max(w1, abs(kenyon(th) - 2 / mp.pi * Ti2(c)))
            dK = mp.diff(lambda u: kenyon(mp.atan(mp.exp(u))), mp.log(c))
            w2 = max(w2, abs(dK - 2 * th / mp.pi))
            print(f"  theta = {mp.nstr(th, 8)}: K = {mp.nstr(kenyon(th), 20)}  (2/pi)Ti2 = {mp.nstr(2 / mp.pi * Ti2(c), 20)}")
        print(f"  max |K - (2/pi) Ti_2| = {mp.nstr(w1, 3)};  max |dK/dln c - 2 theta/pi| = {mp.nstr(w2, 3)}")

    print("== K2: f(x) = h ln (spanning-tree count of the radial parallel-edge network) ==")
    with mp.workdps(max(70, mp.mp.dps)):
        wf = wd = mp.mpf(0)
        for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
            tot = mp.mpf(0); dsum = mp.mpf(0); m = 0
            while True:
                a = x * q ** (-(2 * m + 1))
                Lred = mp.matrix([[1 + a]])            # 2 vertices, edges 1 and a: reduced Laplacian
                tot += mp.log(mp.det(Lred)); dsum += a / (1 + a)
                if a < mp.mpf(10) ** -75:
                    break
                m += 1
            wf = max(wf, abs(h * tot - f(x)))
            dfd = mp.diff(lambda u: f(mp.exp(u)), mp.log(x))
            wd = max(wd, abs(dfd - h * dsum))
        print(f"  max |h ln det - f| = {mp.nstr(wf, 3)};  max |df/dln x - h Sum P_UST| = {mp.nstr(wd, 3)}")

        print("== K3: Sum_k f(1/r_k) as a spanning-tree count (unknot ladder, K = 6) ==")
        qn = lambda n: (q ** n - q ** -n) / h
        r = [qn(k + 1) / qn(k) for k in range(1, 7)]
        tot = mp.mpf(0)
        for rk in r:
            m = 0
            while True:
                a = q ** (-(2 * m + 1)) / rk
                tot += mp.log(1 + a)
                if a < mp.mpf(10) ** -75:
                    break
                m += 1
        print(f"  h ln(tree count) = {mp.nstr(h * tot, 25)}  Sum f(1/r_k) = {mp.nstr(mp.fsum(f(1 / x) for x in r), 25)}")
        print("== K4: q -> 1 per rung; real and imaginary parts of Li_2(i sqrt c) ==")
        w = mp.mpf(0)
        for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
            w = max(w, abs(-mp.polylog(2, -x) + 4 * mp.re(mp.polylog(2, 1j * mp.sqrt(x)))))
            w = max(w, abs(Ti2(x) - mp.im(mp.polylog(2, 1j * x))))
        print(f"  max |-Li2(-x) + 4 Re Li2(i sqrt x)|, |Ti2(c) - Im Li2(ic)| = {mp.nstr(w, 3)}")
        for j in (2, 3, 4):
            qq = 1 + mp.mpf(10) ** -j
            hh = qq - 1 / qq
            tot = mp.mpf(0); m = 0
            while True:
                a = mp.mpf(1) / 3 * qq ** (-(2 * m + 1))
                tot += mp.log(1 + a)
                if a < mp.mpf(10) ** -25:
                    break
                m += 1
            print(f"  q = 1 + 1e-{j}: f_q(1/r) at r = 3: {mp.nstr(hh * tot, 15)}  vs -Li2(-1/3) = {mp.nstr(-mp.polylog(2, -mp.mpf(1)/3), 15)}")
        print("  reading: Kenyon (critical, 2D isoradial): log-det per edge = Int P_UST(e) d ln c with P = (2/pi) arctan c;"
              " QOU slot (real q): Int h Sum_m P_m d ln x with P_m = Fermi/ASEP occupation x q^-(2m+1)/(1 + x q^-(2m+1)).")


if __name__ == "__main__":
    main()
