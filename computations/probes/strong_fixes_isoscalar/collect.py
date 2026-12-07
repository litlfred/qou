#!/usr/bin/env python3
"""Stage 1: per-nuclide raw counts for the arms of PREREGISTRATION.md. Scope (a); nothing wired.

For each nuclide on the ladder-row set: the row's fixed pieces (rest of production, cells, octahedra,
site-sum Coulomb, Pauli ladder) and the edge and second-neighbour sums split by p-n / like and by share
rule, so every arm is a linear recombination (score.py). mpmath; exact integer counts."""
import importlib.util, json, sys
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
def _load(name, rel):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / rel)
    mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod); return mod
C = _load("gsc", "strong_ground_state_coulomb/probe.py")
L = _load("lpa", "strong_light_pauli/probe.py")
G, P, O, OD, mp = C.G, C.P, C.O, C.OD, C.mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(OD.WORK_DPS)
QUARTER = mp.mpf(1) / 4

def share_f3b(te, oe):
    phi = (te * P.TH_T + oe * P.TH_O) / (2 * mp.pi)
    return P.ZD ** (1 - phi) * QUARTER ** phi

def nn2_counts(a, s):
    """second-neighbour pairs (lattice d2 = 4): all (K1) and octahedron diagonals of complete octahedra (K2)."""
    d2 = C.d2mat(a); iu = np.triu_indices(a, 1); sel = d2[iu] == 4
    ii, jj = iu[0][sel], iu[1][sel]
    k1_pn = int(np.sum(s[ii] != s[jj])); k1_like = int(len(ii)) - k1_pn
    k2_pn = k2_like = 0
    for ids, _c in O.octahedra(a):
        for x, y in ((ids[0], ids[1]), (ids[2], ids[3]), (ids[4], ids[5])):
            assert d2[x, y] == 4
            if s[x] != s[y]: k2_pn += 1
            else: k2_like += 1
    return k1_pn, k1_like, k2_pn, k2_like

def main():
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2: continue
        rows[(int(r["A"]), int(r["Z"]))] = (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
    base = json.loads((HERE.parent / "strong_ground_state_placement" / "binding-by-placement.json").read_text())
    keys = sorted(tuple(map(int, k.split(","))) for k in base)
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"]); m_n = (m_p + mp.mpf(mt["summary"]["m_n_pred_MeV"])) / 2
    eps_fcc = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * OD.ce.HBAR_C_MEV_FM ** 2 / (2 * m_n * (OD.C_FCC * OD.LAM) ** 2)
    ev = P.ev
    out = {"_meta": {"m_p": mp.nstr(m_p, 30), "b_pair": mp.nstr(ev.b_pair_mev, 30), "w_like_prod": mp.nstr(ev.w_like_ratio, 30),
                     "rho": mp.nstr(ev.rho_q1, 30), "w_hinge": mp.nstr(ev.w_hinge, 30), "ZD": mp.nstr(P.ZD, 30), "q": mp.nstr(P.q, 40)}}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        N = A - Z
        bp, ec, bs = rows[(A, Z)]
        s0 = P.strong(Z, N, "S0"); set_compute_dps(OD.WORK_DPS)
        comp = P.prep(A); s = G.pref_placement(A, Z); is_p = [bool(x) for x in s]
        acc = {k: [] for k in ("tf_pn", "tf_like", "cap_pn", "cap_like", "f3b_pn", "f3b_like")}
        deg12_caps = set()
        deg = [0] * A
        for u, v, _c in comp["edge_caps"]: deg[u] += 1; deg[v] += 1
        for c_, (u, v, cap) in zip(comp["cls"], comp["edge_caps"]):
            t = "pn" if is_p[u] != is_p[v] else "like"
            acc["tf_" + t].append(P.share("TF", *c_)); acc["cap_" + t].append(cap); acc["f3b_" + t].append(share_f3b(*c_))
            if deg[u] == 12 and deg[v] == 12: deg12_caps.add(mp.nstr(cap, 20))
        cells = (G.W_F * mp.fsum(c for a_, b_, c_, c in comp["tri_caps"] if (is_p[a_] + is_p[b_] + is_p[c_]) in (1, 2))
                 + G.W_T * mp.fsum(c for a_, b_, c_, d_, c in comp["tet_caps"] if is_p[a_] + is_p[b_] + is_p[c_] + is_p[d_] == 2)
                 + G.W_H * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
        oct_ = O.oct_term(Z, N, "OV-any"); ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        lad = eps_fcc * OD.g_yukawa(A) * (lambda c: mp.mpf(c.numerator) / c.denominator)(L.ladder_coeff(N, Z)); set_compute_dps(OD.WORK_DPS)
        k1p, k1l, k2p, k2l = nn2_counts(A, s)
        rec = {"rest": bp - bs + ec - s0, "cells": cells, "oct": oct_, "ecv": ecv, "lad": lad,
               **{k: mp.fsum(v) for k, v in acc.items()}, "k1_pn": k1p, "k1_like": k1l, "k2_pn": k2p, "k2_like": k2l,
               "deg12_caps": sorted(deg12_caps), "AME": base[f"{A},{Z}"]["AME"]}
        out[f"{A},{Z}"] = {k: (v if isinstance(v, (int, str, list)) else mp.nstr(v, 30)) for k, v in rec.items()}
        if i % 200 == 0: print("progress", i, len(keys), A, Z, flush=True)
    (HERE / "raw-counts.json").write_text(json.dumps(out, indent=0))
    print("wrote raw-counts.json", len(out) - 1)

if __name__ == "__main__":
    main()
