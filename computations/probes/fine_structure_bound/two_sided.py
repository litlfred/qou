# Two-sided check around the dressed one-loop value X_nu (bean qou-afb6, PR 21622).
# Exact 3x3 grid of check.py: 9 sites, 4 plaquettes, one spinless strand, Gaussian photon (C = 1 on
# plaquette fluxes). Soup weights c(J) and loop weights w(J) are the Fourier coefficients of 1/det and
# -log det, taken on a K^4 grid of fluxes; all arithmetic is mpmath at mp.dps = 30 (no float64).
#   P      exact response  = E_c[a^2]
#   X_nu   dressed one loop = sum_i w_i a_i^2 rho_i,  rho_i = <cos l_i>_nu    (ChargedLoopTwoSided.dressed_ceiling)
#   lo_r   from X_nu <= P + r sqrt(P), r^2 = E_c[G^2]                          (screening_lower, sqrt_lower)
#   lo_R   same with r replaced by R_nu = sum |w a| e^{tQ/2} sqrt((rho(2J) - e^{-2tQ})/2)
# Sums run over the box |J_k| <= B; the script prints the weight outside the box (truncation) and
# checks the inequalities with that as tolerance. Sanity check of the Lean statements; writes no witness.
import itertools, sys, time
import numpy as np
import mpmath as mp
mp.mp.dps = 30
n, Np, K, B = 3, 4, 16, 2
idx = lambda x, y: x * n + y
edges = []
for x in range(n):
    for y in range(n):
        if y + 1 < n: edges.append((idx(x, y), idx(x, y + 1), (0, 0, 0, 0)))
        if x + 1 < n:
            v = [0] * Np
            for yy in range(y): v[x * (n - 1) + yy] = 1
            edges.append((idx(x, y), idx(x + 1, y), tuple(v)))
grid = [mp.mpf(2) * mp.pi * k / K for k in range(K)]
freq = [k if k < K // 2 else k - K for k in range(K)]
E = np.array([[mp.expj(-mp.mpf(2) * mp.pi * j * k / K) for k in range(K)] for j in range(K)], dtype=object)

def coeffs(delta):
    f1 = np.empty((K,) * Np, dtype=object); f2 = np.empty((K,) * Np, dtype=object)
    for ks in itertools.product(range(K), repeat=Np):
        F = [grid[k] for k in ks]
        M = mp.matrix(9, 9)
        for i in range(9): M[i, i] = delta
        for a, b, v in edges:
            ph = mp.expj(sum(F[p] * v[p] for p in range(Np)))
            M[a, b] -= ph; M[b, a] -= mp.conj(ph)
        d = mp.re(mp.det(M))
        f1[ks] = 1 / d; f2[ks] = -mp.log(d)
    out = []
    for f in (f1, f2):
        g = f
        for ax in range(Np):
            g = np.moveaxis(np.tensordot(E, g, axes=([1], [ax])), 0, ax)
        out.append({tuple(freq[k] for k in ks): mp.re(g[ks]) / K ** Np for ks in itertools.product(range(K), repeat=Np)})
    return out

box = [J for J in itertools.product(range(-B, B + 1), repeat=Np)]
Qf = lambda J: sum(j * j for j in J)
dot = lambda J, L: sum(a * b for a, b in zip(J, L))
ok_all = True
for delta in (mp.mpf("4.2"), mp.mpf(5)):
    t0 = time.time()
    c, w = coeffs(delta)
    print(f"delta {delta}: coefficients in {time.time() - t0:.0f}s", flush=True)
    for name, f in (("one plaquette", (1, 0, 0, 0)), ("uniform", (mp.mpf(1) / 2,) * 4)):
        a = {J: dot(J, f) for J in c}
        nz = [J for J in box if Qf(J) > 0]
        tail = sum(abs(w[J]) * a[J] ** 2 for J in c if max(map(abs, J)) > B) / sum(abs(w[J]) * a[J] ** 2 for J in c)
        for t in (mp.mpf("0.01"), mp.mpf("0.1"), mp.mpf("0.5"), mp.mpf(1), mp.mpf(2)):
            e = lambda J: mp.exp(-t * Qf(J) / 2)
            Z = sum(c[L] * e(L) for L in box)
            rho = lambda J: sum(c[L] * e(tuple(x - y for x, y in zip(J, L))) for L in box) / Z
            Pi = sum(c[L] * e(L) * a[L] ** 2 for L in box) / Z
            rh = {J: rho(J) for J in nz}
            X = sum(w[J] * a[J] ** 2 for J in nz)
            Xn = sum(w[J] * a[J] ** 2 * rh[J] for J in nz)
            m = {J: w[J] * e(J) * a[J] for J in nz}
            sh = {}
            def G(L):
                s = 0
                for J in nz:
                    d = dot(L, J)
                    if d not in sh: sh[d] = mp.sinh(t * d)
                    s += m[J] * sh[d]
                return -s
            r = mp.sqrt(sum(c[L] * e(L) * G(L) ** 2 for L in box) / Z)
            R = sum(abs(w[J] * a[J]) * mp.exp(t * Qf(J) / 2)
                    * mp.sqrt(max(rho(tuple(2 * x for x in J)) - mp.exp(-2 * t * Qf(J)), 0) / 2) for J in nz)
            lo = lambda rr: ((mp.sqrt(rr * rr + 4 * Xn) - rr) / 2) ** 2
            tol = 10 * tail * X
            ok = (lo(R) <= Pi + tol and lo(r) <= Pi + tol and Pi <= Xn + tol
                  and all(rh[J] >= e(J) - tol for J in nz))
            ok_all &= ok
            print(f"delta {mp.nstr(delta,2)} {name:13s} t={mp.nstr(t,2):4s} lo_R {mp.nstr(lo(R),6)}  lo_r {mp.nstr(lo(r),6)}"
                  f"  P {mp.nstr(Pi,6)}  X_nu {mp.nstr(Xn,6)}  X {mp.nstr(X,6)}  tail {mp.nstr(tail,2)}  ok={ok}", flush=True)
print("all ok:", ok_all)
sys.exit(0 if ok_all else 1)
