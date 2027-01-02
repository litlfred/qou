#!/usr/bin/env python3
"""Where the isospin (asymmetry) term sits in the bond network: bean qou-o16c, Dec 5 2026.

Diagnostic only. Nothing is wired and no parameter is chosen. AME2020 enters only as the
comparison boundary ("need"). Audit: docs/audits/2026-12-05-isospin-bond-classes.md.
Lean: QOU/Nuclear/IsospinBondClassAsymmetry.lean.

For each of the 1009 measured beta-minus transitions (Q_AME > 10 keV) the strong step
S(daughter) - S(parent) of the production 3D FCC q-tetrahedral evaluator is split by isospin class
(pn edges, mixed faces, 2p2n tetrahedra, 2p2n hinges) and set against

    need = [B_AME(d) - B_AME(p)] + [C(d) - C(p)]          (corpus Coulomb C),

i.e. the strong step the measured masses ask for if the corpus Coulomb step is right.

Three readings of the same bond classes, same weights, same sites:

1. production placement: protons fill the (000),(110) parity sublattices in shell order;
2. exchangeable placement: the expectation over all C(A, Z) proton assignments on the same sites
   (hypergeometric class probabilities; no choice beyond "every assignment equally");
3. production placement plus the Pauli ladder (conj:pauli-ladder-fermi-spacing, Conditional on main).

Each step is regressed on (N - Z - 1)/A; an asymmetry term a (N - Z)^2 / A gives slope 4a.
Also: a local search (best single p<->n swap until none helps) from the production placement,
for A = 16, 24, 40, to see whether production is the most-bound assignment of its own bonds.

Usage: python3 computations/probes/isospin_bond_classes/isospin_bond_class_probe.py [--no-search]
"""
from __future__ import annotations

import json
import sys
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for _i in range(1, k + 1):
        r = r * (n - k + _i) // _i
    return r

from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path.insert(0, str(REPO / "computations"))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
import numpy as np  # noqa: E402  # float64-ok: numpy regression / frozen witness JSON float field
from codata_constants import M_E_MEV  # noqa: E402
from codata_constants import M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from pauli_ladder_conditional import ladder_shift  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM, R0_FM  # noqa: E402

set_compute_dps(30)
MT = REPO / "computations/mass-table-comprehensive.witness.json"
AME = REPO / "computations/data/ame2020.json"
OUT = HERE / "isospin-bond-classes.witness.json"
BANDS = [(2, 16), (17, 56), (57, 150), (151, 300), (2, 300)]

ev = TetrahedralSimplicialEvaluator(q_at(30), mp.mpf(str(M_E_MEV)), mp.mpf(str(M_P_MEV_VALIDATION)), max_a=300)
BP, R, RHO, WH = (float(ev.b_pair_mev), float(ev.w_like_ratio), float(ev.rho_q1), float(ev.w_hinge))  # float64-ok: numpy regression / frozen witness JSON float field
W = {"e": BP * (1 - R), "f": BP * RHO, "t": BP * RHO**2, "h": WH}


def classes(A: int) -> list[tuple[str, tuple, float]]:
    c = ev.complex_for_a(A)
    out = [("e", (u, v), W["e"] * float(ce)) for u, v, ce in c["edge_caps"]]  # float64-ok: numpy regression / frozen witness JSON float field
    out += [("f", (i, j, k), W["f"] * float(cf)) for i, j, k, cf in c["tri_caps"]]  # float64-ok: numpy regression / frozen witness JSON float field
    out += [("t", (i, j, k, m), W["t"] * float(ct)) for i, j, k, m, ct in c["tet_caps"]]  # float64-ok: numpy regression / frozen witness JSON float field
    out += [("h", (t1, t2), W["h"] * float(ch)) for _u, _v, t1, t2, ch in c["hinge_caps"]]  # float64-ok: numpy regression / frozen witness JSON float field
    return out


def on(kind: str, s: tuple, isp: list[bool]) -> bool:
    if kind == "e":
        return isp[s[0]] != isp[s[1]]
    if kind == "f":
        return sum(isp[x] for x in s) in (1, 2)
    if kind == "t":
        return sum(isp[x] for x in s) == 2
    return sum(isp[x] for x in s[0]) == 2 and sum(isp[x] for x in s[1]) == 2


def prod_assign(A: int, Z: int) -> list[bool]:
    c = ev.complex_for_a(A)
    isp = [False] * A
    for idx in (c["p_pref"] + c["n_pref"])[:Z]:
        isp[idx] = True
    return isp


_cls: dict[int, list] = {}


def cls(A: int):
    if A not in _cls:
        _cls[A] = classes(A)
    return _cls[A]


def isospin_part(A: int, Z: int) -> dict[str, float]:
    isp = prod_assign(A, Z)
    out = {"e": 0.0, "f": 0.0, "t": 0.0, "h": 0.0}
    for kind, s, w in cls(A):
        if on(kind, s, isp):
            out[kind] += w
    return out


def hyp(Z: int, A: int, k: int, j: int) -> float:
    return comb(Z, j) * comb(A - Z, k - j) / comb(A, k)


def exchangeable(A: int, Z: int) -> float:
    tot = 0.0
    p_e = hyp(Z, A, 2, 1)
    p_f = hyp(Z, A, 3, 1) + hyp(Z, A, 3, 2)
    p_t = hyp(Z, A, 4, 2)
    for kind, s, w in cls(A):
        if kind == "e":
            tot += w * p_e
        elif kind == "f":
            tot += w * p_f
        elif kind == "t":
            tot += w * p_t
        else:
            sites = set(s[0]) | set(s[1])
            if len(sites) != 6:
                continue
            p = 0.0
            for sh in range(3):  # protons on the shared edge
                k = sh + 2 * (2 - sh)
                if k > 6:
                    continue
                p += comb(2, sh) * comb(2, 2 - sh) ** 2 * comb(Z, k) * comb(A - Z, 6 - k) / comb(A, 6) / comb(6, k)
            tot += w * p
    return tot


def local_search(A: int, Z: int) -> tuple[float, float]:
    cl = cls(A)
    inc: list[list[int]] = [[] for _ in range(A)]
    for idx, (kind, s, _w) in enumerate(cl):
        for x in (set(s[0]) | set(s[1])) if kind == "h" else set(s):
            inc[x].append(idx)
    isp = prod_assign(A, Z)
    e0 = sum(w for kind, s, w in cl if on(kind, s, isp))
    e = e0
    while True:
        best, pair = 1e-9, None
        P = [i for i in range(A) if isp[i]]
        Nn = [i for i in range(A) if not isp[i]]
        for i in P:
            for j in Nn:
                idx = set(inc[i]) | set(inc[j])
                before = sum(cl[k][2] for k in idx if on(cl[k][0], cl[k][1], isp))
                isp[i], isp[j] = False, True
                after = sum(cl[k][2] for k in idx if on(cl[k][0], cl[k][1], isp))
                isp[i], isp[j] = True, False
                if after - before > best:
                    best, pair = after - before, (i, j)
        if pair is None:
            return e0, e
        i, j = pair
        isp[i], isp[j] = False, True
        e += best


def main() -> int:
    rows = json.loads(MT.read_text())["data"]["rows"]
    C = {(int(r["Z"]), int(r["N"])): float(r["E_C_corpus_MeV"]) for r in rows if r.get("E_C_corpus_MeV") is not None}  # float64-ok: numpy regression / frozen witness JSON float field
    ame = json.loads(AME.read_text())["entries"]
    B, Q = {}, {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_total_keV") is not None:
            B[(z, a - z)] = float(e["binding_energy_total_keV"]) / 1000  # float64-ok: numpy regression / frozen witness JSON float field
        if a >= 2 and not e.get("beta_decay_energy_estimated") and e.get("beta_decay_energy_keV") is not None:
            q = float(e["beta_decay_energy_keV"]) / 1000  # float64-ok: numpy regression / frozen witness JSON float field
            if q > 0.01:
                Q[(z, a - z)] = q
    eps_f = float(__import__('json').load(open(__import__('pathlib').Path(__file__).resolve().parents[2] / 'pauli-ladder-conditional.witness.json'))['data']['inputs']['eps_F_MeV'])  # computations/pauli_ladder_conditional.py at the model m_N  # float64-ok: numpy regression / frozen witness JSON float field
    summ = json.loads(MT.read_text())["data"]["summary"]
    free_miss = (float(summ["m_n_pred_MeV"]) - float(summ["m_p_pred_MeV"])) - float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION)  # model minus AME n-p  # float64-ok: numpy regression / frozen witness JSON float field
    T = []
    for (Z, N), qa in sorted(Q.items()):
        A = Z + N
        if A > 300 or (Z, N) not in C or (Z + 1, N - 1) not in C or (Z, N) not in B or (Z + 1, N - 1) not in B:
            continue
        need = (B[(Z + 1, N - 1)] - B[(Z, N)]) + (C[(Z + 1, N - 1)] - C[(Z, N)])
        pp, pd = isospin_part(A, Z), isospin_part(A, Z + 1)
        step = {k: pd[k] - pp[k] for k in pp}
        prod = sum(step.values())
        mix = exchangeable(A, Z + 1) - exchangeable(A, Z)
        pauli = float(ladder_shift(N, Z, mp.mpf(eps_f)) - ladder_shift(N - 1, Z + 1, mp.mpf(eps_f)))  # float64-ok: numpy regression / frozen witness JSON float field
        T.append(dict(Z=Z, N=N, A=A, Q_AME=qa, need=need, prod=prod, mix=mix, pauli=pauli, **{"d" + k: v for k, v in step.items()}))
    x = np.array([(t["N"] - t["Z"] - 1) / t["A"] for t in T])
    readings = {
        "need": [t["need"] for t in T],
        "production": [t["prod"] for t in T],
        "exchangeable": [t["mix"] for t in T],
        "production+pauli": [t["prod"] + t["pauli"] for t in T],
        "exchangeable+pauli": [t["mix"] + t["pauli"] for t in T],
        "pn_edges_only": [t["de"] for t in T],
        "pauli_only": [t["pauli"] for t in T],
    }
    fits = {}
    for k, v in readings.items():
        v = np.array(v)
        s, i = np.polyfit(x, v, 1)
        fits[k] = {"mean": round(float(v.mean()), 3), "slope_vs_(N-Z-1)/A": round(float(s), 2), "intercept": round(float(i), 3),  # float64-ok: numpy regression / frozen witness JSON float field
                   "r": round(float(np.corrcoef(x, v)[0, 1]), 3), "asymmetry_coefficient_a=slope/4": round(float(s) / 4, 2)}  # float64-ok: numpy regression / frozen witness JSON float field
    bands = {}
    for lo, hi in BANDS:
        sel = [t for t in T if lo <= t["A"] <= hi]
        bands[f"A_{lo}_{hi}"] = {"n": len(sel), **{k: round(float(np.mean([t[k] for t in sel])), 3) for k in ("need", "prod", "mix", "pauli", "de", "df", "dt", "dh")}}  # float64-ok: numpy regression / frozen witness JSON float field
    scores = {}
    for k in ("production", "exchangeable", "production+pauli", "exchangeable+pauli"):
        err = np.array([free_miss + st - t["need"] for st, t in zip(readings[k], T)])
        qa = np.array([t["Q_AME"] for t in T])
        scores[k] = {"median_abs_pct": round(float(np.median(np.abs(err) / qa) * 100), 1), "exothermic": int(((qa + err) > 0).sum()), "mean_dQ_MeV": round(float(err.mean()), 3)}  # float64-ok: numpy regression / frozen witness JSON float field
    search = []
    if "--no-search" not in sys.argv:
        for A in (16, 24, 40):
            for Z in range(A // 2 - A // 5, A // 2 + 1):
                e0, e1 = local_search(A, Z)
                search.append({"A": A, "Z": Z, "production": round(e0, 3), "local_optimum": round(e1, 3), "gain": round(e1 - e0, 3)})
    out = {"bean": "qou-o16c", "transitions": len(T), "weights_at_q0": {"b_pair": BP, "like_over_pn": R, "w_edge_pn": W["e"], "w_face": W["f"], "w_tet": W["t"], "w_hinge": W["h"]},
           "free_np_piece_MeV": round(free_miss, 5), "fits": fits, "bands": bands, "qbeta_scores": scores, "local_search": search,
           "note": "diagnostic only; AME2020 is the comparison boundary; nothing fitted or wired"}
    _awj(OUT, q0_stamped(f64_repr_strings(out), "proton"), indent=1, default=_mpf_json_default)
    print(json.dumps({k: out[k] for k in ("transitions", "fits", "qbeta_scores")}, indent=1, default=_mpf_json_default))
    for s in search:
        print(s)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
