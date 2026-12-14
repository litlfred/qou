#!/usr/bin/env python3
"""Gap 2: closure test of the production shell well at the production depth rule
V0 = E_F + B_pre/A, plus the D13-style heavy RMS on today's table. Preregistered in
PREREGISTRATION.md (committed 6078d72d7 before this file existed).

Well, solver, hbar*omega and closure criterion are those of
computations/probes/spin_orbit_yukawa_edge/spin_orbit_yukawa_edge_probe.py, with the Yukawa
range made a parameter. Units hbar^2/(m lambda_bar_pi^2) = 1, m = m_p^pred. B_pre/A comes from
the production witness (the model's own pre-shell binding). AME2020 enters only G2e, as the
comparison boundary. Finite-difference levels are O(h^2), checked at h = 1/10 and 1/20.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

from mpmath import mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python",
          COMP / "probes" / "shell_coulomb_attribution"):
    sys.path.insert(0, str(p))
from q_parameter import Q_MP as Q0  # noqa: E402
import coulomb_energy as ce  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(30)  # same working precision as the runs recorded in result*.json
MAGIC = [2, 8, 20, 28, 50, 82, 126]
HALF = mp.mpf(1) / 2
LMAX = 12
C_CORPUS = -(Q0 - 1)
REF = {40: (20, 20), 100: (50, 50), 208: (82, 126)}  # doubly magic nucleus at each A


def shape(r, R, mu):
    if r <= R:
        return 1 - (1 + mu * R) * mp.exp(-mu * R) * mp.sinh(mu * r) / (mu * r)
    return HALF * ((mu * R - 1) * mp.exp(mu * (R - r)) + (mu * R + 1) * mp.exp(-mu * (R + r))) / (mu * r)


def radial_levels(A, l, V0, h, mu):
    R = mp.cbrt(mp.mpf(A))
    n = int((R + 6) / h)
    f0 = 1 - (1 + mu * R) * mp.exp(-mu * R)
    M = mp.zeros(n, n)
    for i in range(n):
        r = h * (i + 1)
        M[i, i] = 1 / h ** 2 - V0 * shape(r, R, mu) / f0 + mp.mpf(l * (l + 1)) / (2 * r ** 2)
        if i + 1 < n:
            M[i, i + 1] = M[i + 1, i] = -1 / (2 * h ** 2)
    return [e for e in mp.eigsy(M, eigvals_only=True) if e < 0]


def build(A, C, V0, h, mu):
    hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) / mp.cbrt(mp.mpf(A))
    out = []
    for l in range(LMAX + 1):
        ev = radial_levels(A, l, V0, h, mu)
        if not ev:
            break
        for e in ev:
            for j, d in ([(HALF, 2)] if l == 0 else [(l + HALF, 2 * l + 2), (l - HALF, 2 * l)]):
                ls = (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                out.append((e / hw + C * ls, d))
    out.sort(key=lambda t: t[0])
    return out


def score(lv, cmax=184):
    tot = sum(d for _, d in lv)
    cum, gaps = 0, []
    for i, (e, d) in enumerate(lv[:-1]):
        cum += d
        if cum > cmax:
            break
        gaps.append((lv[i + 1][0] - e, cum))
    cl = sorted(c for _, c in sorted(gaps, key=lambda g: -g[0])[:7])
    return dict(hits=len(set(cl) & set(MAGIC)), closures=cl, bound_states=tot)


def main():
    m_p = mp.mpf(json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())
                 ["data"]["summary"]["m_p_pred_MeV"])
    unit = ce.HBAR_C_MEV_FM ** 2 / (m_p * ce.LAMBDA_BAR_PI_FM ** 2)  # MeV per model unit
    EF = HALF * (9 * mp.pi / 8) ** (mp.mpf(2) / 3)
    rows = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())["data"]["rows"]
    bpa = {(r["Z"], r["N"]): (mp.mpf(r["B_pred_MeV"]) - mp.mpf(r["B_shell_MeV"])) / r["A"]
           for r in rows if r["A"] in REF and r.get("B_shell_MeV") is not None}

    def depth(Z, N):
        return EF + bpa[(Z, N)] / unit

    out = dict(E_F_model_units=mp.nstr(EF, 12), E_F_MeV=mp.nstr(EF * unit, 8), unit_MeV=mp.nstr(unit, 10))
    mu_half, mu_one = mp.mpf(2), mp.mpf(1)
    g2a, g2c, g2d, g2b = {}, {}, {}, {}
    for A, (Z, N) in REF.items():
        V0 = depth(Z, N)
        g2a[A] = dict(ref=f"Z={Z},N={N}", B_pre_per_A_MeV=mp.nstr(bpa[(Z, N)], 8),
                      V0_over_EF=mp.nstr(V0 / EF, 6), V0_MeV=mp.nstr(V0 * unit, 8),
                      h10=score(build(A, C_CORPUS, V0, mp.mpf(1) / 10, mu_half)))
        if A != 208:
            g2a[A]["h20"] = score(build(A, C_CORPUS, V0, mp.mpf(1) / 20, mu_half))
        print("G2a", A, g2a[A], flush=True)
        g2c[A] = score(build(A, C_CORPUS, V0, mp.mpf(1) / 10, mu_one))
        g2d[A] = score(build(A, mp.mpf(0), V0, mp.mpf(1) / 10, mu_half))
        print("G2c", A, g2c[A], "G2d", g2d[A], flush=True)
        per = {}
        for (z, n), b in sorted(bpa.items()):
            if z + n == A:
                s = score(build(A, C_CORPUS, depth(z, n), mp.mpf(1) / 10, mu_half))
                per[f"Z={z}"] = dict(V0_over_EF=mp.nstr(depth(z, n) / EF, 6), hits=s["hits"])
        hv = [v["hits"] for v in per.values()]
        fv = [mp.mpf(v["V0_over_EF"]) for v in per.values()]
        g2b[A] = dict(n_isobars=len(per), V0_over_EF_min=mp.nstr(min(fv), 6), V0_over_EF_max=mp.nstr(max(fv), 6),
                      hits_min=min(hv), hits_max=max(hv), per_isobar=per)
        print("G2b", A, {k: v for k, v in g2b[A].items() if k != "per_isobar"}, flush=True)
    out.update(G2a=g2a, G2b=g2b, G2c_range_lambda_bar_pi=g2c, G2d_C0=g2d)

    # G2e: D13 method on today's production table.
    import shell_coulomb_attribution_probe as P
    shell = {(r["Z"], r["N"]): mp.mpf(r["B_shell_MeV"]) for r in rows if r.get("B_shell_MeV") is not None}
    rows_all = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())["data"]["rows"]
    shell = {(r["Z"], r["N"]): mp.mpf(r["B_shell_MeV"]) for r in rows_all if r.get("B_shell_MeV") is not None}
    data = [r for r in P.load_rows() if r["A"] >= 16 and (r["Z"], r["N"]) in shell]

    def detrend(y):
        X = [P.smooth_basis(r) for r in data]
        c = P.lstsq(X, y)
        return [a - mp.fsum(ci * xi for ci, xi in zip(c, xr)) for a, xr in zip(y, X)]

    with_shell = detrend([r["Bp"] - r["Ba"] for r in data])
    without = detrend([r["Bp"] - shell[(r["Z"], r["N"])] - r["Ba"] for r in data])
    hv_i = [i for i, r in enumerate(data) if r["A"] > 40]
    lt_i = [i for i, r in enumerate(data) if r["A"] <= 40]
    g2e = dict(n=len(data), n_heavy=len(hv_i),
               rms_heavy_without_shell=mp.nstr(P.rms([without[i] for i in hv_i]), 6),
               rms_heavy_with_shell=mp.nstr(P.rms([with_shell[i] for i in hv_i]), 6),
               rms_light_without_shell=mp.nstr(P.rms([without[i] for i in lt_i]), 6),
               rms_light_with_shell=mp.nstr(P.rms([with_shell[i] for i in lt_i]), 6))
    print("G2e", g2e, flush=True)
    out["G2e"] = g2e

    d = lambda k: float(mp.mpf(g2e[k]))  # noqa: E731  float64-ok: comparison of printed values
    out["predictions"] = dict(
        P1=g2a[208]["h10"]["hits"] == 7,
        P2=g2a[40]["h10"]["hits"] <= 4 and g2a[100]["h10"]["hits"] <= 5,
        P3=g2b[208]["hits_min"] >= 6,
        P4=g2c[208]["hits"] < g2a[208]["h10"]["hits"],
        P5=g2d[208]["hits"] <= 4,
        P6=0 < d("rms_heavy_without_shell") - d("rms_heavy_with_shell") < 0.5)
    print("predictions", out["predictions"], flush=True)
    (HERE / "result.json").write_text(json.dumps(out, indent=2, default=str))


if __name__ == "__main__":
    main()
