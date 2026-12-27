"""hecke_tl_rust agrees with hecke_tl (exact fmpq) at q = 3/2 on the A = 2, 3 cells (qou-sv7h).

Run: python3 computations/probes/light_nuclei_a2_a3/test_hecke_tl_rust.py  (needs python-flint
and a built tl-sweep-mpfr). Exits 1 on any disagreement beyond 1e-70.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import flint  # noqa: E402
import mpmath as mp  # noqa: E402

import hecke_tl as T  # noqa: E402
import hecke_tl_rust as TR  # noqa: E402

R = T.Ring(flint.fmpq(3, 2), flint.fmpq)
cells = [("pn", [(0, 1)])]
for order in ("pnn", "ppn", "npn"):
    cells += [(order, [(0, 1), (1, 2), (0, 2)]), (order, [(0, 1), (1, 2)])]
progs, exact = {}, {}
for order, b in cells:
    for v in ("over", "under"):
        name = f"{order} {b} {v}"
        p = T.atom_program(order, b, v)
        progs[name] = p
        exact[name] = T.sweep_trace(p, R)[0]
got = TR.sweep_traces(progs, "1.5", prec=512)
bad = 0
with mp.workdps(160):
    for n, x in exact.items():
        e = mp.mpf(int(x.p)) / mp.mpf(int(x.q))
        err = abs(got[n] - e) / abs(e)
        ok = err < mp.mpf("1e-70")
        bad += not ok
        print(f"{'ok ' if ok else 'BAD'} {n}: rel err {mp.nstr(err, 3)}")
print(f"{len(exact) - bad}/{len(exact)} agree")
sys.exit(1 if bad else 0)
