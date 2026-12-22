"""Octet test of the n - p flavour cell as a strong unit (preregistration.md, written first).

Model side (above the comparison boundary): proton pin q0, convention-D tower E0,
flavour cell C = 2 E0 ln q0, Jimbo sl3 braiding on (C^3)^{x3} built numerically in mpmath
at q0 (70 dps), octet weight spaces, Cartan weights q^{H1} and q^{2rho}, and the charge-weighted
Jucys-Murphy sum. No float arithmetic. Measured / lattice numbers enter only in the comparison
block at the end and are never used upstream.

Run:  PYTHONPATH=computations:tools/qou-substrate/python \
        python3 -u computations/probes/np_qbeta_strangle/octet_unit/octet_unit_probe.py
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import atomic_write_json
from pathlib import Path

from mpmath import mp, mpf, log, sqrt, nstr, matrix, eye

import qou_substrate.constants as C

with mp.workdps(max(70, mp.dps)):
    HERE = Path(__file__).resolve().parent
    TOL = mpf(10) ** -55

    q = mpf(C.Q_50_DIGIT_STR)          # proton pin (default anchor)
    me = mpf(C.M_E_MEV_STR)
    h = q - 1 / q
    hbar = 1 - 1 / q
    tower = 1 / (1 - hbar ** 2)
    E0 = me / (q * (q - 1)) * tower
    lnq = log(q)
    cell = 2 * E0 * lnq
    q2 = q + 1 / q

    checks = []
    lines = []


    def check(name, ok):
        checks.append((name, bool(ok)))


    def P(*a):
        s = " ".join(str(x) for x in a)
        print(s)
        lines.append(s)


    def s(x, n=10):
        return nstr(x, n)


    # ------------------------------------------------------------------ Jimbo sl_n braiding
    def jimbo(n, pos=None):
        pos = pos or list(range(n))
        M = matrix(n * n, n * n)
        for i in range(n):
            for j in range(n):
                col = i * n + j
                if i == j:
                    M[col, col] = q
                elif pos[i] < pos[j]:
                    M[j * n + i, col] = mpf(1)
                else:
                    M[j * n + i, col] = mpf(1)
                    M[col, col] = h
        return M


    def kron(A, B):
        ra, ca, rb, cb = A.rows, A.cols, B.rows, B.cols
        K = matrix(ra * rb, ca * cb)
        for i in range(ra):
            for j in range(ca):
                if A[i, j] == 0:
                    continue
                for k in range(rb):
                    for l in range(cb):
                        if B[k, l] != 0:
                            K[i * rb + k, j * cb + l] = A[i, j] * B[k, l]
        return K


    def extract(M, idx):
        E = matrix(len(idx), len(idx))
        for a, i in enumerate(idx):
            for b, j in enumerate(idx):
                E[a, b] = M[i, j]
        return E


    def maxabs(M):
        return max(abs(M[i, j]) for i in range(M.rows) for j in range(M.cols))


    def trace(M):
        return sum(M[i, i] for i in range(M.rows))


    def wsp(n, w):
        out = []
        for t in itertools.product(range(n), repeat=3):
            if tuple(t.count(k) for k in range(n)) == w:
                out.append(t[0] * n * n + t[1] * n + t[2])
        return out


    R3 = jimbo(3)
    s1 = kron(R3, eye(3))
    s2 = kron(eye(3), R3)
    R2 = jimbo(2)
    s1b = kron(R2, eye(2))
    s2b = kron(eye(2), R2)
    ref = {"hi": (extract(s1b, wsp(2, (2, 1))), extract(s2b, wsp(2, (2, 1)))),
           "lo": (extract(s1b, wsp(2, (1, 2))), extract(s2b, wsp(2, (1, 2))))}

    PAIRS = [("N", (2, 1, 0), (1, 2, 0), 1),       # (name, I3-high, I3-low, flipped strands)
             ("Sigma", (2, 0, 1), (0, 2, 1), 2),
             ("Xi", (1, 0, 2), (0, 1, 2), 1)]

    V3 = (s1 * s2 ** -1) ** 3
    model = {}

    P("== model side ==")
    P(f"q0 (proton) = {s(q, 30)}")
    P(f"E0 (tower)  = {s(E0, 25)} MeV ;  cell C = 2 E0 ln q0 = {s(cell, 25)} MeV ; [2]_q = {s(q2, 25)}")

    trs = {}
    for name, hi, lo, flips in PAIRS:
        A1, A2 = extract(s1, wsp(3, hi)), extract(s2, wsp(3, hi))
        B1, B2 = extract(s1, wsp(3, lo)), extract(s2, wsp(3, lo))
        # corpus statement: the member whose odd flavour has the larger index carries the
        # proton-type (2,1) matrices, the other the neutron-type (1,2) ones
        def typ(w):
            a = [k for k in range(3) if w[k] == 2][0]
            b = [k for k in range(3) if w[k] == 1][0]
            return "hi" if b > a else "lo"
        th_, tl_ = typ(hi), typ(lo)
        d = max(maxabs(A1 - ref[th_][0]), maxabs(A2 - ref[th_][1]),
                maxabs(B1 - ref[tl_][0]), maxabs(B2 - ref[tl_][1]))
        check(f"{name}: weight-space braid matrices = sl2 nucleon matrices ({th_}-type, {tl_}-type)", d < TOL)
        th, tl = trace(extract(V3, wsp(3, hi))), trace(extract(V3, wsp(3, lo)))
        check(f"{name}: tr V^3 equal on both members (plain trace splits nothing)", abs(th - tl) < TOL)
        trs[name] = th
        # Cartan weights on the low and high members
        Kiso = lambda w: q ** (w[0] - w[1])                      # q^{H1}, s isospin-blind
        Krho = lambda w: q ** (2 * w[0] - 2 * w[2])              # q^{2rho} = diag(q^2, 1, q^-2)
        model[name] = dict(
            flips=flips,
            dK_iso=Kiso(lo) - Kiso(hi),
            dK_rho=Krho(lo) - Krho(hi),
            dlogK_iso=log(Kiso(lo)) - log(Kiso(hi)),
        )
    check("tr V^3 identical across N, Sigma, Xi", abs(trs["N"] - trs["Sigma"]) < TOL and abs(trs["N"] - trs["Xi"]) < TOL)
    check("tr V^3 closed form -q^6+3q^4-3q^2+5-3q^-2+3q^-4-q^-6",
          abs(trs["N"] - (-q**6 + 3*q**4 - 3*q**2 + 5 - 3*q**-2 + 3*q**-4 - q**-6)) < TOL)

    # Charge-weighted Jucys-Murphy sum (murphy_octet_probe / IsospinMurphyOctetThreeStrand)
    charge = [mpf(2) / 3, mpf(-1) / 3, mpf(-1) / 3]
    basis = list(itertools.product(range(3), repeat=3))
    L = [eye(27), s1 * s1, s2 * s1 * s1 * s2]


    def murphy(w):
        M = matrix(27, 27)
        for k in range(3):
            D = matrix(27, 27)
            for a, t in enumerate(basis):
                D[a, a] = w[t[k]]
            M += D * L[k]
        return M


    MQ = murphy(charge)
    for name, hi, lo, _ in PAIRS:
        model[name]["dMurphyQ"] = trace(extract(MQ, wsp(3, lo))) - trace(extract(MQ, wsp(3, hi)))
    cg = model["Sigma"]["dMurphyQ"] - model["N"]["dMurphyQ"] - model["Xi"]["dMurphyQ"]
    check("Murphy-Q: Coleman-Glashow Sigma - N - Xi = 0 (Lean coleman_glashow_jimbo)", abs(cg) < TOL)

    ratio = {}
    for key, lab in [("flips", "A cell per flipped strand (log Cartan q^H1)"),
                     ("dK_iso", "B linear isospin Cartan q^H1"),
                     ("dK_rho", "C full sl3 weight q^2rho"),
                     ("dMurphyQ", "D charge Jucys-Murphy tr M_Q")]:
        base = mpf(model["N"][key])
        ratio[key] = dict(label=lab, Sigma=mpf(model["Sigma"][key]) / base, Xi=mpf(model["Xi"][key]) / base)
    check("A equals dlogK under q^H1 (flip count = log Cartan)",
          all(abs(model[n]["dlogK_iso"] / model["N"]["dlogK_iso"] - mpf(model[n]["flips"])) < TOL for n in model))
    check("B Sigma/N == [2]_q exactly", abs(ratio["dK_iso"]["Sigma"] - q2) < TOL)
    check("B Xi/N == 1", abs(ratio["dK_iso"]["Xi"] - 1) < TOL)
    check("C Sigma/N == (q^2+1)/q^4", abs(ratio["dK_rho"]["Sigma"] - (q**2 + 1) / q**4) < TOL)
    check("C Xi/N == q^-6", abs(ratio["dK_rho"]["Xi"] - q**-6) < TOL)
    check("cell C == 2 E0 ln q0 recorded 0.88220 MeV", abs(cell - mpf("0.88220")) < mpf("0.00001"))

    P("\nScale-free ratios (model):")
    for k, r in ratio.items():
        P(f"  {r['label']:45s} Sigma/N = {s(r['Sigma'], 15)}   Xi/N = {s(r['Xi'], 15)}")
    P(f"  Murphy-Q implied a2/a1 = (1-Xi/N)/(1+2 Xi/N) = "
      f"{s((1 - ratio['dMurphyQ']['Xi']) / (1 + 2 * ratio['dMurphyQ']['Xi']), 10)}")
    P(f"Signs: dK_iso(N) = {s(model['N']['dK_iso'])} (<0: I3-low member lighter if mass ~ +K), "
      f"tr V^3 = {s(trs['N'])}")

    absolute = {}
    for k in ratio:
        for mult in (1, 2):
            absolute[(k, mult)] = dict(N=mult * cell, Sigma=mult * cell * ratio[k]["Sigma"], Xi=mult * cell * ratio[k]["Xi"])
    P("\nAbsolute strong splittings |model|, MeV (N normalised to the cell):")
    for (k, mult), v in absolute.items():
        P(f"  {k:9s} x{mult}:  N {s(v['N'], 6)}   Sigma {s(v['Sigma'], 6)}   Xi {s(v['Xi'], 6)}")

    # ================================================================== comparison boundary
    P("\n== comparison boundary (physics enters only here) ==")
    LAT = {  # strong parts, MeV; (value, sigma or None)
        "QCDSF2012_SU3": dict(N=(mpf("3.13"), None), Sigma=(mpf("8.10"), None), Xi=(mpf("4.98"), None)),
        "QCDSF2016_Dashen": dict(N=(mpf("3.51"), mpf("0.31")), Sigma=(mpf("9.07"), mpf("0.47")), Xi=(mpf("5.58"), mpf("0.31"))),
        "BMW2015_Sigma": dict(N=(mpf("2.52"), mpf("0.29")), Sigma=(mpf("8.08"), None), Xi=(None, None)),
    }
    EXP_TOTAL = dict(N=mpf("1.29333"), Sigma=(mpf("8.079"), mpf("0.076")), Xi=(mpf("6.85"), mpf("0.21")))
    MBAR = dict(N=mpf("938.919"), Sigma=mpf("1193.15"), Xi=mpf("1318.29"))  # PDG isospin averages, M^2 conversion only

    cmp_ratio = {}
    for sch, d in LAT.items():
        nv, ns = d["N"]
        for b in ("Sigma", "Xi"):
            bv, bs = d[b]
            if bv is None:
                continue
            r = bv / nv
            rs = r * sqrt((bs / bv) ** 2 + (ns / nv) ** 2) if (bs is not None and ns is not None) else None
            r2 = r * MBAR[b] / MBAR["N"]       # M^2-difference ratio
            cmp_ratio[(sch, b)] = dict(M=r, sigma=rs, M2=r2)

    verdict_ratio = {}
    P("Ratios: model vs scheme (M-level; M^2-level ratio in brackets)")
    for k, r in ratio.items():
        verdict_ratio[k] = {}
        for (sch, b), c in cmp_ratio.items():
            m = r[b]
            dev = (m - c["M"]) / c["M"]
            dev2 = (m - c["M2"]) / c["M2"]
            z = (m - c["M"]) / c["sigma"] if c["sigma"] else None
            verdict_ratio[k][f"{sch}:{b}"] = dict(model=m, lattice_M=c["M"], sigma=c["sigma"], dev_M=dev,
                                                  z=z, lattice_M2=c["M2"], dev_M2=dev2)
            zs = f" z={s(z, 4)}" if z is not None else ""
            P(f"  {k:9s} {sch:17s} {b:5s}: model {s(m, 6)} vs {s(c['M'], 5)} ({s(100 * dev, 4)} %{zs}) "
              f"[M^2: {s(c['M2'], 5)}, {s(100 * dev2, 4)} %]")

    P("\nAbsolute Sigma, Xi (strong) vs schemes:")
    verdict_abs = {}
    for (k, mult), v in absolute.items():
        for sch, d in LAT.items():
            for b in ("Sigma", "Xi"):
                bv, bs = d[b]
                if bv is None:
                    continue
                dev = (v[b] - bv) / bv
                z = (v[b] - bv) / bs if bs else None
                verdict_abs[f"{k}:x{mult}:{sch}:{b}"] = dict(model=v[b], lattice=bv, sigma=bs, dev=dev, z=z)
        P(f"  {k:9s} x{mult}: Sigma {s(v['Sigma'], 5)} vs 8.08/8.10/9.07(47): "
          f"{s(100 * (v['Sigma'] - 8 - mpf('0.08')) / mpf('8.08'), 4)} % vs BMW, "
          f"z(QCDSF16)={s((v['Sigma'] - mpf('9.07')) / mpf('0.47'), 4)};  "
          f"Xi {s(v['Xi'], 5)} vs 4.98/5.58(31): z(QCDSF16)={s((v['Xi'] - mpf('5.58')) / mpf('0.31'), 4)}")
    P(f"Totals (report only): Sigma 8.079(76), Xi 6.85(21), N 1.29333; BMW Sigma scheme sets EM(Sigma)=0 so "
      f"strong Sigma = 8.079 there. Required cells for Sigma at BMW: {s(mpf('8.079') / cell, 6)}; "
      f"for N at BMW 2.52: {s(mpf('2.52') / cell, 6)}; for Xi at QCDSF16 5.58: {s(mpf('5.58') / cell, 6)}")

    P("\nChecks:")
    for n_, ok in checks:
        P(f"  [{'PASS' if ok else 'FAIL'}] {n_}")
    P(f"{sum(o for _, o in checks)}/{len(checks)} pass")


    def ser(x):
        if isinstance(x, dict):
            return {str(k): ser(v) for k, v in x.items()}
        if isinstance(x, (list, tuple)):
            return [ser(v) for v in x]
        if x is None or isinstance(x, (str, bool, int)):
            return x
        return nstr(x, 40)


    res = dict(schema="np-qbeta-octet-unit/v1", q0Anchor="proton", q0=ser(q), dps=mp.dps, convention="D",
               E0_tower_MeV=ser(E0), cell_MeV=ser(cell), q_int_2=ser(q2),
               model_ratios=ser(ratio), model_absolute={f"{k}:x{m}": ser(v) for (k, m), v in absolute.items()},
               comparison_ratios=ser(verdict_ratio), comparison_absolute=ser(verdict_abs),
               checks=[dict(name=n_, ok=o) for n_, o in checks])
    atomic_write_json(HERE / "result.json", res, indent=1, ensure_ascii=False)
    (HERE / "octet_unit_probe.out.txt").write_text("\n".join(lines) + "\n")
