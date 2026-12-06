#!/usr/bin/env python3
"""Does a different knot volume mark the shell closures? Preregistered in PREREGISTRATION.md.

Nothing wired. No measured value enters. Counts are exact integers; volumes are SnapPy
high-precision numbers carried into mpmath; the rebound and medians are mpf.
"""
from __future__ import annotations
from qou_substrate.constants import M_E_MEV_STR  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.precision import set_compute_dps  # noqa: E402

import json
import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))

import mpmath as mp  # noqa: E402
import snappy  # noqa: E402,F401
import spherogram as sp  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from qou_substrate.constants import M_P_MEV_STR  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import tetrahedral_3d_simplicial_binding as TB  # noqa: E402

set_compute_dps(50)
CLOSURES = [4, 10, 14, 20, 25, 35, 41, 63]          # C' of the erratum (n = A/4)
W = list(range(2, 64))
TOP = 12


def counts():
    ev = TB.TetrahedralSimplicialEvaluator(Q_MP, mp.mpf(M_E_MEV_STR), mp.mpf(M_P_MEV_STR), max_a=260)
    T, T2 = {}, {}
    for n in range(1, 65):
        A, Z = 4 * n, 2 * n
        comp = ev.complex_for_a(A)
        p_pref, n_pref = comp["p_pref"], comp["n_pref"]
        is_p = [False] * A
        for idx in (p_pref[:Z] if Z <= len(p_pref) else p_pref):
            is_p[idx] = True
        if Z > len(p_pref):
            for idx in n_pref[: Z - len(p_pref)]:
                is_p[idx] = True
        T[n] = comp["T"]
        T2[n] = sum(1 for (i, j, k, m, _c) in comp["tet_caps"]
                    if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    return T, T2


_cache = {}


def knot(k):
    """(volume as mpf, components, hyperbolic?) of the closure of the length-k prefix."""
    if k in _cache:
        return _cache[k]
    if k <= 2:
        out = (mp.mpf(0), 1, False)
    else:
        word = [1 if i % 2 == 0 else -2 for i in range(k)]
        L = sp.Link(braid_closure=word)
        M = L.exterior()
        hyp = M.solution_type() == "all tetrahedra positively oriented"
        v = mp.mpf(str(M.high_precision().volume())) if hyp else mp.mpf(0)
        out = (v, len(L.link_components), hyp)
    _cache[k] = out
    return out


def median(xs):
    s = sorted(xs)
    m = len(s)
    return s[m // 2] if m % 2 else (s[m // 2 - 1] + s[m // 2]) / 2


def zscores(seq):
    """seq: dict n -> value for n = 1..64. Returns z over W."""
    R = {n: 2 * seq[n] - seq[n - 1] - seq[n + 1] for n in range(2, 64)}
    z = {}
    for n in W:
        win = [R[m] for m in range(n - 3, n + 4) if m in R]
        z[n] = R[n] - median(win)
    return z


def top(z):
    return set(sorted(W, key=lambda n: -z[n])[:TOP])


def main():
    T, T2 = counts()
    maps = {"M1_T_minus_1": {n: T[n] - 1 for n in T},
            "M2_T2_minus_1": {n: T2[n] - 1 for n in T2},
            "M3_n": {n: n for n in T}}
    out = {"closures": CLOSURES, "T_at_closures": {n: T[n] for n in CLOSURES},
           "T2_at_closures": {n: T2[n] for n in CLOSURES}, "trials": {}}
    for name, kmap in maps.items():
        vol = {n: knot(kmap[n])[0] for n in kmap}
        comps = {n: knot(kmap[n])[1] for n in kmap}
        z = zscores(vol)
        tp = top(z)
        inn = [n for n in CLOSURES if n in tp]
        chg = {n: (comps[n - 1] != comps[n] or comps[n] != comps[n + 1]) for n in range(2, 64)}
        clos_all = all(chg[n] for n in CLOSURES)
        frac = mp.mpf(sum(chg[n] for n in W)) / len(W)
        out["trials"][name] = dict(
            k_at_closures={n: kmap[n] for n in CLOSURES},
            volume_at_closures={n: mp.nstr(vol[n], 12) for n in CLOSURES},
            comps_at_closures={n: comps[n] for n in CLOSURES},
            nonhyperbolic_at_closures=[n for n in CLOSURES if not knot(kmap[n])[2]],
            V_closures_in_top12=inn, V_pass=len(inn) >= 5,
            L_changes_at_closures={n: chg[n] for n in CLOSURES}, L_change_fraction_W=mp.nstr(frac, 4),
            L_pass=bool(clos_all and frac < mp.mpf("0.8")))
    ctl = {}
    for name, seq in (("T", T), ("T2", T2)):
        z = zscores({n: mp.mpf(v) for n, v in seq.items()})
        tp = top(z)
        ctl[name] = dict(closures_in_top12=[n for n in CLOSURES if n in tp])
    out["control"] = ctl
    out["predictions"] = dict(
        P1=all(not t["V_pass"] for t in out["trials"].values()),
        P2=all(not t["L_pass"] for t in out["trials"].values()),
        P3=all(len(c["closures_in_top12"]) < 5 for c in ctl.values()))
    return out


def fmt(o):
    if isinstance(o, dict):
        return {str(k): fmt(v) for k, v in o.items()}
    if isinstance(o, (list, tuple, set)):
        return [fmt(v) for v in o]
    return str(o) if isinstance(o, mp.mpf) else o


if __name__ == "__main__":
    o = fmt(main())
    print(json.dumps(o, indent=1, default=_mpf_strict_json_default))
    w = WitnessBuilder("shell-knot-volume", engine="mpmath")
    w.set_description("Does the fold-chain knot volume mark the shell closures? 6 preregistered trials; nothing wired.")
    w.add_data("result", o)
    for k, v in o["predictions"].items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md")
    from qou_substrate.constants import Q_50_DIGIT_STR
    w.save(extra={"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
