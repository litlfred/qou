#!/usr/bin/env python3
"""14C isospin tower on the T3 graph (Moebius ladder C14(1,7), 21 bonds) vs the 13-bond chain.

Preregistration: preregistration.md (P4, P5). Reuses the exact sector Hamiltonian and the
mpmath-refined Lanczos of ../isobar_ground_state_chain/isobar_ground_state_chain_probe.py and the
T3 graph of ../nucleus_bond_valence/nucleus_bond_valence_probe.py. kappa* is a comparison only.
"""
from __future__ import annotations

import importlib.util
import json
import sys
from pathlib import Path

import math
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

HERE = Path(__file__).resolve().parent


def load(name, rel):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / rel)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


iso = load("iso", "isobar_ground_state_chain/isobar_ground_state_chain_probe.py")
nbv = load("nbv", "nucleus_bond_valence/nucleus_bond_valence_probe.py")
set_compute_dps(50)


def _lowest_eig_mp_fast(n, entries, which):
    """Same mathematical algorithm as iso.lowest_eig_mp: float64 seed, restarted Lanczos
    with full reorthogonalisation, and exact 50-dps mpmath Ritz value + certified residual
    bound, using 200-bit (~60-digit) scaled integer arithmetic for the Lanczos inner loop."""
    if n <= 32:
        return iso.lowest_eig_mp(n, entries, which)
    M = iso.sp.coo_matrix(
        ([float(v) for _, _, v in entries],
         ([r for r, _, _ in entries], [c for _, c, _ in entries])),
        shape=(n, n),
    ).tocsr()
    _, V = iso.spla.eigsh(M, k=1, which=which, tol=1e-14)
    seed = V[:, 0]
    rows = iso.to_rows(n, entries)

    BITS = 200
    S = 1 << BITS
    v = [int(mp.nint(mp.mpf(repr(float(x))) * S)) for x in seed]
    nrm = math.isqrt(sum(x * x for x in v))
    v = [(x * S) // nrm for x in v]
    steps = min(n, 14)
    res_tol = S // (10 ** 42)
    b_tol = S // (10 ** 48)

    for _ in range(15):
        Q = [v]
        alphas, betas = [], []
        for j in range(steps):
            qj = Q[j]
            w_ = [sum(val * qj[c] for c, val in row) for row in rows]
            a = sum(wi * qi for wi, qi in zip(w_, qj)) // S
            alphas.append(a)
            w_ = [wi - (a * qi) // S for wi, qi in zip(w_, qj)]
            if j > 0:
                bp = betas[-1]
                qp = Q[j - 1]
                w_ = [wi - (bp * qi) // S for wi, qi in zip(w_, qp)]
            for _reorth in range(2):
                for qk in Q:
                    c = sum(qi * wi for qi, wi in zip(qk, w_)) // S
                    w_ = [wi - (c * qi) // S for wi, qi in zip(w_, qk)]
            b = math.isqrt(sum(wi * wi for wi in w_))
            if j == steps - 1 or b < b_tol:
                break
            betas.append(b)
            Q.append([(x * S) // b for x in w_])
        m = len(alphas)
        Tm = mp.matrix(m, m)
        for i in range(m):
            Tm[i, i] = mp.mpf(alphas[i]) / S
            if i + 1 < m:
                Tm[i, i + 1] = Tm[i + 1, i] = mp.mpf(betas[i]) / S
        E, U = mp.eigsy(Tm)
        idx = min(range(m), key=lambda i: E[i]) if which == "SA" else max(range(m), key=lambda i: E[i])
        u_int = [int(mp.nint(U[i, idx] * S)) for i in range(m)]
        v = [sum(u_int[i] * Q[i][r] for i in range(m)) // S for r in range(n)]
        vn = math.isqrt(sum(x * x for x in v))
        v = [(x * S) // vn for x in v]
        Hv = [sum(val * v[c] for c, val in row) for row in rows]
        lam_int = sum(h * x for h, x in zip(Hv, v)) // S
        res_int = math.isqrt(sum((h - (lam_int * x) // S) ** 2 for h, x in zip(Hv, v)))
        if res_int < res_tol:
            break

    # Final exact 50-dps mpmath Rayleigh quotient and certified residual bound.
    v_mp = [mp.mpf(x) / S for x in v]
    vn_mp = mp.sqrt(iso.dot(v_mp, v_mp))
    v_mp = [x / vn_mp for x in v_mp]
    Hv_mp = iso.matvec_mp(rows, v_mp)
    lam_mp = iso.dot(v_mp, Hv_mp)
    res_mp = mp.sqrt(mp.fsum((h - lam_mp * x) ** 2 for h, x in zip(Hv_mp, v_mp)))
    return lam_mp / 4, res_mp / 4, v_mp


def spectrum(A, edges):
    out = {}
    half = mp.mpf(A) / 2
    for k in range(A // 2, -1, -1):
        Tz = abs(mp.mpf(k) - half)
        n, entries = iso.int_matrix_4H(A, k, edges)
        lmin, rmin, vmin = _lowest_eig_mp_fast(n, entries, "SA")
        out[int(Tz)] = {"lambda_min": lmin, "res": rmin, "T_of_min": iso.total_T_of(A, k, vmin)}
    return out


def bipartite(A, edges):
    col = {0: 0}
    stack = [0]
    adj = {i: [] for i in range(A)}
    for a, b in edges:
        adj[a].append(b)
        adj[b].append(a)
    while stack:
        u = stack.pop()
        for v in adj[u]:
            if v not in col:
                col[v] = 1 - col[u]
                stack.append(v)
            elif col[v] == col[u]:
                return False
    return len(col) == A


def main() -> int:
    A = 14
    t3 = nbv.construct("T3", A)
    chain = nbv.construct("chain", A)
    checks = []
    checks.append(("T3 graph has 3*floor(A/2) = 21 bonds", len(t3) == 21))
    checks.append(("P4 T3 graph is bipartite", bipartite(A, t3)))
    res = {}
    for name, E in (("T3 Moebius ladder", t3), ("chain", chain)):
        sp_ = spectrum(A, E)
        gap = sp_[1]["lambda_min"] - sp_[0]["lambda_min"]
        res[name] = {"edges": len(E), "gap_T1_T0": gap,
                     "T_of_min": {tz: mp.nstr(v["T_of_min"], 8) for tz, v in sp_.items()},
                     "lambda_min": {tz: mp.nstr(v["lambda_min"], 20) for tz, v in sp_.items()},
                     "max_res": max(v["res"] for v in sp_.values())}
        print(name, "gap", mp.nstr(gap, 20), "T of min:", res[name]["T_of_min"], flush=True)
    g = res["T3 Moebius ladder"]["gap_T1_T0"]
    checks.append(("P4 lowest state of every T_z sector has T = |T_z| (T3)",
                   all(abs(mp.mpf(v) - tz) < mp.mpf(10) ** -10 for tz, v in res["T3 Moebius ladder"]["T_of_min"].items())))
    checks.append(("P5 0.4 < gap(T3) < 0.7", mp.mpf("0.4") < g < mp.mpf("0.7")))
    checks.append(("residuals < 1e-30", max(r["max_res"] for r in res.values()) < mp.mpf(10) ** -30))
    # comparison only
    W = json.load(open(iso.EDGE_WITNESS))
    E0 = mp.mpf(W["E0_MeV"]["ruled_2026_09_05"])  # tower E0, as in PR #11063
    kstar = mp.mpf(W["comparison_only"]["kappa_star_MeV"])
    comp = {}
    for name, row in W["edge"].items():
        dw = mp.mpf(row["w_0"]) - mp.mpf(row["w_1"]) if row["w_0"] is not None else None
        if dw is None:
            continue
        comp[name] = {G: {"kappa_eff_MeV": mp.nstr(E0 * dw * res[G]["gap_T1_T0"] / 2, 8) if dw > 0 else "0 (T = A/2)",
                          "over_kappa_star": mp.nstr(E0 * dw * res[G]["gap_T1_T0"] / 2 / kstar, 5) if dw > 0 else "0"}
                      for G in res}
        print("comparison", name, comp[name])
    out = {"A": A, "E0_MeV_used": mp.nstr(E0, 12), "kappa_star_comparison_MeV": mp.nstr(kstar, 8),
           "graphs": {k: {**v, "gap_T1_T0": mp.nstr(v["gap_T1_T0"], 25), "max_res": mp.nstr(v["max_res"], 5)}
                      for k, v in res.items()},
           "comparison_only": comp, "checks": [[n, bool(ok)] for n, ok in checks]}
    atomic_write_json(HERE / "t3-graph-isospin.result.json", out, indent=1)
    for n, ok in checks:
        print(("PASS " if ok else "FAIL ") + n)
    return 0


if __name__ == "__main__":
    sys.exit(main())
