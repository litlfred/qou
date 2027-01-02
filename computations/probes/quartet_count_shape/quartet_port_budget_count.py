"""Global two-ended port budget under reading W4 (structural count, no energies; not a scored probe).

Production's contact complex has E(A) nearest-neighbour contacts. Under P1 + P2 and the two-ended count the
whole nucleus holds at most 3A bond units. Production uses E/2; W4 adds 3 per complete quartet. The global
budget therefore needs 6A - E - 6 n_q >= 0. Integers only.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json, os, sys
H = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(H, "..", ".."))
import tetrahedral_3d_simplicial_binding as T

pts = T.build_fcc_shell_ordering(310)
ecount = {}
for a in range(2, 301):
    p = pts[:a]
    ecount[a] = sum(1 for i in range(a) for j in range(i + 1, a)
                    if sum((p[i][k] - p[j][k]) ** 2 for k in range(3)) == 2)
rows = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))["rows"]
viol, worst, n = [], None, 0
for r in rows:
    z, nn = r["Z"], r["N"]; a = z + nn
    if a not in ecount:
        continue
    n += 1
    slack = 6 * a - ecount[a] - 6 * min(z // 2, nn // 2)
    if slack < 0:
        viol.append([z, nn, slack])
    if worst is None or slack < worst[0]:
        worst = [slack, z, nn]
out = {"n": n, "violations": viol, "min_slack": worst,
       "slack_at": {str(a): 6 * a - ecount[a] - 6 * (a // 4) for a in (4, 16, 40, 100, 208)},
       "note": "global budget only; the per-nucleon budget is violated in the bulk (Lean w4_breaks_bulk_budget)"}
from qou_substrate.constants import q_at as _q_at_stamp
out["q0Anchor"] = "proton"
out["q0Value"] = str(_q_at_stamp(50))
def _str_f64(o):
    if isinstance(o, bool): return o
    if isinstance(o, float): return str(o)
    if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
    if isinstance(o, list): return [_str_f64(v) for v in o]
    return o
json.dump(_WB.stamp_staleness_metadata(_str_f64(out), script_path=__file__, engine=None, q0_anchor="proton"), open(os.path.join(H, "quartet-port-budget-count.witness.json"), "w"), indent=1)
print(json.dumps(out))
