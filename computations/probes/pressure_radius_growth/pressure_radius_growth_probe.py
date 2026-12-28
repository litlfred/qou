"""Pressure radius R_Q = 1/sqrt(lambda_0) on FCC shell clusters against the Lean bound
R_Q^2 >= A/boundary (QOU/Nuclear/PressureRadiusGrowth.lean). Preregistered in
preregistration.md (same directory). Graph as PR #10975 E8. mpmath 30 dps. No AME input."""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import contextlib
import hashlib
import io
import sys
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP / "substrate", COMP, COMP / "probes"):
    sys.path.insert(0, str(p))
with contextlib.redirect_stdout(io.StringIO()):
    from watson_cserti_fcc_greens_coulomb_probe import FCC_NN_12  # noqa: E402
    from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

set_compute_dps(30)
NN = set(FCC_NN_12)
sites = build_fcc_shell_ordering(60)
AMAX = 40


def adj(st, i, j):
    return i != j and tuple(st[i][k] - st[j][k] for k in range(3)) in NN


rows, RQ = {}, {}
for A in range(1, AMAX + 1):
    st = sites[:A]
    L = mp.matrix(A, A)
    deg_in = [0] * A
    for i in range(A):
        L[i, i] = 12
        for j in range(A):
            if adj(st, i, j):
                L[i, j] = -1
                deg_in[i] += 1
    E, _ = mp.eigsy(L)
    l0 = min(E[i] for i in range(A))
    bnd = sum(12 - d for d in deg_in)          # grounded bonds (unordered)
    RQ[A] = 1 / mp.sqrt(l0)
    bound = mp.mpf(A) / bnd
    rows[A] = {"lambda0": mp.nstr(l0, 20), "R_Q": mp.nstr(RQ[A], 20), "boundary_bonds": bnd,
               "lean_bound_A_over_boundary": mp.nstr(bound, 20),
               "slack_RQ2_over_bound": mp.nstr(RQ[A] ** 2 / bound, 12)}

checks = []
checks.append(("P1 R_Q^2 >= A/boundary at every A (equality for cliques A<=4, tol 1e-25)", all(RQ[A] ** 2 >= mp.mpf(A) / rows[A]["boundary_bonds"] - mp.mpf(10) ** -25 for A in RQ)))
checks.append(("P1 R_Q nondecreasing in A", all(RQ[A + 1] >= RQ[A] - mp.mpf(10) ** -25 for A in range(1, AMAX))))
slack = [mp.mpf(rows[A]["slack_RQ2_over_bound"]) for A in range(3, 40)]
checks.append(("P2 slack in [1,3] over A=3..39", all(1 <= x <= 3 for x in slack)))
expo = mp.log(RQ[39] / RQ[3]) / mp.log(mp.mpf(13))
expo_bound = mp.log(mp.sqrt((mp.mpf(39) / rows[39]["boundary_bonds"]) / (mp.mpf(3) / rows[3]["boundary_bonds"]))) / mp.log(mp.mpf(13))
checks.append(("P3 growth exponent A=3..39 in [1/6, 1/3]", mp.mpf(1) / 6 <= expo <= mp.mpf(1) / 3))

print(f"{'A':>3} {'lambda0':>10} {'R_Q':>8} {'bnd':>4} {'A/bnd':>8} {'slack':>7}")
for A in (1, 2, 3, 4, 6, 7, 11, 13, 14, 15, 19, 23, 27, 39, 40):
    r = rows[A]
    print(f"{A:3d} {mp.nstr(mp.mpf(r['lambda0']), 6):>10} {mp.nstr(RQ[A], 5):>8} {r['boundary_bonds']:4d} "
          f"{mp.nstr(mp.mpf(r['lean_bound_A_over_boundary']), 5):>8} {mp.nstr(mp.mpf(r['slack_RQ2_over_bound']), 4):>7}")
print(f"R_Q(39)/R_Q(3) = {mp.nstr(RQ[39]/RQ[3], 6)}; exponent {mp.nstr(expo, 5)}; bound exponent {mp.nstr(expo_bound, 5)}; slack range {mp.nstr(min(slack),4)}..{mp.nstr(max(slack),4)}")
for n, v in checks:
    print(("PASS " if v else "FAIL ") + n)

out = {"description": "Pressure radius on FCC shell clusters vs the Lean surface-to-volume bound R_Q^2 >= A/boundary; preregistered. No AME input.",
       "producer": "computations/probes/pressure_radius_growth/pressure_radius_growth_probe.py",
       "scriptFile": Path(__file__).name,
       "scriptHash": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()[:12],
       "computedAt": datetime.now(timezone.utc).isoformat(),
       "q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR,
       "q0AnchorReason": "q-free graph quantity; q0 recorded for provenance only",
       "mp_dps": 30,
       "data": {"rows": {str(A): r for A, r in rows.items()},
                "growth_exponent_3_to_39": mp.nstr(expo, 20),
                "bound_growth_exponent_3_to_39": mp.nstr(expo_bound, 20),
                "RQ39_over_RQ3": mp.nstr(RQ[39] / RQ[3], 20)},
       "checks": {n: bool(v) for n, v in checks}}
from qou_substrate.witness import atomic_write_json  # noqa: E402
atomic_write_json(HERE / "pressure-radius-growth.witness.json", out, default=str)
sys.exit(0)
