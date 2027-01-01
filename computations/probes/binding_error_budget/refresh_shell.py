"""Recompute only the shell term in rows_cache.json with the repaired nuclear_shell_term.py.

The cache is a saved table from an earlier production base. Its shell values carried the box-size
fault repaired on 2027-01-01. Each value is recomputed at the same pre-shell binding, so the strong
and Coulomb parts of the cache stay as they were. Bwit moves by the change of the shell term.
"""
import json, os, sys
from multiprocessing import Pool
HERE = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.dirname(os.path.dirname(HERE)); sys.path.insert(0, COMP)
import _path_bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
import nuclear_shell_term as nst  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(75)
CACHE = os.path.join(HERE, "rows_cache.json")
W = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
T = nst.ShellTerm(mp.mpf(W["data"]["summary"]["m_p_pred_MeV"]), mp.mpf(W["q0Value"]))


def one(r):
    if r["Z"] + r["N"] < nst.A_MIN:
        return None
    pre = mp.mpf(r["Bwit"]) - mp.mpf(r["shell"]); new = T.delta_b(r["Z"], r["N"], pre)
    return mp.nstr(new, 30), mp.nstr(pre + new, 70)


if __name__ == "__main__":
    d = json.load(open(CACHE))
    with Pool(int(sys.argv[1]) if len(sys.argv) > 1 else 2) as p:
        res = p.map(one, d["rows"], chunksize=16)
    for r, v in zip(d["rows"], res):
        if v is not None:
            r["shell"], r["Bwit"] = v
    json.dump(d, open(CACHE, "w"))
    print(sum(v is not None for v in res), "shell values recomputed")
