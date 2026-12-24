#!/usr/bin/env python3
"""Exact lambda = 1 (unipotent) part of the weaving Kashaev value (bean qou-pc7n, round 2).

<W(3,m)>_N = U_N(m) + E_N(m), where U_N(m) = sum_j binom(m,j) c_j with
c_j = tr(D N_1^j P_1) (P_1 the spectral projector of M at eigenvalue 1, N_1 = (M-1)P_1) is
the polynomial-in-m part, and E_N(m) = sum_{lam != 1} ... the rest. P_1 is a polynomial in M
with coefficients in Q(zeta_4N), so every c_j lies in Q(zeta_4N) = Q(w).

EXACT reconstruction: for a degree-1 prime p = 1 (mod 4N) compute c_j mod p at every
embedding w -> z^u (u a unit mod 4N), solve the Vandermonde system for the power-basis
coordinates mod p, rationally reconstruct, and confirm against a second prime. The same
is done for a_m = <W(3,m)>_N (m = 2, 4, 5) and for E_N(m) = a_m - U_N(m). Signs of the real
values at each conjugate are then evaluated from the exact rational coordinates at
80 dps (an exact algebraic number evaluated numerically; margins recorded).
"""
from __future__ import annotations
import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import json, sys
from fractions import Fraction
from math import comb, gcd, isqrt
from pathlib import Path
import flint
import mpmath as mp
import jordan_structure_probe as J

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(80, mp.mp.dps))
HERE = Path(__file__).resolve().parent

def ratrec(a, p):
    # rational reconstruction with |num|,den < sqrt(p/2)
    B = isqrt(p // 2)
    r0, r1, s0, s1 = p, a % p, 0, 1
    while r1 > B:
        q = r0 // r1
        r0, r1, s0, s1 = r1, r0 - q * r1, s1, s0 - q * s1
    if s1 == 0 or abs(s1) > B: return None
    return Fraction(r1, s1) if s1 > 0 else Fraction(-r1, -s1)

def data_at(N, p, z):
    d, M, Dg, hab = J.build(N, p, z)
    I = flint.nmod_mat(d, d, [1 if i == j else 0 for i in range(d) for j in range(d)], p)
    cp = M.charpoly(); x = flint.nmod_poly([0, 1], p)
    e = 0; g2 = cp
    while (g2 % (x - 1)).is_zero(): g2 = g2 // (x - 1); e += 1
    g1 = (x - 1) ** e
    _, s1, s2 = g1.xgcd(g2)
    h = (s2 * g2) % cp
    Pm = flint.nmod_mat(d, d, p); Pw = I
    for c in h.coeffs(): Pm = Pm + int(c) * Pw; Pw = Pw * M
    A = M - I; Nl = A * Pm; cj = []; Nj = Pm
    for j in range(e + 1):
        cj.append(J.trD(Nj, Dg, p)); Nj = Nj * Nl
    while len(cj) > 1 and cj[-1] == 0: cj.pop()
    am = {}; Mm = I
    for m in range(1, 6):
        Mm = Mm * M
        if m in (2, 4, 5): am[m] = J.trD(Mm, Dg, p)
    # squarefree non-unit part of the characteristic polynomial, as H(t), t = x + 1/x
    G = cp
    for _ in range(e): G = G // (x - 1)
    Gs = G // G.gcd(G.derivative())
    co = [int(c) for c in Gs.coeffs()]; D = len(co) - 1
    pal = D % 2 == 0 and all(co[i] == co[D - i] for i in range(D + 1))
    H = None
    if pal:
        k = D // 2; t = flint.nmod_poly([0, 1], p)
        C = [flint.nmod_poly([2], p), t]
        for j in range(2, k + 1): C.append(t * C[-1] - C[-2])
        H = flint.nmod_poly([co[k]], p)
        for j in range(1, k + 1): H = H + co[k + j] * C[j]
        lc = int(H.coeffs()[-1]); H = H * pow(lc, p - 2, p)
        H = [int(c) for c in H.coeffs()]
    return cj, am, H

def reconstruct(N, p):
    Q = 4 * N; units = [u for u in range(1, Q) if gcd(u, Q) == 1]; ph = len(units)
    z = J.prim_root_4N(p, N)
    vals = {}
    for u in units:
        cj, am, H = data_at(N, p, pow(z, u, p))
        vals[u] = (cj, am, H)
    L = max(len(v[0]) for v in vals.values())
    V = flint.nmod_mat(ph, ph, [pow(z, u * k, p) for u in units for k in range(ph)], p)
    Vi = V.inv()
    def coords(f):
        b = flint.nmod_mat(ph, 1, [f(u) % p for u in units], p)
        sol = Vi * b
        return [int(sol[k, 0]) for k in range(ph)]
    out = {"c": [coords(lambda u, j=j: vals[u][0][j] if j < len(vals[u][0]) else 0) for j in range(L)],
           "H": [coords(lambda u, i=i: vals[u][2][i]) for i in range(len(vals[units[0]][2]))] if vals[units[0]][2] else None,
           "a": {m: coords(lambda u, m=m: vals[u][1][m]) for m in (2, 4, 5)}}
    return out, units

def main():
    res = {"description": "exact unipotent (lambda=1) part of <W(3,m)>_N in Q(zeta_4N); bean qou-pc7n round 2", "rows": []}
    for N in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
        ps = J.primes_1_mod(4 * N, 2, 4 * 10**18)
        r1, units = reconstruct(N, ps[0]); r2, _ = reconstruct(N, ps[1])
        def rr(v1, v2):
            q = [ratrec(a, ps[0]) for a in v1]
            ok = all(x is not None and (x.numerator - x.denominator * b) % ps[1] == 0 for x, b in zip(q, v2))
            return q, ok
        C = [rr(a, b) for a, b in zip(r1["c"], r2["c"])]
        A = {m: rr(r1["a"][m], r2["a"][m]) for m in (2, 4, 5)}
        def ev(coef, u):
            w = mp.expjpi(mp.mpf(u) / (2 * N))
            return sum(mp.mpf(c.numerator) / c.denominator * w ** k for k, c in enumerate(coef))
        Hc = [rr(a, b) for a, b in zip(r1["H"], r2["H"])] if r1["H"] else None
        row_H = None
        if Hc:
            Hq = [q for q, _ in Hc]
            row_H = {"ok": all(ok for _, ok in Hc), "degree": len(Hq) - 1, "coords": [[str(x) for x in q] for q in Hq]}
            hv = [ev(q, 1) for q in Hq]
            row_H["roots_u1"] = [mp.nstr(r, 15) for r in mp.polyroots(hv[::-1], maxsteps=400, extraprec=400)]
        row = {"N": N, "H_nonunit_trace_poly": row_H, "primes": ps, "reconstruction_ok": all(ok for _, ok in C) and all(ok for _, ok in A.values()),
               "c_coords": [[str(x) for x in q] for q, _ in C], "conjugates": []}
        for u in units:
            if u > 2 * N: continue
            cv = [ev(q, u) for q, _ in C]
            rec = {"u": u, "c_j": [mp.nstr(c.real, 20) + ("" if abs(c.imag) < mp.mpf(10)**-60 else f"+{mp.nstr(c.imag,5)}i") for c in cv]}
            for m in (2, 4, 5):
                a = ev(A[m][0], u); U = sum(comb(m, j) * cv[j] for j in range(len(cv)) if j <= m)
                rec[f"m{m}"] = {"a": mp.nstr(a.real, 20), "U": mp.nstr(U.real, 20), "E": mp.nstr((a - U).real, 20),
                                "imag_max": mp.nstr(max(abs(a.imag), abs(U.imag)), 3)}
            row["conjugates"].append(rec)
        print(json.dumps(row, default=_mpf_strict_json_default), flush=True); res["rows"].append(row)
    res["q0Anchor"] = "independent"
    res["q0AnchorReason"] = "root-of-unity transfer-matrix unit-eigenvalue part; no real substrate q_0"
    atomic_write_json(HERE / f"unit-eigen-part-N{sys.argv[1]}-{sys.argv[2]}.result.json", res, indent=1, ensure_ascii=True)

if __name__ == "__main__":
    main()
