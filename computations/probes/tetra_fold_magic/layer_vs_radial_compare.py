"""Compare production binding with layer (taxicab) vs radial FCC placement, over the AME2020 measured set.

Diagnostic; AME is a comparison column only. Same pieces as production B_pred:
strong part from TetrahedralSimplicialEvaluator minus corpus Coulomb.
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
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(70)  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

T0 = time.time()
MAGIC = {2, 8, 20, 28, 50, 82, 126}
_COULOMB_CACHE: dict[tuple[int, int], mp.mpf] = {}


def _coulomb_cached(Z: int, A: int) -> mp.mpf:
    key = (Z, A)
    val = _COULOMB_CACHE.get(key)
    if val is None:
        val = mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
        _COULOMB_CACHE[key] = val
    return val


def run(layers: bool, rows, mp_pred):
    ev = T.TetrahedralSimplicialEvaluator(q_at(60), mp.mpf(str(M_E_MEV)), mp_pred, max_a=8)
    ev._fcc_pts = T.build_fcc_shell_ordering(430, layers=layers)
    ev._comp_cache.clear()
    ev._zn_cache.clear()
    out = {}
    for i, (Z, N, Bame) in enumerate(rows):
        r = ev.evaluate(Z, N)
        out[(Z, N)] = r["b_strong_MeV"] - _coulomb_cached(Z, Z + N)
        if i % 500 == 0:
            print(f"[{time.time()-T0:6.1f}s] layers={layers} {i}/{len(rows)}", flush=True)
    return out


def stats(pred, rows, sel=lambda Z, N: True):
    errs = [(pred[(Z, N)] - B) / B for Z, N, B in rows if sel(Z, N)]
    a = sorted(abs(e) for e in errs)
    return {"n": len(errs), "mean_abs_pct": mp.nstr(100 * mp.fsum(a) / len(a), 5),
            "median_abs_pct": mp.nstr(100 * a[len(a) // 2], 5),
            "mean_signed_pct": mp.nstr(100 * mp.fsum(errs) / len(errs), 5)}


if __name__ == "__main__":
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    rows = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["binding_energy_total_keV"])) / 1000) for e in ame
            if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None and int(e["A"]) <= 420 and int(e["Z"]) >= 1 and int(e["N"]) >= 1]
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
    mp_pred = mp.mpf(mt["data"]["summary"]["m_p_pred_MeV"])
    res = {}
    preds = {}
    for layers in (False, True):
        P = run(layers, rows, mp_pred)
        preds[layers] = P
        tag = "layers" if layers else "radial"
        res[tag] = {"all": stats(P, rows)}
        for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 420)]:
            res[tag][f"A{lo}-{hi}"] = stats(P, rows, lambda Z, N, lo=lo, hi=hi: lo <= Z + N <= hi)
        res[tag]["magic_Z_or_N"] = stats(P, rows, lambda Z, N: Z in MAGIC or N in MAGIC)
        # shell signature: two-neutron separation drop at magic N, averaged over chains
        def s2n(Z, N):
            if (Z, N) in P and (Z, N - 2) in P:
                return P[(Z, N)] - P[(Z, N - 2)]
        B = {(Z, N): b for Z, N, b in rows}
        def s2n_ame(Z, N):
            if (Z, N) in B and (Z, N - 2) in B:
                return B[(Z, N)] - B[(Z, N - 2)]
        gaps = {}
        for Nm in (8, 20, 28, 50, 82, 126):
            m, a = [], []
            for Z in range(1, 120):
                x, y = s2n(Z, Nm), s2n(Z, Nm + 2)
                u, v = s2n_ame(Z, Nm), s2n_ame(Z, Nm + 2)
                if None not in (x, y, u, v):
                    m.append(x - y)
                    a.append(u - v)
            if m:
                gaps[str(Nm)] = {"chains": len(m), "model_mean_MeV": mp.nstr(mp.fsum(m) / len(m), 4),
                                 "ame_mean_MeV": mp.nstr(mp.fsum(a) / len(a), 4)}
        res[tag]["S2n_drop_at_magic_N"] = gaps
        print(tag, res[tag], flush=True)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {
        "schema": "witness/v1", "q0Anchor": "proton",
        "description": "Production binding with layer (taxicab, oscillator closures 4,16,40,80,140) vs radial FCC placement; AME2020 comparison only.",
        "data": res,
    }
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine=None, q0_anchor="proton")
    atomic_write_json(os.path.join(HERE, "layer-vs-radial.witness.json"), _payload)
