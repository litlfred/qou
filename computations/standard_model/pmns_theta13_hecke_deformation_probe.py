"""P2 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P2).

Question: does the Hecke q-deformation of the S4 residual generators produce theta_13 with no
added parameter? Setting: the 3-dim (3,1) representation of H_4(q) in Young's orthogonal
(seminormal, real symmetric) form. The neutrino Klein group is the split stabiliser found by
P1, <(12),(34)>, lifted to the commuting pair (sigma_1, sigma_3). Each order-3 permutation g is
lifted to T_w for its reduced word w. |U|^2 = |<u_a, nu_b>|^2 / |u_a|^2 with nu orthonormal.
The reactor entry is the entry that vanishes at q = 1. mpmath at 50 dps, proton-pinned q0.
"""
import itertools, json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)
TABS = [2, 3, 4]  # standard tableaux of shape (3,1), labelled by the second-row entry


def qn(d, q):
    return (q ** d - q ** -d) / (q - 1 / q)


def content(t, x):
    if x == t:
        return -1
    return [y for y in (1, 2, 3, 4) if y != t].index(x)


def sigma(i, q):
    M = mp.zeros(3, 3)
    for a, t in enumerate(TABS):
        d = content(t, i + 1) - content(t, i)
        M[a, a] = q ** d / qn(d, q)
        if t in (i, i + 1):
            s = i if t == i + 1 else i + 1
            if s in TABS:
                M[a, TABS.index(s)] = mp.sqrt(1 - 1 / qn(d, q) ** 2)
    return M


def reduced_word(p):
    p, w, changed = list(p), [], True
    while changed:
        changed = False
        for i in range(3):
            if p[i] > p[i + 1]:
                p[i], p[i + 1] = p[i + 1], p[i]
                w.append(i + 1)
                changed = True
    return w[::-1]


def T_w(p, q):
    M = mp.eye(3)
    for i in reduced_word(p):
        M = M * sigma(i, q)
    return M


def order3(p):
    g = dict(zip((1, 2, 3, 4), p))
    def ap(x, n):
        for _ in range(n):
            x = g[x]
        return x
    return all(ap(x, 3) == x for x in g) and any(g[x] != x for x in g)


def table(p, q):
    _, ER = mp.eig(sigma(1, q) + 2 * sigma(3, q))
    nu = [ER[:, k] / mp.norm(ER[:, k]) for k in range(3)]
    _, EV = mp.eig(T_w(p, q))
    return [[abs(mp.fdot([mp.conj(EV[r, a]) for r in range(3)], [nu[b][r] for r in range(3)])) ** 2
             / mp.norm(EV[:, a]) ** 2 for b in range(3)] for a in range(3)]


def run():
    q0 = q_at(DPS)
    q1 = mp.mpf(1) + mp.mpf(10) ** -30
    rows = []
    for p in itertools.permutations((1, 2, 3, 4)):
        if not order3(p):
            continue
        t1, t0 = table(p, q1), table(p, q0)
        a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: t1[ab[0]][ab[1]])
        fixed = [x for x, y in zip((1, 2, 3, 4), p) if x == y][0]
        rows.append({"g": list(p), "fixed_strand": fixed, "reduced_word": reduced_word(p),
                     "reactor_at_q_to_1": mp.nstr(t1[a][b], 6),
                     "sin2_theta13_at_q0": mp.nstr(t0[a][b], 15)})
    vals = sorted({r["sin2_theta13_at_q0"] for r in rows})
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P2",
           "q0": mp.nstr(q0, 30), "dps": DPS, "rows": rows,
           "distinct_sin2_theta13_at_q0": vals,
           "verdict": {"single_value": len(vals) == 1,
                       "note": "value depends on which Z3 lift is taken; the strand order of the Hecke lift decides it"}}
    with open(_HERE / "pmns-theta13-hecke-deformation.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print(json.dumps({k: out[k] for k in ("q0", "distinct_sin2_theta13_at_q0", "verdict")}, indent=1, default=_mpf_strict_json_default))
    for r in rows:
        print(r["g"], "fixes", r["fixed_strand"], "word", r["reduced_word"], "->", r["sin2_theta13_at_q0"])


if __name__ == "__main__":
    run()
