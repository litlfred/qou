"""P8 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P8).

q-hyperbolic involutive lift t_i = (sigma_i - sinh l)/cosh l, l = ln q (t_i^2 = 1). Z3 generators
lifted along reduced words. Setting (i): Klein pair (t_1, t_3). Setting (ii): Gelfand-Tsetlin
(seminormal) basis with G_nu = <(12)>. mpmath 50 dps, proton q0.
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
from pmns_theta13_hecke_deformation_probe import sigma, reduced_word, order3  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)


def t(i, q):
    lam = mp.log(q)
    return (sigma(i, q) - mp.sinh(lam) * mp.eye(3)) / mp.cosh(lam)


def lift(p, q):
    M = mp.eye(3)
    for i in reduced_word(p):
        M = M * t(i, q)
    return M


def basis_klein(q):
    _, ER = mp.eig(t(1, q) + 2 * t(3, q))
    return [[ER[r, k] / mp.norm(ER[:, k]) for r in range(3)] for k in range(3)]


def basis_gt(q):
    return [[mp.mpf(1) if r == k else mp.mpf(0) for r in range(3)] for k in range(3)]


def tab(p, q, basis):
    nu = basis(q)
    _, EV = mp.eig(lift(p, q))
    return [[abs(mp.fdot([mp.conj(EV[r, a]) for r in range(3)], nu[b])) ** 2 / mp.norm(EV[:, a]) ** 2
             for b in range(3)] for a in range(3)]


def run():
    q0 = q_at(DPS)
    q1 = mp.mpf(1) + mp.mpf(10) ** -20
    checks = {"t_sq_minus_1": mp.nstr(max(mp.mnorm(t(i, q0) ** 2 - mp.eye(3), 1) for i in (1, 2, 3)), 5),
              "t1t3_commutator": mp.nstr(mp.mnorm(t(1, q0) * t(3, q0) - t(3, q0) * t(1, q0), 1), 5),
              "t1t2_cubed_minus_1": mp.nstr(mp.mnorm((t(1, q0) * t(2, q0)) ** 3 - mp.eye(3), 1), 5),
              "braid_defect_12": mp.nstr(mp.mnorm(t(1, q0) * t(2, q0) * t(1, q0) - t(2, q0) * t(1, q0) * t(2, q0), 1), 5)}
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P8",
           "q0": mp.nstr(q0, 30), "checks": checks, "settings": {}}
    for name, basis in (("i_klein", basis_klein), ("ii_gt", basis_gt)):
        rows = []
        for p in itertools.permutations((1, 2, 3, 4)):
            if not order3(p):
                continue
            t0, t1 = tab(p, q0, basis), tab(p, q1, basis)
            a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: t1[ab[0]][ab[1]])
            fixed = [x for x, y in zip((1, 2, 3, 4), p) if x == y][0]
            rows.append({"g": list(p), "fixed_strand": fixed, "word": reduced_word(p),
                         "reactor_q_to_1": mp.nstr(t1[a][b], 6), "reactor_q0": mp.nstr(t0[a][b], 15)})
        out["settings"][name] = {"rows": rows, "distinct_reactor_q0": sorted({r["reactor_q0"] for r in rows})}
    p5 = {r["word"].__str__(): r["reactor_q0"] for r in out["settings"]["ii_gt"]["rows"] if r["fixed_strand"] == 3}
    out["P5_pair_same"] = len(set(p5.values())) == 1
    out["P5_pair"] = p5
    with open(_HERE / "pmns-theta13-qhyperbolic-lift.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print(json.dumps(checks, default=_mpf_strict_json_default))
    for name, s in out["settings"].items():
        print(name, s["distinct_reactor_q0"])
        for r in s["rows"]:
            print("  ", r["g"], "fix", r["fixed_strand"], r["word"], "q1", r["reactor_q_to_1"], "q0", r["reactor_q0"])
    print("P5 pair same:", out["P5_pair_same"], p5)


if __name__ == "__main__":
    run()
