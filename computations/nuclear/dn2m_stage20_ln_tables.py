#!/usr/bin/env python3
# float64_declared: binary64 spectra and LN tables (same declared deviation as stages 1'-19).
"""dn2m stage 20 builder (qou-11j1): rebuild only the LN pairing correction delta P of a stage-8/19 set.

Preregistered in PREREGISTRATION_dn2m_stage20_ln_fixed_point.md. Reads <src>/inputs.json and <src>/set-<key>.json,
recomputes the N_max = 26 spectrum per grid point and delta P with deformed_oscillator_dn2.pairing_corrections
(DN2M_LN_FP and DN2M_LN_MW select the arm), keeps the shell corrections de26/de25 from the source set, and writes
<dst>/set-<key>.json plus <dst>/inputs.json. Run from computations/nuclear/.
"""
import json
import multiprocessing as mpr
import os
import shutil
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import deformed_oscillator_dn2 as dho  # noqa: E402

SRC = Path(os.environ.get("DN2M_S20_SRC", "/tmp/s19"))
DST = Path(os.environ["DN2M_S20_DST"])
KEY = os.environ.get("DN2M_S20_KEY", "thomas")
INP = json.loads((SRC / "inputs.json").read_text())
NMAX = INP["N_MAX"]
OPS = {par: dho.operators(NMAX, par) for par in (1, -1)}
OFFS = {par: dho.shell_offsets(OPS[par]["states"], NMAX) for par in (1, -1)}
for par in (1, -1):
    nv = np.array([s[0] for s in OPS[par]["states"]])
    OPS[par]["q40"][np.abs(nv[:, None] - nv[None, :]) > 2] = 0.0
PK_M = np.array([p[0] for p in INP["pair_list"]])
PK_DB = np.array(INP["pk_db"])
# Only particle numbers whose window lies inside the spectrum are meaningful; the scored domain is M >= 49 (A1).
if os.environ.get("DN2M_S20_ASSERT_INSIDE") == "1":
    # c1bP rows at the fixed point (PREREGISTRATION_dn2m_c1bp_rows_fixed_point.md): no window may reach the spectrum edge
    assert (PK_M // 2 - dho._LN_MW >= 0).all(), int(PK_M.min())
OK = PK_M >= 2  # stage 21: windows wider than the spectrum are clipped inside pairing_corrections
# Stage 24: the tests read only M >= 48, so DN2M_S24_MMIN restricts the table to that domain (the small-M groups, with
# the widest cutoffs, are most of the cost); entries below it are left NaN.
OK = OK & (PK_M >= int(os.environ.get("DN2M_S24_MMIN", "2")))


def row(args):
    d_val, ig = args
    b2v, gv, b4v = INP["grid"][ig]
    sv = dho.volume_scale(b2v, gv, b4v, 1.0)
    lv = []
    for par in (1, -1):
        h = dho.hamiltonian(OPS[par], b2v, gv, b4v, 1.0, INP["ck_f"], d_val, s_scale=sv)
        last = NMAX if (-1) ** NMAX == par else NMAX - 1
        k = OFFS[par][last + 1]
        lv.append(np.linalg.eigvalsh(h[:k, :k]))
    l26 = np.sort(np.concatenate(lv))
    pc = dho.pairing_corrections(l26, PK_M[OK], PK_DB[OK], 1.0)
    dp = np.full(PK_M.shape, np.nan)
    dp[OK] = pc["dP"]
    sel = PK_M[OK] >= 49
    return ig, [repr(float(x)) for x in dp], float(pc["resid"][sel].max()), float(pc["resid_l2"][sel].max()), \
        int(pc["steps"][sel].max()), int((pc["steps"][sel] >= dho._LN_FP_CAP).sum()) if dho._LN_FP else 0


if __name__ == "__main__":
    DST.mkdir(parents=True, exist_ok=True)
    shutil.copy(SRC / "inputs.json", DST / "inputs.json")
    src_set = json.loads((SRC / f"set-{KEY}.json").read_text())
    # Resumable: each finished grid row is appended to a checkpoint, so a killed run continues where it stopped.
    ckpt = DST / f"rows-{KEY}.jsonl"
    done = {}
    if ckpt.exists():
        for line in ckpt.read_text().splitlines():
            r_ = json.loads(line)
            done[r_[0]] = tuple(r_)
    todo = [(src_set["D"], ig) for ig in range(len(INP["grid"])) if ig not in done]
    with mpr.Pool(int(os.environ.get("DN2M_S8_PROCS", "4"))) as pool, ckpt.open("a") as fh:
        for r_ in pool.imap_unordered(row, todo):
            fh.write(json.dumps(list(r_)) + "\n")
            fh.flush()
            done[r_[0]] = r_
    res = [done[ig] for ig in range(len(INP["grid"]))]
    out = dict(src_set)
    out["dP"] = [r[1] for r in res]
    out["ln_resid_max"] = max(r[2] for r in res)
    out["ln_resid_l2_max_M49"] = max(r[3] for r in res)
    out["ln_steps_max_M49"] = max(r[4] for r in res)
    out["ln_nonconverged_M49"] = sum(r[5] for r in res)
    out["ln_arm"] = {"fp": dho._LN_FP, "mw": dho._LN_MW, **({"ref": "quantile6" if dho._LN_REF_ORDER else "quantile"} if dho._LN_REF_Q else {}),
                     **({"cut": "smooth"} if dho._LN_CUT_S else {})}
    (DST / f"set-{KEY}.json").write_text(json.dumps(out))
    print("done", DST, out["ln_arm"], out["ln_resid_max"], out["ln_resid_l2_max_M49"], out["ln_steps_max_M49"],
          out["ln_nonconverged_M49"], flush=True)
