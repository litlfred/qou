#!/usr/bin/env python3
"""Exact optimal partitions of the A = 3 positive-sector covering LP (bean qou-sprt).

Preregistered in PREREG.md (this directory) before the first run.

    min t·x   s.t.   G x ≥ u,   x ≥ 0,    G = G₃^{⊗3},  t = TR_M^{⊗3},  u = G x_free

Everything is exact in ℚ at a rational q. A float interior-point solve only
PROPOSES the optimal partition (B, N) of columns and (R, S) of rows; it is
accepted only after an exact strictly complementary pair (x, y) is found and every
sign condition is checked in ℚ. By Goldman–Tucker that pair fixes the optimal
partition, so the comparison of T and ³He is a comparison of certified objects.

Run:  python3 sprt_exact_optimal_partition.py [q ...]     (q as p/r, default PREREG set)
Needs python-flint, numpy, scipy (scipy only proposes; it never decides).
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as F
from itertools import product
from pathlib import Path

import flint
import numpy as np
from scipy.optimize import linprog

HERE = Path(__file__).resolve().parent
NF_BASIS = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NF_NAMES = ["γ", "σ₀", "σ₁", "L₊", "L₋", "e⁻"]
NUCLEI = (("T", "pnn"), ("He3", "ppn"))


# ── H_3(q) over ℚ ───────────────────────────────────────────────────────────
def reduce_nf(terms: dict, h: F) -> dict:
    """Same rewriting as pyhecke.gram._reduce_nf (σ² = hσ + 1, braid to NF), exact."""
    changed = True
    while changed:
        changed = False
        new: dict = {}
        for w, c in terms.items():
            if c == 0:
                continue
            done = False
            for p in range(len(w) - 1):
                if w[p] == w[p + 1]:
                    i, pre, suf = w[p], w[:p], w[p + 2:]
                    new[pre + (i,) + suf] = new.get(pre + (i,) + suf, 0) + c * h
                    new[pre + suf] = new.get(pre + suf, 0) + c
                    done = changed = True
                    break
            if done:
                continue
            for p in range(len(w) - 2):
                a, b, cc = w[p], w[p + 1], w[p + 2]
                if a == cc and abs(a - b) == 1 and (b, a, b) < (a, b, a):
                    nw = w[:p] + (b, a, b) + w[p + 3:]
                    new[nw] = new.get(nw, 0) + c
                    done = changed = True
                    break
            if not done:
                new[w] = new.get(w, 0) + c
        terms = {w: c for w, c in new.items() if c != 0}
    return terms


def h3(q: F):
    h = q - 1 / q
    z = q ** 3 / (q ** 2 + 1)                      # convention D
    tr = [F(1), z, z, z * z, z * z, h * z * z + z]
    G = [[F(0)] * 6 for _ in range(6)]
    for i, j in product(range(6), range(6)):
        nf = reduce_nf({NF_BASIS[i] + NF_BASIS[j]: F(1)}, h)
        G[i][j] = sum(nf.get(b, 0) * tr[k] for k, b in enumerate(NF_BASIS))
    return h, tr, G


def hm(nf, c, d, gen, h):
    """NF × (c·σ_gen + d·1): the table of pyhecke.gram.hm, exact."""
    r = [F(0)] * 6
    if gen == 0:
        tab = [(0, [(1, c), (0, d)]), (1, [(1, c * h), (0, c), (1, d)]), (2, [(3, c), (2, d)]),
               (3, [(3, c * h), (2, c), (3, d)]), (4, [(5, c), (4, d)]), (5, [(5, c * h), (4, c), (5, d)])]
    else:
        tab = [(0, [(2, c), (0, d)]), (1, [(4, c), (1, d)]), (2, [(2, c * h), (0, c), (2, d)]),
               (3, [(5, c), (3, d)]), (4, [(4, c * h), (1, c), (4, d)]), (5, [(5, c * h), (3, c), (5, d)])]
    for si, tg in tab:
        if nf[si]:
            for ti, co in tg:
                r[ti] += nf[si] * co
    return r


def nucleon_nf(kind: str, h: F):
    """The word of positive_sector_operator_selection_probe.nucleon_nf, exact."""
    nf = [F(1)] + [F(0)] * 5
    for _ in range(3):
        nf = hm(nf, 1, 0, 0, h)
        nf = hm(nf, 1, -h, 1, h)
    if kind == "p":
        nf = hm(nf, 1, 0, 0, h); nf = hm(nf, 1, -h / 2, 0, h); nf = hm(nf, 1, -h / 2, 1, h)
    else:
        nf = hm(nf, 1, -h / 2, 0, h); nf = hm(nf, 1, -h / 2, 0, h); nf = hm(nf, 1, -h, 1, h)
    return hm(hm(nf, 1, 0, 0, h), 1, 0, 0, h)


def kron(a, b):
    return [x * y for x in a for y in b]


def kron_mat(A, B):
    n, m = len(A), len(B)
    return [[A[i // m][j // m] * B[i % m][j % m] for j in range(n * m)] for i in range(n * m)]


# ── exact linear algebra helpers (python-flint) ─────────────────────────────
def fq(x: F):
    return flint.fmpq(x.numerator, x.denominator)


def to_F(x) -> F:
    return F(int(x.p), int(x.q))


def project(M, b, x0):
    """Exact point of {x : M x = b} nearest-ish to x0: x0 + Mᵀ w with (M Mᵀ) w = b − M x0.
    M has full row rank after dropping dependent rows (done by the caller via rref)."""
    if not M:
        return list(x0)
    Mm = flint.fmpq_mat([[fq(v) for v in row] for row in M])
    x0m = flint.fmpq_mat([[fq(v)] for v in x0])
    bm = flint.fmpq_mat([[fq(v)] for v in b])
    r = bm - Mm * x0m
    MMt = Mm * Mm.transpose()
    w = MMt.solve(r)
    x = x0m + Mm.transpose() * w
    return [to_F(x[i, 0]) for i in range(len(x0))]


def independent_rows(M, b):
    """Keep a maximal independent subset of rows (exact), checking consistency."""
    if not M:
        return M, b
    Mm = flint.fmpq_mat([[fq(v) for v in row] + [fq(bb)] for row, bb in zip(M, b)])
    # row rank via rref of the transpose: pivot columns of Mᵀ are independent rows of M
    T = flint.fmpq_mat([[fq(M[i][j]) for i in range(len(M))] for j in range(len(M[0]))])
    R, rank = T.rref()
    piv, c = [], 0
    for r in range(rank):
        while R[r, c] == 0:
            c += 1
        piv.append(c)
        c += 1
    aug_rank = Mm.rank()
    if aug_rank != rank:
        raise ArithmeticError("inconsistent equality system")
    return [M[i] for i in piv], [b[i] for i in piv]


def rat(v: float, den: int = 10 ** 12) -> F:
    return F(v).limit_denominator(den)


# ── certificate ─────────────────────────────────────────────────────────────
def certify(G, t, u, tol=1e-7):
    n = len(t)
    Gf = np.array([[float(v) for v in row] for row in G])
    tf = np.array([float(v) for v in t]); uf = np.array([float(v) for v in u])
    r = linprog(tf, A_ub=-Gf, b_ub=-uf, bounds=[(0, None)] * n, method="highs-ipm",  # crossover setting passed to HiGHS verbatim
                options={"run_crossover": "off", "primal_feasibility_tolerance": 1e-10,
                         "dual_feasibility_tolerance": 1e-10, "ipm_optimality_tolerance": 1e-12})
    if r.status != 0:
        return {"ok": False, "why": f"float LP failed: {r.message}"}
    xf = r.x
    yf = -r.ineqlin.marginals                       # y ≥ 0 for Gx ≥ u
    B = [i for i in range(n) if xf[i] > tol]
    N = [i for i in range(n) if i not in set(B)]
    Rw = [j for j in range(n) if yf[j] > tol]
    S = [j for j in range(n) if j not in set(Rw)]
    # primal: x_N = 0, (Gx)_R = u_R ; unknowns x_B
    Meq = [[G[j][i] for i in B] for j in Rw]
    Meq, beq = independent_rows(Meq, [u[j] for j in Rw])
    xB = project(Meq, beq, [rat(xf[i]) for i in B])
    x = [F(0)] * n
    for k, i in enumerate(B):
        x[i] = xB[k]
    Gx = [sum(G[j][i] * x[i] for i in B) for j in range(n)]
    # dual: y_S = 0, (Gy)_B = t_B (G symmetric) ; unknowns y_R
    Deq = [[G[i][j] for j in Rw] for i in B]
    Deq, deq = independent_rows(Deq, [t[i] for i in B])
    yR = project(Deq, deq, [rat(yf[j]) for j in Rw])
    y = [F(0)] * n
    for k, j in enumerate(Rw):
        y[j] = yR[k]
    Gy = [sum(G[i][j] * y[j] for j in Rw) for i in range(n)]
    checks = {
        "x_B > 0": all(x[i] > 0 for i in B),
        "(Gx)_R = u_R": all(Gx[j] == u[j] for j in Rw),
        "(Gx)_S > u_S": all(Gx[j] > u[j] for j in S),
        "y_R > 0": all(y[j] > 0 for j in Rw),
        "(Gy)_B = t_B": all(Gy[i] == t[i] for i in B),
        "(Gy)_N < t_N": all(Gy[i] < t[i] for i in N),
    }
    val_p = sum(t[i] * x[i] for i in B)
    val_d = sum(u[j] * y[j] for j in Rw)
    ok = all(checks.values()) and val_p == val_d
    return {"ok": ok, "checks": checks, "B": B, "N": N, "R": Rw, "S": S,
            "value": val_p, "value_dual": val_d, "float_value": float(r.fun)}


def label(i: int) -> str:
    ds = []
    for _ in range(3):
        ds.append(i % 6); i //= 6
    return "⊗".join(NF_NAMES[j] for j in reversed(ds))


def run(q: F) -> dict:
    h, tr, G3 = h3(q)
    G = kron_mat(kron_mat(G3, G3), G3)
    t = kron(kron(tr, tr), tr)
    nuc = {k: nucleon_nf(k, h) for k in "pn"}
    out = {"q": str(q)}
    for name, seq in NUCLEI:
        xfree = kron(kron(nuc[seq[0]], nuc[seq[1]]), nuc[seq[2]])
        u = [sum(G[j][i] * xfree[i] for i in range(216) if xfree[i]) for j in range(216)]
        c = certify(G, t, u)
        out[name] = c
    T, He = out["T"], out["He3"]
    if not (T["ok"] and He["ok"]):
        out["verdict"] = "UNDECIDED"
    elif T["value"] != He["value"] or T["B"] != He["B"]:
        out["verdict"] = "SEPARATED"
    else:
        out["verdict"] = "NOT SEPARATED"
    return out


def main() -> int:
    qs = [F(a) for a in sys.argv[1:]] or [F(111, 100), F(11099, 10000), F(11100, 10000)]
    report = []
    for q in qs:
        o = run(q)
        print(f"q = {q}  ({float(q):.6f})   verdict: {o['verdict']}")
        for name in ("T", "He3"):
            c = o[name]
            if not c.get("ok"):
                print(f"  {name}: NO CERTIFICATE  {c.get('why') or c.get('checks')}")
                continue
            print(f"  {name}: value {float(c['value']):.12f} (float {c['float_value']:.12f})  "
                  f"|B| {len(c['B'])}  |R| {len(c['R'])}")
        if o["T"].get("ok") and o["He3"].get("ok"):
            bt, bh = set(o["T"]["B"]), set(o["He3"]["B"])
            print(f"  B_T ∩ B_He3 {len(bt & bh)}, only T {len(bt - bh)}, only He3 {len(bh - bt)}; "
                  f"values equal: {o['T']['value'] == o['He3']['value']}")
        report.append({"q": o["q"], "verdict": o["verdict"], **{
            n: ({"value": str(o[n]["value"]), "value_float": float(o[n]["value"]),
                 "B": [label(i) for i in o[n]["B"]], "R": [label(j) for j in o[n]["R"]],
                 "checks": o[n]["checks"]} if o[n].get("ok") else {"certified": False,
                 "detail": str(o[n].get("why") or o[n].get("checks"))}) for n in ("T", "He3")}})
    (HERE / "results.json").write_text(json.dumps(report, indent=1, ensure_ascii=False) + "\n")
    return 0 if all(r["verdict"] != "UNDECIDED" for r in report) else 1


if __name__ == "__main__":
    sys.exit(main())
