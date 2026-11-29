"""Stage 1: exact t-adic (t = q - 1) coefficient matrices of the reading-2 symmetric parts
S_W = G W + (G W)^T on the two-row blocks (9-k,k) of H_9, k = 0..4, for the 243 basis words
V0^a V3^b V6^c B0^m0 B1^m1 (a,b,c in 0..2, m in 1..3).

Basis: Temperley-Lieb link patterns, sigma = q - E, sigma^{-1} = q^{-1} - E, E^2 = (q+q^{-1}) E.
G: meander (standard-module) form, G[a,b] = delta^{loops} or 0, delta = q + q^{-1}.
Everything is an integer polynomial after the positive scalings
  qE =: Ehat,  q*sigma = q^2 - Ehat,  q*sigma^{-1} = 1 - Ehat,  q^k G =: Ghat,
so Stilde = q^{k + 2(a+b+c) + 4(m0+m1)} S.  Polynomials are evaluated exactly at t = 2^BITS
(Kronecker substitution, q = 1 + 2^BITS) in integer matrices and decoded into balanced digits.
No floating point anywhere."""
import sys, pickle, time
from itertools import product
from flint import fmpz_mat, fmpz, fmpq, fmpq_mat
import os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
WORK = os.environ.get('HADIC_WORKDIR', HERE)
from tlpoly import patterns, E_act

BITS = int(sys.argv[1]) if len(sys.argv) > 1 else 512
T = 1 << BITS
QV = 1 + T                     # q at the Kronecker point
N = 9

def Ehat(g, P, qv):
    """matrix of q*E_g on link patterns, column p = image of p, evaluated at q = qv"""
    idx = {p: i for i, p in enumerate(P)}; d = len(P)
    M = fmpz_mat(d, d)
    for j, p in enumerate(P):
        r = E_act(g, p)
        if r is None: continue
        kind, pp = r
        M[idx[pp], j] += (qv * qv + 1) if kind == "d" else qv
    return M

def gram(P, n, qv, k):
    """Ghat = q^k G, G = meander form of the standard module, at q = qv"""
    d = len(P); G = fmpz_mat(d, d)
    for i, a in enumerate(P):
        for j, b in enumerate(P):
            par = list(range(n))
            def f(x):
                while par[x] != x: par[x] = par[par[x]]; x = par[x]
                return x
            deg = [0] * n
            for (u, v) in list(a) + list(b):
                par[f(u)] = f(v); deg[u] += 1; deg[v] += 1
            da = set(range(n)) - {x for e in a for x in e}
            db = set(range(n)) - {x for e in b for x in e}
            comps = {}
            for x in range(n): comps.setdefault(f(x), []).append(x)
            ok = True; loops = 0
            for c in comps.values():
                ends = [x for x in c if deg[x] < 2]
                if not ends: loops += 1; continue
                if len(c) == 1 and deg[c[0]] == 0: continue      # defect in both: through-line
                tops = sum(1 for x in ends if x in da); bots = sum(1 for x in ends if x in db)
                if tops != 1 or bots != 1: ok = False; break
            if ok:
                G[i, j] = qv ** (k - loops) * (qv * qv + 1) ** loops
    return G

def decode(v):
    """balanced base-T digits of integer v (little endian), as a list of Python ints"""
    out = []; v = int(v); half = T >> 1
    while v:
        r = v & (T - 1)
        if r >= half: r -= T
        out.append(r); v = (v - r) >> BITS
    return out

if __name__ == "__main__":
    t0 = time.time(); res = {}
    for k in range(5):
        lam = (9 - k, k) if k else (9,)
        P = patterns(N, k); d = len(P)
        I = fmpz_mat(d, d)
        for i in range(d): I[i, i] = 1
        Eh = [Ehat(g, P, QV) for g in range(N - 1)]
        sig = [I * (QV * QV) - E for E in Eh]          # q*sigma
        sigi = [I - E for E in Eh]                     # q*sigma^{-1}
        Vt = lambda g: sig[g] * sigi[g + 1]            # q^2 V_g
        Gh = gram(P, N, QV, k)
        # sanity at the Kronecker point: G symmetric, E_g self-adjoint
        assert Gh == Gh.transpose()
        for E in Eh: assert E.transpose() * Gh == Gh * E, "E not G-self-adjoint"
        V0, V3, V6 = Vt(0), Vt(3), Vt(6)
        Bd = [Vt(3 * i + 2) * Vt(3 * i + 1) for i in range(2)]
        pw = lambda M, e: (I if e == 0 else (M if e == 1 else M * M) if e < 3 else M * M * M)
        P0 = [pw(V0, a) for a in range(3)]; P3 = [pw(V3, a) for a in range(3)]; P6 = [pw(V6, a) for a in range(3)]
        BB = {m: pw(Bd[0], m[0]) * pw(Bd[1], m[1]) for m in product(range(1, 4), repeat=2)}
        for a, b, c in product(range(3), repeat=3):
            Wp = P0[a] * P3[b] * P6[c]
            for m, Bm in BB.items():
                GW = Gh * (Wp * Bm)
                S = GW + GW.transpose()
                ent = S.entries()
                dig = [decode(e) for e in ent]
                D = max(len(x) for x in dig)
                mats = []
                for j in range(D):
                    M = fmpz_mat(d, d, [x[j] if j < len(x) else 0 for x in dig]); mats.append(M)
                res[(lam, a, b, c) + m] = mats
        print("block", lam, "dim", d, "done", round(time.time() - t0), "s",
              "max t-degree", max(len(res[(lam,) + kk]) for kk in product(range(3), range(3), range(3), range(1, 4), range(1, 4))) - 1,
              flush=True)
    # coefficient-size guard: largest |digit| must be far below T/2
    mx = max(abs(int(x)) for v in res.values() for M in v for x in M.entries())
    print("max |coefficient| bits", mx.bit_length(), "of", BITS - 1)
    pickle.dump({kk: [[int(x) for x in M.entries()] for M in v] for kk, v in res.items()},
                open(f'{WORK}/Sbasis_{BITS}.pkl', 'wb'))
    print("total", round(time.time() - t0), "s")
