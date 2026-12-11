"""sequential_capture_cluster_probe.py: linked-cluster (multiplicative cumulant) reading of the
same-receiver bond defect (exploratory; preregistered round 2 in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-03).

K(T) = prod_{U subset T} R(U)^((-1)^(|T|-|U|)),  R(U) = tr(Y g_U) / tr(Y).
L1  K(T) = 1 exactly if T has bonds into two different receivers.
L2  numerator of K(T) - 1 divisible by V = 1 + h z - z^2 for |T| >= 2.
L3  h-order of K(T) - 1: 6 for |T| = 2, >= 9 for |T| = 3.
A = 4, order ppnn, over transport. Exact over Q[h, z].
"""
from __future__ import annotations

import itertools
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
_src = open(os.path.join(HERE, "a3_bonds_generic_z_probe.py")).read().split("BOND_SETS =")[0]
_g = {"__name__": "a3_lib", "__file__": os.path.join(HERE, "a3_bonds_generic_z_probe.py")}
exec(_src, _g)
F, H, Z = _g["F"], _g["H"], _g["Z"]
trace, hol = _g["trace"], _g["h_order_and_lead"]
V = 1 + H * Z - Z * Z
T0 = time.time()
ORDER, VAR, A = "ppnn", "over", 4
# bonds: receiver 3 gets (0,3),(1,3),(2,3); receiver 2 gets (0,2),(1,2); route order kept
BONDS = [(0, 2), (1, 2), (0, 3), (1, 3), (2, 3)]
n = 3 * A - 2
TR = {}


def tr_of(U):
    key = tuple(U)
    if key not in TR:
        TR[key] = trace(n, F.atom_word(ORDER, list(U), VAR, start=1))
    return TR[key]


def cumulant(T):
    """K(T) as (num, den) polynomials: R(U) = tr(U)/tr(empty)."""
    num, den = 1, 1
    for k in range(len(T) + 1):
        for U in itertools.combinations(T, k):
            s = (-1) ** (len(T) - k)
            r_num, r_den = tr_of(U), tr_of(())
            if s > 0:
                num, den = num * r_num, den * r_den
            else:
                num, den = num * r_den, den * r_num
    return num, den


rows = []
for k in (2, 3):
    for T in itertools.combinations(BONDS, k):
        num, den = cumulant(T)
        D = num - den
        recv = {b[1] for b in T}
        row = {"T": [list(b) for b in T], "receivers": sorted(recv), "size": k}
        if D == 0:
            row.update(K_is_1=True)
        else:
            q, r = divmod(D, V)
            kk, _ = hol(D)
            row.update(K_is_1=False, h_order=int(kk), divisible_by_V=(r == 0))
        rows.append(row)
        print(f"[{time.time() - T0:6.1f}s]", row, flush=True)

L1 = [r for r in rows if len(r["receivers"]) > 1]
L1ok = sum(r["K_is_1"] for r in L1)
conn = [r for r in rows if len(r["receivers"]) == 1]
L2ok = sum(1 for r in conn if not r["K_is_1"] and r["divisible_by_V"])
L3ok = sum(1 for r in conn if not r["K_is_1"] and
           ((r["size"] == 2 and r["h_order"] == 6) or (r["size"] == 3 and r["h_order"] >= 9)))
checks = {"L1_disconnected_K_eq_1": f"{L1ok}/{len(L1)}",
          "L2_connected_divisible_by_V": f"{L2ok}/{len(conn)}",
          "L3_h_order": f"{L3ok}/{len(conn)}"}
print(checks)
with open(os.path.join(HERE, "sequential-capture-cluster.witness.json"), "w") as fh:
    json.dump({"q0Anchor": "independent", "q0AnchorReason": "exact Q[h, z]; q0 never read",
               "description": __doc__.strip(), "exploratory": True, "order": ORDER,
               "variant": VAR, "checks": checks, "rows": rows}, fh, indent=1)
