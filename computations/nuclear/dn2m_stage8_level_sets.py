#!/usr/bin/env python3
# float64_declared: binary64 spectra and Strutinsky/LN tables (same declared deviation as stages 1'-4).
"""dn2m stage 8 builder (qou-dn2m): for each D set in /tmp/s8/inputs.json, the stage-4 tables at N_max 26 and 25.

Preregistered in PREREGISTRATION_dn2m_stage8_species_d_scored.md. Per grid point: delta e (order 6, width 1.2)
for every particle number of S_full at N_max = 26 and 25, and the LN pairing correction delta P (production rule)
at N_max = 26 for every (even M, A) pair. Writes /tmp/s8/set-<key>.json. Run from computations/nuclear/.
"""
import json
import multiprocessing as mpr
import os
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import deformed_oscillator_dn2 as dho  # noqa: E402

S8 = Path(os.environ.get("QOU_DN2M_S8_DIR", "/tmp/s8"))
INP = json.loads((S8 / "inputs.json").read_text())
NMAX = INP["N_MAX"]
OPS = {par: dho.operators(NMAX, par) for par in (1, -1)}
OFFS = {par: dho.shell_offsets(OPS[par]["states"], NMAX) for par in (1, -1)}
for par in (1, -1):
    nv = np.array([s[0] for s in OPS[par]["states"]])
    OPS[par]["q40"][np.abs(nv[:, None] - nv[None, :]) > 2] = 0.0
PK_M = np.array([p[0] for p in INP["pair_list"]])
PK_DB = np.array(INP["pk_db"])


def row(args):
    d_val, ig = args
    b2v, gv, b4v = INP["grid"][ig]
    sv = dho.volume_scale(b2v, gv, b4v, 1.0)
    lv = {26: [], 25: []}
    bound = 0.0
    for par in (1, -1):
        h = dho.hamiltonian(OPS[par], b2v, gv, b4v, 1.0, INP["ck_f"], d_val, s_scale=sv)
        for nm in (NMAX, NMAX - 1):
            last = nm if (-1) ** nm == par else nm - 1
            k = OFFS[par][last + 1]
            ev = np.linalg.eigvalsh(h[:k, :k])
            bound = max(bound, dho.eig_bound(h[:k, :k], ev))
            lv[26 if nm == NMAX else 25].append(ev)
    l26 = np.sort(np.concatenate(lv[26]))
    l25 = np.sort(np.concatenate(lv[25]))
    de26 = dho.shell_corrections(l26, INP["m_needed"], INP["GS"], INP["ORD"])
    de25 = dho.shell_corrections(l25, INP["m_needed"], INP["GS"], INP["ORD"])
    pc = dho.pairing_corrections(l26, PK_M, PK_DB, 1.0)
    return ig, {str(k): repr(v) for k, v in de26.items()}, {str(k): repr(v) for k, v in de25.items()}, \
        [repr(float(x)) for x in pc["dP"]], float(pc["resid"].max()), bound


if __name__ == "__main__":
    keys = [k for k in INP["d_sets"] if not (S8 / f"set-{k}.json").exists()]
    only = os.environ.get("DN2M_S8_ONLY")
    if only:
        keys = [k for k in keys if k in only.split(",")]
    with mpr.Pool(int(os.environ.get("DN2M_S8_PROCS", "4"))) as pool:
        for key in keys:
            d_val = INP["d_sets"][key]
            res = sorted(pool.map(row, [(d_val, ig) for ig in range(len(INP["grid"]))]))
            out = {"key": key, "D": d_val, "de26": [r[1] for r in res], "de25": [r[2] for r in res],
                   "dP": [r[3] for r in res], "ln_resid_max": max(r[4] for r in res), "eig_bound_max": max(r[5] for r in res)}
            (S8 / f"set-{key}.json").write_text(json.dumps(out))
            print("set", key, d_val, "done", flush=True)
