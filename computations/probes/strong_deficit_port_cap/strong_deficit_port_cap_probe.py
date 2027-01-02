"""Strong-part deficit vs the vertex port count P in cap_v = min(1, P/deg(v)) (bean qou-h1e0).

Diagnostic only; production keeps P = 3. Readings P = 3, 4, 6 are preregistered in
PREREGISTRATION.md (P = 4 is NOT blind). Each is scored against AME2020 with the corpus
Coulomb `coulomb_energy.coulomb_energy_mev(Z, A, cell="one")`. No measured value enters the model; AME is
the comparison target only. mpmath throughout.
"""
from __future__ import annotations

import inspect
import json
import os
import sys
import time
from pprint import pformat

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP)
sys.path.insert(0, os.path.join(COMP, "substrate"))
sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp  # noqa: E402

mp.mp.dps = 85
import tetrahedral_3d_simplicial_binding as TB  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

T0 = time.time()
ORIG = TB.precompute_complex_for_a
SRC = inspect.getsource(ORIG)
NEEDLE = "three / mp.mpf(max(1, deg[i]))"
assert SRC.count(NEEDLE) == 1


def patched(P: int):
    ns = dict(TB.__dict__)
    ns["PORTS"] = mp.mpf(P)
    ns["CAP_PORTS"] = P  # the exact cap budget the evaluator's radical ids use
    exec(SRC.replace(NEEDLE, "PORTS / mp.mpf(max(1, deg[i]))"), ns)
    return ns["precompute_complex_for_a"]


def lstsq(cols, y):
    X = mp.matrix([[c[i] for c in cols] for i in range(len(y))])
    Y = mp.matrix(y)
    beta = mp.lu_solve(X.T * X, X.T * Y)
    res = Y - X * beta
    ss = mp.fsum(r ** 2 for r in res)
    ybar = mp.fsum(y) / len(y)
    sst = mp.fsum((v - ybar) ** 2 for v in y)
    return [b for b in beta], 1 - ss / sst


def stats(out, key):
    errs = sorted(abs(o[key] - o["Bame"]) / o["Bame"] for o in out)
    sgn = mp.fsum((o[key] - o["Bame"]) / o["Bame"] for o in out) / len(out)
    return {"n": len(out), "mean_abs": mp.nstr(mp.fsum(errs) / len(errs), 5),
            "median_abs": mp.nstr(errs[len(errs) // 2], 5), "mean_signed": mp.nstr(sgn, 5)}


if __name__ == "__main__":
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
    s = mt["data"]["summary"]
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    rows = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["binding_energy_total_keV"])) / 1000)
            for e in ame if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None]
    from q_parameter import q_at  # noqa: E402
    from codata_constants import M_E_MEV  # noqa: E402
    res = {}
    for P in (3, 4, 6):
        TB.precompute_complex_for_a = patched(P)
        ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=430)
        out = []
        for i, (Z, N, Bame) in enumerate(rows):
            A = Z + N
            st = ev.evaluate(Z, N)["b_strong_MeV"]
            C = mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
            out.append({"Z": Z, "N": N, "A": A, "S": st, "B": st - C, "C": C, "Bame": Bame})
            if i % 500 == 0:
                print(f"[{time.time()-T0:6.1f}s] P={P} {i}/{len(rows)}", flush=True)
        r = {"all": stats(out, "B")}
        for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
            r[f"{lo}-{hi}"] = stats([o for o in out if lo <= o["A"] <= hi], "B")
        # need/strong at A>=40 (bulk ratio still required)
        bulk = [o for o in out if o["A"] >= 40]
        r["bulk_need_over_strong_mean"] = mp.nstr(mp.fsum((o["Bame"] + o["C"]) / o["S"] for o in bulk) / len(bulk), 5)
        # per-nucleon residual d = (Bame - B)/A ; fit const + asym (N-Z)^2/A^2 + A^(-1/3)
        y = [(o["Bame"] - o["B"]) / o["A"] for o in out if o["A"] >= 16]
        sel = [o for o in out if o["A"] >= 16]
        one = [mp.mpf(1)] * len(sel)
        asym = [mp.mpf((o["N"] - o["Z"]) ** 2) / o["A"] ** 2 for o in sel]
        surf = [mp.cbrt(o["A"]) ** -1 for o in sel]
        beta, r2 = lstsq([one, asym, surf], y)
        ybar = mp.fsum(y) / len(y)
        r["residual_per_nucleon_A_ge_16"] = {
            "mean_MeV": mp.nstr(ybar, 5), "rms_MeV": mp.nstr(mp.sqrt(mp.fsum(v ** 2 for v in y) / len(y)), 5),
            "fit_const_asym_surf": [mp.nstr(b, 5) for b in beta], "R2": mp.nstr(r2, 4)}
        pb = [o for o in out if (o["Z"], o["N"]) == (82, 126)][0]
        r["Pb208"] = {"strong": mp.nstr(pb["S"], 6), "C": mp.nstr(pb["C"], 5), "B": mp.nstr(pb["B"], 6), "Bame": mp.nstr(pb["Bame"], 6)}
        res[f"P={P}"] = r
        print(pformat(r), flush=True)
    TB.precompute_complex_for_a = ORIG
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {
        "description": "Strong-part deficit vs vertex port count P (diagnostic; preregistered P=3,4,6; P=4 not blind). Corpus Coulomb. AME2020 comparison only.",
        "exploratory": True, "q0Anchor": "proton", "bean": "qou-h1e0", "results": res, "elapsed_s": round(time.time() - T0, 1),
    }
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine=None, q0_anchor="proton")
    atomic_write_json(os.path.join(HERE, "strong-deficit-port-cap.witness.json"), _payload)
    print("done", round(time.time() - T0, 1))
