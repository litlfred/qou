#!/usr/bin/env python3
"""Isospin term for 14C from the most-bound state of the ruled chain (preregistered).

Reads the per-edge pair-isospin channel logs w_0, w_1 of PR #10965
(edge-isospin-channels.witness.json, 60 dps) and asks what the variational reading
(H-var: the nucleus is the most-bound state at fixed T_z) of the additive edge operator
(H-add: B = E0 * sum_edges (w0 P0 + w1 P1)) gives on the ruled graph, the open chain of A sites.

    B = E0 * sum_edges [(w0 + 3 w1)/4 + (w1 - w0) t_a.t_b]

so the most-bound state maximises (w1 - w0) * <H0>, H0 = sum_{i} t_i.t_{i+1}.

Arithmetic: H0 is built as the exact integer matrix 4*H0 on each S_z sector. numpy/scipy
float64 is used ONLY to seed an eigenvector; every reported eigenvalue is a Ritz value of a
mpmath Lanczos run (full reorthogonalisation) with an mpmath residual bound
|lambda - lambda_true| <= ||H v - lambda v|| (symmetric H, unit v). Comparisons (kappa*) come
from AME via PR #10932 and are never inputs.
"""
from __future__ import annotations

import json
import os
import sys
from itertools import combinations

import mpmath as mp
import numpy as np
import scipy.sparse as sp
import scipy.sparse.linalg as spla

mp.mp.dps = 50
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
EDGE_WITNESS = os.path.join(REPO, "computations/probes/edge_isospin_channels/edge-isospin-channels.witness.json")


def sector_basis(A, k):
    """Bit strings of length A with k up spins (k = T_z + A/2)."""
    states = []
    for ups in combinations(range(A), k):
        s = 0
        for u in ups:
            s |= 1 << u
        states.append(s)
    return states, {s: i for i, s in enumerate(states)}


def chain_edges(A):
    return [(i, i + 1) for i in range(A - 1)]


def int_matrix_4H(A, k, edges):
    """Exact integer entries of 4 * sum_edges t_a.t_b on the sector: list of (row, col, int)."""
    states, index = sector_basis(A, k)
    entries = []
    for r, s in enumerate(states):
        diag = 0
        for a, b in edges:
            ba, bb = (s >> a) & 1, (s >> b) & 1
            if ba == bb:
                diag += 1
            else:
                diag -= 1
                t = s ^ ((1 << a) | (1 << b))
                entries.append((r, index[t], 2))
        entries.append((r, r, diag))
    return len(states), entries


def to_rows(n, entries):
    rows = [[] for _ in range(n)]
    for r, c, v in entries:
        rows[r].append((c, v))
    return rows


def matvec_mp(rows, v):
    return [mp.fsum(val * v[c] for c, val in row) for row in rows]


def dot(u, v):
    return mp.fsum(a * b for a, b in zip(u, v))


def lowest_eig_mp(n, entries, which):
    """Extreme eigenvalue of 4H on the sector: float64 seed, mpmath Lanczos + residual bound.

    which = 'SA' (smallest) or 'LA' (largest). Returns (lambda_of_H0, residual_bound_H0, vector).
    """
    M = sp.coo_matrix(([float(v) for _, _, v in entries],
                       ([r for r, _, _ in entries], [c for _, c, _ in entries])), shape=(n, n)).tocsr()
    if n <= 3:
        w, V = np.linalg.eigh(M.toarray())
        seed = V[:, 0] if which == "SA" else V[:, -1]
    else:
        w, V = spla.eigsh(M, k=1, which=which, tol=1e-14)
        seed = V[:, 0]
    rows = to_rows(n, entries)
    # mpmath Lanczos with full reorthogonalisation, started from the float seed (seed only),
    # restarted from the refined Ritz vector until the residual is below 1e-40.
    v0 = [mp.mpf(repr(float(x))) for x in seed]
    for _ in range(10):
        lam, res, v0 = _lanczos_refine(rows, n, v0, which)
        if res < mp.mpf(10) ** -40:
            break
    return lam / 4, res / 4, v0


def _lanczos_refine(rows, n, v0, which):
    nrm = mp.sqrt(dot(v0, v0))
    Q = [[x / nrm for x in v0]]
    alphas, betas = [], []
    steps = min(n, 14)
    for j in range(steps):
        w_ = matvec_mp(rows, Q[j])
        a = dot(Q[j], w_)
        alphas.append(a)
        w_ = [wi - a * qi for wi, qi in zip(w_, Q[j])]
        if j > 0:
            w_ = [wi - betas[-1] * qi for wi, qi in zip(w_, Q[j - 1])]
        for qk in Q:  # full reorthogonalisation (twice)
            c = dot(qk, w_)
            w_ = [wi - c * qi for wi, qi in zip(w_, qk)]
        for qk in Q:
            c = dot(qk, w_)
            w_ = [wi - c * qi for wi, qi in zip(w_, qk)]
        b = mp.sqrt(dot(w_, w_))
        if j == steps - 1 or b < mp.mpf(10) ** (-(mp.mp.dps - 5)):
            break
        betas.append(b)
        Q.append([x / b for x in w_])
    m = len(alphas)
    Tm = mp.matrix(m, m)
    for i in range(m):
        Tm[i, i] = alphas[i]
        if i + 1 < m:
            Tm[i, i + 1] = Tm[i + 1, i] = betas[i]
    E, U = mp.eigsy(Tm)
    idx = min(range(m), key=lambda i: E[i]) if which == "SA" else max(range(m), key=lambda i: E[i])
    lam = E[idx]
    vec = [mp.fsum(U[i, idx] * Q[i][r] for i in range(m)) for r in range(n)]
    vn = mp.sqrt(dot(vec, vec))
    vec = [x / vn for x in vec]
    Hv = matvec_mp(rows, vec)
    res = mp.sqrt(mp.fsum((h - lam * x) ** 2 for h, x in zip(Hv, vec)))
    return lam, res, vec


def total_T_of(A, k, vec):
    """<S^2> on the vector, exact operator sum_{i,j} t_i.t_j; returns T solving T(T+1) = <S^2>."""
    _, entries = int_matrix_4H(A, k, [(a, b) for a, b in combinations(range(A), 2)])
    n = len(vec)
    rows = to_rows(n, entries)
    s2 = mp.mpf(3) * A / 4 + 2 * dot(vec, matvec_mp(rows, vec)) / 4
    return (-1 + mp.sqrt(1 + 4 * s2)) / 2


def chain_spectrum(A):
    """lambda_min(T) and lambda_max(T) of H0 on the open chain, T = |T_z| sectors."""
    edges = chain_edges(A)
    out = {}
    half = mp.mpf(A) / 2
    for k in range(A // 2, -1, -1) if A % 2 == 0 else range((A + 1) // 2, -1, -1):
        Tz = half - k if k <= A / 2 else k - half
        Tz = abs(mp.mpf(k) - half)
        n, entries = int_matrix_4H(A, k, edges)
        lmin, rmin, vmin = lowest_eig_mp(n, entries, "SA")
        lmax, rmax, vmax = lowest_eig_mp(n, entries, "LA")
        out[str(Tz)] = {
            "dim": n,
            "lambda_min": lmin, "res_min": rmin, "T_of_min": total_T_of(A, k, vmin),
            "lambda_max": lmax, "res_max": rmax, "T_of_max": total_T_of(A, k, vmax),
        }
    return out


def s(x, k=20):
    return mp.nstr(x, k)


def main() -> int:
    W = json.load(open(EDGE_WITNESS))
    E0 = {name: mp.mpf(v) for name, v in W["E0_MeV"].items()}
    kappa_star = mp.mpf(W["comparison_only"]["kappa_star_MeV"])
    letters = {name: (mp.mpf(row["w_0"]), mp.mpf(row["w_1"])) for name, row in W["edge"].items()}
    checks = {}

    print("open chain A = 14, H0 = sum t_i.t_{i+1}; lambda = extreme eigenvalue on each T_z sector")
    spec14 = chain_spectrum(14)
    for Tz, r in spec14.items():
        print(f"  T_z={Tz:>4s} dim={r['dim']:5d}  lambda_min={s(r['lambda_min'])} (res {s(r['res_min'],3)}, "
              f"T={s(r['T_of_min'],12)})  lambda_max={s(r['lambda_max'])} (T={s(r['T_of_max'],12)})")

    tol = mp.mpf(10) ** -30
    # Lieb-Mattis: the lowest state of sector T_z has T = |T_z| and lambda_min(T) increases with T.
    Tz_keys = sorted(spec14, key=lambda t: mp.mpf(t))
    lm = [spec14[t]["lambda_min"] for t in Tz_keys]
    checks["X2a: lowest state of each T_z sector has T = |T_z| (S^2 on the mpmath vector)"] = all(
        abs(spec14[t]["T_of_min"] - mp.mpf(t)) < mp.mpf(10) ** -20 for t in Tz_keys)
    checks["X2b: lambda_min(T) strictly increasing in T (Lieb-Mattis ordering)"] = all(
        lm[i] < lm[i + 1] for i in range(len(lm) - 1))
    checks["residuals of every lambda_min below 1e-30 (Ritz values certified)"] = all(
        spec14[t]["res_min"] < tol for t in Tz_keys)
    # lambda_max = (A-1)/4 is exact: each t.t <= 1/4 with equality on the T = A/2 multiplet;
    # the numerical value is only a cross-check, so a looser 1e-20 tolerance is used below.
    # X1: maximum of H0 in every sector is the ferromagnetic value (A-1)/4 with T = A/2.
    checks["X1: lambda_max = 13/4 with T = 7 in every T_z sector"] = all(
        abs(spec14[t]["lambda_max"] - mp.mpf(13) / 4) < mp.mpf(10) ** -20 and abs(spec14[t]["T_of_max"] - 7) < mp.mpf(10) ** -20
        for t in Tz_keys)

    gap = spec14["1.0"]["lambda_min"] - spec14["0.0"]["lambda_min"]
    print(f"\nchain gap lambda_min(T=1) - lambda_min(T=0) = {s(gap)}  (complete graph: 1)")
    print("rotor check (lambda_min(T) - lambda_min(0)) / (T(T+1)/2): 1 on the complete graph")
    rotor = {}
    for t in Tz_keys[1:]:
        T = mp.mpf(t)
        rotor[t] = (spec14[t]["lambda_min"] - spec14["0.0"]["lambda_min"]) / (T * (T + 1) / 2)
        print(f"  T={t:>4s}  {s(rotor[t],12)}")
    checks["X3: chain tower is not an exact T(T+1) rotor (ratio varies by > 1e-3)"] = (
        max(rotor.values()) - min(rotor.values()) > mp.mpf("1e-3"))

    # Isobar term under (H-add, H-var), per letter.
    print("\n14C (T_z=1) vs 14N (T_z=0) under H-add + H-var; strong dB = B(14N) - B(14C)")
    per_letter = {}
    for name, (w0, w1) in letters.items():
        if w1 > w0:  # most bound = max H0 = ferromagnet, T = 7 in both sectors
            T14C, T14N = 7, 7
            dH = spec14["1.0"]["lambda_max"] - spec14["0.0"]["lambda_max"]
            dB_ruled = E0["ruled_2026_09_05"] * (w1 - w0) * (-dH)
            dB_ord0 = E0["order_zero"] * (w1 - w0) * (-dH)
        else:  # most bound = min H0, T = |T_z|
            T14C, T14N = 1, 0
            dB_ruled = E0["ruled_2026_09_05"] * (w0 - w1) * gap
            dB_ord0 = E0["order_zero"] * (w0 - w1) * gap
        kap = dB_ruled / 2
        per_letter[name] = {
            "w1_gt_w0": bool(w1 > w0), "T_14C": T14C, "T_14N": T14N,
            "dB_strong_14N_minus_14C_MeV_E0_ruled": s(dB_ruled, 30),
            "dB_strong_14N_minus_14C_MeV_E0_order0": s(dB_ord0, 30),
            "kappa_eff_MeV_E0_ruled": s(kap, 30),
            "kappa_eff_over_kappa_star_comparison": s(kap / kappa_star, 12),
            "complete_graph_kappa_MeV_E0_ruled": W["complete_graph_kappa"][name]["kappa_E0_ruled_MeV"],
        }
        print(f"  {name:20s} T(14C)={T14C} T(14N)={T14N}  dB={s(dB_ruled,12)} MeV  "
              f"kappa_eff={s(kap,12)} [/kappa* = {s(kap / kappa_star, 5)}]")
    ruled = per_letter["V(2)^3 [ruled B]"]
    checks["X1: ruled V(2)^3 gives T = 7 for 14C and 14N and strong dB = 0"] = (
        ruled["T_14C"] == 7 and ruled["T_14N"] == 7
        and abs(mp.mpf(ruled["dB_strong_14N_minus_14C_MeV_E0_ruled"])) < mp.mpf(10) ** -20)

    # X4 control: A = 3 chain, mirror pair T_z = +-1/2.
    spec3 = chain_spectrum(3)
    print("\nA = 3 chain control:", {t: (s(r["lambda_min"], 12), s(r["T_of_min"], 6)) for t, r in spec3.items()})
    checks["X4: A=3 lowest state of T_z=1/2 has T=1/2 (mirror pair share it; strong dB = 0)"] = (
        abs(spec3["0.5"]["T_of_min"] - mp.mpf("0.5")) < mp.mpf(10) ** -20)

    print("\nchecks:")
    for k, v in checks.items():
        print(f"  {'PASS' if v else 'FAIL'}  {k}")
    witness = {
        "probe": "isobar_ground_state_chain_probe",
        "q0Anchor": W["q0Anchor"], "q0": W["q0"],
        "hypotheses": {"H-add": "B = E0 sum_edges (w0 P0 + w1 P1) as an operator",
                       "H-var": "nucleus = most-bound state at fixed T_z"},
        "graph": "open chain A=14 (ruled atom word, A-1 bonds)",
        "chain_spectrum_A14": {t: {"dim": r["dim"], "lambda_min": s(r["lambda_min"], 40),
                                   "residual_min": s(r["res_min"], 3), "T_of_min": s(r["T_of_min"], 20),
                                   "lambda_max": s(r["lambda_max"], 40), "T_of_max": s(r["T_of_max"], 20)}
                               for t, r in spec14.items()},
        "chain_gap_T1_minus_T0": s(gap, 40),
        "rotor_ratio": {t: s(v, 20) for t, v in rotor.items()},
        "per_letter": per_letter,
        "checks": checks,
        "comparison_only": {"kappa_star_MeV": W["comparison_only"]["kappa_star_MeV"], "source": "PR #10932"},
        "fitted_parameters": 0,
        "inputs": {"edge_witness": "computations/probes/edge_isospin_channels/edge-isospin-channels.witness.json"},
    }
    with open(os.path.join(HERE, "isobar-ground-state-chain.witness.json"), "w") as f:
        json.dump(witness, f, indent=1)
        f.write("\n")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
