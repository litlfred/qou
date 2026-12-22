"""Bethe log ln k0(nS) from the so(4,2) double integral, with no sum over intermediate states.

Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-19-all-four-attacks-preregistration.md,
items A2 and A2b (addendum committed before these runs). Scope (a): mathematics of the Coulomb problem
plus a comparison with the CODATA 2022 Table V values; nothing wired, nothing in a proof. mpmath only.

Representation (Maclay 2023, arXiv 2305.18229, eq. 297-302; Alber 2026, arXiv 2604.06806, eq. 25-32),
dipole approximation, energies in units of |E_N|:
  F(N, phi) = sinh(phi) e^phi * int_0^inf ds e^{nu s} dQ/ds,   nu = N e^{-phi},
  Q(s) = sinh^2(s/2) M_N0(s),  M_N0 = (a + bC)^{-2N} 2F1(1-N, -N; 1; b^2 S^2),
  a = cosh(s/2), b = sinh(s/2), C = cosh(phi), S = sinh(phi).
F -> 2N as phi -> inf, and ln k0(nS) = -(1/N) int_0^inf (F - 2N) dphi - 2 ln N.
The s-integral is done in x = e^{-s}: Q = sum_k R_k x^k; the terms k <= N are continued analytically
(k R_k / (nu - k)); the poles at nu = k < N (radiative decay to lower n) are taken as principal values in
phi, residue G = -sinh(phi0) e^{phi0} R_k(phi0), phi0 = ln(N/k).

Numerical point that matters: near each pole the subtraction G/(phi - phi0) must use phi0 at the working
precision of the node, and F must be evaluated with extra digits there. With phi0 rounded to the outer
precision the n = 3 value came out 2.79694 instead of 2.76766 (the k = 2 pole of 3S -> 2P; for 2S the
only pole has zero residue, which is why n = 1, 2 were right before the fix).

Usage: python3 bethe_log_so42_probe.py N [dps]   (prints one line; --all runs n = 1..8 and writes JSON)."""
import json, os, sys, time
import mpmath as mp
from mpmath import mpf as M

CODATA_T5 = {1: "2.984128556", 2: "2.811769893", 3: "2.767663612", 4: "2.749811840",
             5: "2.740823727", 6: "2.735664207", 7: "2.732429129", 8: "2.730267261"}


def polymul(a, b, K):
    c = [M(0)] * (K + 1)
    for i, x in enumerate(a):
        if i > K: break
        for j, y in enumerate(b):
            if i + j > K: break
            c[i + j] += x * y
    return c


def series_Q(N, phi, K):
    """Coefficients R_k of Q = (1-x)^2/(4x) M in x = e^{-s}, k = 0..K."""
    C = mp.cosh(phi); S = mp.sinh(phi); T = (C - 1) / (C + 1)
    cj = [mp.rf(1 - N, j) * mp.rf(-N, j) / mp.factorial(j)**2 for j in range(N)]
    geo = [mp.binomial(2 * N + n - 1, n) * T**n for n in range(K + 2)]
    Mx = [M(0)] * (K + 2)
    for j, c in enumerate(cj):
        p = [M(0)] * (N - j) + [mp.binomial(2 * j, i) * (-1)**i for i in range(2 * j + 1)]
        p = [x * c * (S * S / 4)**j for x in p]
        t = polymul(p, geo, K + 1)
        Mx = [u + v for u, v in zip(Mx, t + [M(0)] * (K + 2 - len(t)))]
    Mx = [x * (2 / (1 + C))**(2 * N) for x in Mx]
    q = polymul([M(1), M(-2), M(1)], Mx, K + 1)
    return [x / 4 for x in q[1:K + 2]]


def Mfun(N, phi, t):
    C = mp.cosh(phi); S = mp.sinh(phi); z = t * t * S * S / (1 - t * t)
    P = mp.fsum(mp.rf(1 - N, j) * mp.rf(-N, j) / mp.factorial(j)**2 * z**j for j in range(N))
    return (1 - t * t)**N / (1 + t * C)**(2 * N) * P


def F(N, phi, xc=M("0.05")):
    nu = N * mp.exp(-phi); K = N + 40; R = series_Q(N, phi, K)
    def integrand(x):
        t = (1 - x) / (1 + x)
        return x**(-nu - 1) * (t * t / (1 - t * t) * Mfun(N, phi, t) - mp.fsum(R[k] * x**k for k in range(N + 1)))
    low = mp.fsum(R[k] * xc**(k - nu) / (k - nu) for k in range(N + 1, K + 1))
    reg = mp.fsum(R[:N + 1]) - nu * (low + mp.quad(integrand, [xc, M("0.3"), 1]))
    poles = mp.fsum(k * R[k] / (nu - k) for k in range(1, N + 1))
    return mp.sinh(phi) * mp.exp(phi) * (reg + poles)


def lnk0(N, D):
    mp.mp.dps = D
    Gs = []
    for k in range(1, N):
        p0 = mp.log(M(N) / k); G = -mp.sinh(p0) * mp.exp(p0) * series_Q(N, p0, N)[k]
        if G != 0: Gs.append((p0, G, k))
    def g(phi):
        near = min([abs(phi - p0) for p0, _, _ in Gs] + [M(1)])
        extra = 0 if near > M("1e-3") else int(-mp.log10(near + mp.mpf(10)**(-3 * D))) + 10
        with mp.workdps(D + extra):
            phi = +phi
            for kk in range(1, N + 1):
                if abs(N * mp.exp(-phi) - kk) < mp.mpf(10)**(-(D + extra - 8)):
                    phi = phi + mp.mpf(10)**(-(D + extra - 10))
            sub = M(0)
            for _, _, k in Gs:
                p0t = mp.log(M(N) / k)
                sub += -mp.sinh(p0t) * mp.exp(p0t) * series_Q(N, p0t, N)[k] / (phi - p0t)
            v = F(N, phi) - 2 * N - sub
        return +v
    Phi = M(40) if D <= 15 else (D + 8) * mp.log(10)   # F - 2N ~ 8 N^2 e^{-phi}: the tail past Phi is below 10^-D
    bps = sorted(set([M(0)] + [p for p, _, _ in Gs] + [M(1), M(3), M(6), M(10), M(20), Phi]))
    I = mp.quad(g, bps) + mp.fsum(G * mp.log((Phi - p0) / p0) for p0, G, _ in Gs)
    return -I / N - 2 * mp.log(N)


if __name__ == "__main__":
    if sys.argv[1] == "--all":
        out = {"scope": "a", "route": "so(4,2) double integral (Maclay eq. 297-302, Alber eq. 25-32)", "dps": 25, "rows": []}
        for N in range(1, 9):
            t0 = time.time(); v = lnk0(N, 25)
            rel = abs(v / M(CODATA_T5[N]) - 1)
            out["rows"].append({"n": N, "lnk0": mp.nstr(v, 20), "codata_table_V": CODATA_T5[N],
                                "rel_dev": mp.nstr(rel, 3), "A2_held": bool(rel < M("1e-8")), "seconds": round(time.time() - t0)})
            print(out["rows"][-1], flush=True)
        out["A2_held_all"] = all(r["A2_held"] for r in out["rows"])
        json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1)
    else:
        N = int(sys.argv[1]); D = int(sys.argv[2]) if len(sys.argv) > 2 else 30
        t0 = time.time(); v = lnk0(N, D)
        print(N, mp.nstr(v, D - 5), "%.0fs" % (time.time() - t0), flush=True)
