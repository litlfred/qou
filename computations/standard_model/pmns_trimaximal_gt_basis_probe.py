"""P4 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P4).

Generation strand weak: G_nu = <(12)> (colour transposition), lifted to sigma_1, whose eigenvalue
multiplicities are (2,1) for every q. Its degenerate eigenspace is resolved by the Gelfand-Tsetlin
basis of the chain fixed by the colour/weak split (strands 1,2,3 colour, 4 weak) = Young's
seminormal basis. G_e = Z3 lifted to T_w along its reduced word. mpmath 50 dps, proton q0.
"""
import itertools, json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations", "computations/standard_model"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pmns_theta13_hecke_deformation_probe import sigma, T_w, reduced_word, order3  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)


def eig_multiplicities(M):
    ev, _ = mp.eig(M)
    tol = mp.mpf(10) ** -30
    groups = []
    for e in ev:
        for g in groups:
            if abs(g[0] - e) < tol:
                g.append(e)
                break
        else:
            groups.append([e])
    return sorted(len(g) for g in groups)


def table(p, q):
    S1 = sigma(1, q)
    offdiag = max(abs(S1[a, b]) for a in range(3) for b in range(3) if a != b)
    nu = [[mp.mpf(1) if r == k else mp.mpf(0) for r in range(3)] for k in range(3)]  # seminormal basis
    _, EV = mp.eig(T_w(p, q))
    tab = [[abs(mp.fdot([mp.conj(EV[r, a]) for r in range(3)], nu[b])) ** 2 / mp.norm(EV[:, a]) ** 2
            for b in range(3)] for a in range(3)]
    return tab, offdiag


def run():
    q0 = q_at(DPS)
    q1 = mp.mpf(1) + mp.mpf(10) ** -20
    rows = []
    for p in itertools.permutations((1, 2, 3, 4)):
        if not order3(p):
            continue
        t0, od = table(p, q0)
        t1, _ = table(p, q1)
        a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: t1[ab[0]][ab[1]])
        fixed = [x for x, y in zip((1, 2, 3, 4), p) if x == y][0]
        rows.append({"g": list(p), "fixed_strand": fixed, "word": reduced_word(p),
                     "reactor_q_to_1": mp.nstr(t1[a][b], 10), "reactor_q0": mp.nstr(t0[a][b], 15),
                     "table_q0": [[mp.nstr(x, 10) for x in r] for r in t0],
                     "table_q_to_1": [[mp.nstr(x, 6) for x in r] for r in t1]})
    vals = sorted({r["reactor_q0"] for r in rows})
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P4",
           "q0": mp.nstr(q0, 30), "dps": DPS,
           "sigma1_multiplicities_q0": eig_multiplicities(sigma(1, q0)),
           "sigma1_offdiag_max_q0": mp.nstr(max(abs(sigma(1, q0)[a, b]) for a in range(3) for b in range(3) if a != b), 5),
           "rows": rows, "distinct_reactor_q0": vals,
           "verdict": {"single_value": len(vals) == 1,
                       "q_dependent": any(r["reactor_q0"] != r["reactor_q_to_1"] for r in rows)}}
    with open(_HERE / "pmns-trimaximal-gt-basis.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print("mult", out["sigma1_multiplicities_q0"], "offdiag", out["sigma1_offdiag_max_q0"])
    print(json.dumps(out["verdict"], default=_mpf_strict_json_default), vals)
    for r in rows:
        print(r["g"], "fix", r["fixed_strand"], r["word"], "q1", r["reactor_q_to_1"], "q0", r["reactor_q0"], r["table_q_to_1"])


if __name__ == "__main__":
    run()
