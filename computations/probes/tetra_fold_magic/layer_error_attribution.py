"""Attribute the binding-error change radial -> layers, nucleus by nucleus, and test two no-fit fixes.

Preregistration: docs/audits/2026-12-04-layer-fold-error-attribution-PREREGISTRATION.md.
Diagnostic; AME2020 is a comparison only.
"""
from __future__ import annotations

import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")]
import mpmath as mp  # noqa: E402

mp.mp.dps = 70  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

T0 = time.time()
LAYERS = [0, 4, 16, 40, 80, 140, 224, 336, 480]
MAGIC = {2, 8, 20, 28, 50, 82, 126}


def ordering(variant: str, max_a: int = 430):
    """radial / layers (production) / F1 layer then distance / F2 layer then Cook cylinder desc."""
    if variant in ("radial", "layers"):
        return T.build_fcc_shell_ordering(max_a, layers=(variant == "layers"))
    rad = 9
    shells = {}
    for x in range(-rad, rad + 2):
        for y in range(-rad, rad + 2):
            for z in range(-rad, rad + 2):
                if (x + y + z) % 2 == 0:
                    L = abs(2 * x - 1) + abs(2 * y - 1) + abs(2 * z - 1)
                    shells.setdefault(L, []).append((x, y, z))
    ordered, placed = [], set()

    def nn(pt):
        return sum(1 for v in T_NB if (pt[0] + v[0], pt[1] + v[1], pt[2] + v[2]) in placed)

    def d2(pt):
        return (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2

    def cyl(pt):
        return abs(2 * pt[0] - 1) + abs(2 * pt[1] - 1)

    for L in sorted(shells):
        rem = shells[L][:]
        while rem and len(ordered) < max_a:
            if variant == "F1":
                rem.sort(key=lambda p: (d2(p), -nn(p), p))
            else:  # F2
                rem.sort(key=lambda p: (-cyl(p), -nn(p), d2(p), p))
            best = rem.pop(0)
            ordered.append(best)
            placed.add(best)
        if len(ordered) >= max_a:
            break
    return ordered


T_NB = [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1),
        (-1, 0, 1), (-1, 0, -1), (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)]


def terms(ev, Z, N):
    """Same split as binding_error_anatomy_probe.terms (production code path)."""
    A = Z + N
    comp = ev.complex_for_a(A)
    p_pref, n_pref = comp["p_pref"], comp["n_pref"]
    is_p = [False] * A
    if Z <= len(p_pref):
        for i in p_pref[:Z]:
            is_p[i] = True
    else:
        for i in p_pref:
            is_p[i] = True
        for i in n_pref[: Z - len(p_pref)]:
            is_p[i] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    pn = mp.fsum(c for u, v, c in comp["edge_caps"] if is_p[u] != is_p[v])
    E = b_like * comp["sum_all_ce"] + (ev.b_pair_mev - b_like) * pn
    F = ev.b_pair_mev * ev.rho_q1 * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    Tt = ev.b_pair_mev * ev.rho_q1 ** 2 * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    H = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                             if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    r = ev.evaluate(Z, N)
    assert abs((E + F + Tt + H) - r["b_strong_MeV"]) < mp.mpf(10) ** -30
    return {"E": E, "F": F, "T": Tt, "H": H, "edges": len(comp["edge_caps"]),
            "B": r["b_strong_MeV"] - mp.mpf(coulomb_energy_mev(Z, A, cell="one"))}


def fill(A):
    for k in range(len(LAYERS) - 1):
        if LAYERS[k] <= A < LAYERS[k + 1]:
            return mp.mpf(A - LAYERS[k]) / (LAYERS[k + 1] - LAYERS[k])
    return None


def mean(xs):
    return mp.fsum(xs) / len(xs) if xs else None


if __name__ == "__main__":
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    rows = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["binding_energy_total_keV"])) / 1000) for e in ame
            if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None and int(e["A"]) <= 420 and int(e["Z"]) >= 1 and int(e["N"]) >= 1]
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
    mp_pred = mp.mpf(mt["data"]["summary"]["m_p_pred_MeV"])
    res = {}
    for var in ("radial", "layers", "F1", "F2"):
        ev = T.TetrahedralSimplicialEvaluator(q_at(60), mp.mpf(str(M_E_MEV)), mp_pred, max_a=8)
        ev._fcc_pts = ordering(var)
        ev._comp_cache.clear()
        ev._zn_cache.clear()
        res[var] = {(Z, N): terms(ev, Z, N) for Z, N, _ in rows}
        errs = [abs(res[var][(Z, N)]["B"] - B) / B for Z, N, B in rows]
        print(f"[{time.time()-T0:6.1f}s] {var}: mean abs err {mp.nstr(100*mean(errs),5)} %", flush=True)

    out = {"mean_abs_err_pct": {}, "split": {}}
    for var in res:
        out["mean_abs_err_pct"][var] = mp.nstr(100 * mean([abs(res[var][(Z, N)]["B"] - B) / B for Z, N, B in rows]), 5)

    # attribution radial -> layers: delta |err| per nucleus (positive = worse), and per term delta B / B
    def d_abs(Z, N, B, a="radial", b="layers"):
        return (abs(res[b][(Z, N)]["B"] - B) - abs(res[a][(Z, N)]["B"] - B)) / B

    def d_term(Z, N, B, t, a="radial", b="layers"):
        return (res[b][(Z, N)][t] - res[a][(Z, N)][t]) / B

    groups = {
        "A2-16": lambda Z, N: Z + N <= 16, "A17-56": lambda Z, N: 17 <= Z + N <= 56,
        "A57-150": lambda Z, N: 57 <= Z + N <= 150, "A151-420": lambda Z, N: Z + N >= 151,
        "fill=0 (closed layer)": lambda Z, N: fill(Z + N) == 0,
        "fill 0-0.2": lambda Z, N: 0 < fill(Z + N) <= mp.mpf("0.2"),
        "fill 0.2-0.8": lambda Z, N: mp.mpf("0.2") < fill(Z + N) < mp.mpf("0.8"),
        "fill 0.8-1": lambda Z, N: fill(Z + N) >= mp.mpf("0.8"),
        "|N-Z|<=4": lambda Z, N: abs(N - Z) <= 4, "|N-Z| 5-20": lambda Z, N: 5 <= abs(N - Z) <= 20,
        "|N-Z|>20": lambda Z, N: abs(N - Z) > 20,
        "magic Z or N": lambda Z, N: Z in MAGIC or N in MAGIC,
    }
    for g, sel in groups.items():
        sub = [(Z, N, B) for Z, N, B in rows if sel(Z, N)]
        if not sub:
            continue
        row = {"n": len(sub), "d_abs_err_pct": mp.nstr(100 * mean([d_abs(*r) for r in sub]), 4)}
        for t in ("E", "F", "T", "H"):
            row[f"dB_{t}_pct"] = mp.nstr(100 * mean([d_term(*r, t) for r in sub]), 4)
        row["d_edges_per_A"] = mp.nstr(mean([mp.mpf(res["layers"][(Z, N)]["edges"] - res["radial"][(Z, N)]["edges"]) / (Z + N) for Z, N, _ in sub]), 4)
        for v in ("F1", "F2"):
            row[f"{v}_vs_radial_d_abs_err_pct"] = mp.nstr(100 * mean([d_abs(*r, b=v) for r in sub]), 4)
        out["split"][g] = row
        print(g, row, flush=True)

    # contact deficit by A: edges per nucleon for each ordering at sample A
    sampleA = [20, 28, 32, 40, 50, 60, 80, 100, 120, 140, 180, 208, 224, 260]
    ec = {}
    for var in res:
        ev = T.TetrahedralSimplicialEvaluator(q_at(60), mp.mpf(str(M_E_MEV)), mp_pred, max_a=8)
        ev._fcc_pts = ordering(var)
        ev._comp_cache.clear()
        ec[var] = {A: len(ev.complex_for_a(A)["edge_caps"]) for A in sampleA}
    out["edges_by_A"] = ec
    print("edges by A", ec, flush=True)

    # shell gaps for F1, F2 (S2n drop at magic N, mean over chains)
    B_ame = {(Z, N): b for Z, N, b in rows}
    gaps = {}
    for var in res:
        P = {k: v["B"] for k, v in res[var].items()}
        g = {}
        for Nm in (8, 20, 28, 50, 82, 126):
            m = []
            for Z in range(1, 120):
                ks = [(Z, Nm - 2), (Z, Nm), (Z, Nm + 2)]
                if all(k in P for k in ks):
                    m.append(2 * P[ks[1]] - P[ks[0]] - P[ks[2]])
            g[str(Nm)] = mp.nstr(mean(m), 4) if m else None
        gaps[var] = g
    am = {}
    for Nm in (8, 20, 28, 50, 82, 126):
        m = [2 * B_ame[(Z, Nm)] - B_ame[(Z, Nm - 2)] - B_ame[(Z, Nm + 2)] for Z in range(1, 120)
             if all(k in B_ame for k in [(Z, Nm - 2), (Z, Nm), (Z, Nm + 2)])]
        am[str(Nm)] = mp.nstr(mean(m), 4)
    gaps["AME"] = am
    out["S2n_drop_at_magic_N"] = gaps
    print("gaps", gaps, flush=True)
    print("errors", out["mean_abs_err_pct"], flush=True)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {
        "schema": "witness/v1", "q0Anchor": "proton",
        "description": "Attribution of the radial->layers binding-error change and two no-fit within-layer orderings (F1 compact, F2 Cook cylinder); AME comparison only.",
        "preregistration": "docs/audits/2026-12-04-layer-fold-error-attribution-PREREGISTRATION.md",
        "data": out,
    }
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine=None, q0_anchor="proton")
    atomic_write_json(os.path.join(HERE, "layer-error-attribution.witness.json"), _payload)
