#!/usr/bin/env python3
"""Repulsive strength c from network conductance? See PREREGISTRATION.md (committed first). mpmath exact-ish."""
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
import itertools, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from fractions import Fraction
from pathlib import Path
import mpmath as mp
set_compute_dps(40)
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731


def fcc_ball(N):
    pts = [p for p in itertools.product(range(-6, 7), repeat=3) if sum(p) % 2 == 0]
    pts.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    return pts[:N]


def cond_pair(N):
    pts = fcc_ball(N)
    L = mp.zeros(N, N)
    for i in range(N):
        for j in range(i + 1, N):
            if sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3)) == 2:
                L[i, j] = L[j, i] = -1
                L[i, i] += 1; L[j, j] += 1
    # innermost two sites: index 0 and the first neighbour
    a = 0
    b = next(j for j in range(1, N) if L[0, j] == -1)
    # effective resistance via grounded solve
    keep = [k for k in range(N) if k != b]
    Lr = mp.matrix([[L[i, j] for j in keep] for i in keep])
    e = mp.zeros(len(keep), 1); e[keep.index(a)] = 1
    v = mp.lu_solve(Lr, e)
    return 1 / v[keep.index(a)]


cands = {}
for k in range(2, 7):
    cands[f"K_{k}"] = mp.mpf(k) / 2
for lab, v in (("pleat 4/3", mp.mpf(4) / 3), ("pleat 3/4", mp.mpf(3) / 4), ("pleat 8/3", mp.mpf(8) / 3)):
    cands[lab] = v
for N in range(2, 14):
    cands[f"FCC A={N}"] = cond_pair(N)
cands["FCC infinite z/2"] = mp.mpf(6)
# The needed strengths c, read from their producer instead of pasted to 7 digits
# (bean qou-q5pf). Keys keep this probe's spelling "d*" for the witness's "d=d*".
_NEEDED = json.loads((Path(__file__).resolve().parent.parent / "repulsive_partner_bond"
                      / "repulsive-partner.witness.json").read_text())["needed_c"]
targets = {k.replace("d=d*", "d*"): mp.mpf(v) for k, v in _NEEDED.items()}
allc = {}
for lab, v in cands.items():
    allc[lab] = v
    allc["1/" + lab] = 1 / v
hits = {}
for t, tv in targets.items():
    hits[t] = [lab for lab, v in allc.items() if abs(v / tv - 1) < mp.mpf("0.03")]
n_trials = len(allc) * len(targets)
# chance: log-uniform over [0.1, 100] window 6% in ln => fraction ln(1.06)/ln(1000)... = 0.0584/6.9
chance = n_trials * 2 * mp.mpf("0.0296") / mp.log(mp.mpf(1000))
print({k: n(v, 5) for k, v in cands.items()})
print("hits:", hits, " trials", n_trials, " chance expectation", n(chance, 3))
nh = sum(len(v) for v in hits.values())
chk = {"N1_hits_within_3x_of_chance": bool(nh <= 3 * chance),
       "N2_no_candidate_hits_both_d_for_one_kp": all(not (set(hits[f"k'={k},d=3/2"]) & set(hits[f"k'={k},d*"])) for k in (3, 4)),
       "N3_pleating_ratios_no_hit": all(not any(l.startswith(("pleat", "1/pleat")) for l in v) for v in hits.values()),
       "N4_fcc_max_below_10": bool(max(v for l, v in cands.items() if l.startswith("FCC A=")) < targets["k'=4,d=3/2"])}
print(json.dumps(chk, indent=1, default=_mpf_strict_json_default))
Path(__file__).resolve().parent.joinpath("network-conductance.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"cands": {k: n(v, 10) for k, v in cands.items()}, "hits": hits, "trials": n_trials, "chance": n(chance, 4), "checks": chk}, 'independent', 'pure graph-conductance combinatorics; never reads q0'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1, default=_mpf_strict_json_default) + "\n")
