"""P9 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P9).

mu-tau breaking from a separate weak braid parameter on sigma_3 (colour strand 3 to weak strand 4).
q-hyperbolic involutive lifts t_i = (sigma_i - sinh l_i)/cosh l_i with each generator's own parameter.
Arms: control (q0,q0), W (q0, q0^(1/3)), C (q0^3, q0). mpmath 50 dps, proton q0.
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


def t(i, qc, qw):
    q = qw if i == 3 else qc
    lam = mp.log(q)
    return (sigma(i, q) - mp.sinh(lam) * mp.eye(3)) / mp.cosh(lam)


def lift(p, qc, qw):
    M = mp.eye(3)
    for i in reduced_word(p):
        M = M * t(i, qc, qw)
    return M


def basis(name, qc, qw):
    if name == "ii_gt":
        return [[mp.mpf(1) if r == k else mp.mpf(0) for r in range(3)] for k in range(3)]
    _, ER = mp.eig(t(1, qc, qw) + 2 * t(3, qc, qw))
    return [[ER[r, k] / mp.norm(ER[:, k]) for r in range(3)] for k in range(3)]


def tab(p, qc, qw, name):
    nu = basis(name, qc, qw)
    ev, EV = mp.eig(lift(p, qc, qw))
    T = [[abs(mp.fdot([mp.conj(EV[r, a]) for r in range(3)], nu[b])) ** 2 / mp.norm(EV[:, a]) ** 2
          for b in range(3)] for a in range(3)]
    return T, ev, EV


def h3_defect(p, qc, qw):
    """Distance of M's eigenvalue-1 eigenvector from being a t1-eigenvector (H3)."""
    ev, EV = mp.eig(lift(p, qc, qw))
    k = min(range(3), key=lambda j: abs(ev[j] - 1))
    u = mp.matrix([EV[r, k] for r in range(3)])
    u = u / mp.norm(u)
    t1u = t(1, qc, qw) * u
    return abs(ev[k] - 1), min(mp.norm(t1u - u), mp.norm(t1u + u))


def run():
    q0 = q_at(DPS)
    eps = mp.mpf(10) ** -20
    arms = {"control": (q0, q0), "W": (q0, q0 ** (mp.mpf(1) / 3)), "C": (q0 ** 3, q0)}
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P9",
           "q0": mp.nstr(q0, 30), "arms": {}}
    for arm, (qc, qw) in arms.items():
        qc1, qw1 = (1 + eps, 1 + eps) if arm == "control" else (1 + eps * (3 if arm == "C" else 1), 1 + eps * (mp.mpf(1) / 3 if arm == "W" else 1))
        chk = {"t1t3_commutator": mp.nstr(mp.mnorm(t(1, qc, qw) * t(3, qc, qw) - t(3, qc, qw) * t(1, qc, qw), 1), 5),
               "t_sq_minus_1": mp.nstr(max(mp.mnorm(t(i, qc, qw) ** 2 - mp.eye(3), 1) for i in (1, 2, 3)), 5)}
        settings = {}
        for name in ("i_klein", "ii_gt"):
            rows = []
            for p in itertools.permutations((1, 2, 3, 4)):
                if not order3(p):
                    continue
                T0, _, _ = tab(p, qc, qw, name)
                T1, _, _ = tab(p, qc1, qw1, name)
                a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: T1[ab[0]][ab[1]])
                others = [x for x in range(3) if x != a]
                d1, dt = h3_defect(p, qc, qw)
                rows.append({"g": list(p), "fixed_strand": [x for x, y in zip((1, 2, 3, 4), p) if x == y][0],
                             "word": reduced_word(p), "reactor_q0": mp.nstr(T0[a][b], 15),
                             "mutau_asym_q0": mp.nstr(T0[others[0]][b] - T0[others[1]][b], 15),
                             "H3_eig1_gap": mp.nstr(d1, 5), "H3_t1_eigvec_defect": mp.nstr(dt, 5)})
            settings[name] = {"rows": rows, "distinct_reactor_q0": sorted({r["reactor_q0"] for r in rows})}
        out["arms"][arm] = {"qc": mp.nstr(qc, 20), "qw": mp.nstr(qw, 20), "checks": chk, "settings": settings}
    with open(_HERE / "pmns-mutau-weak-parameter.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    for arm, A in out["arms"].items():
        print(arm, A["qc"], A["qw"], A["checks"])
        for name, s in A["settings"].items():
            print(" ", name, s["distinct_reactor_q0"])
            for r in s["rows"]:
                print("    ", r["g"], "fix", r["fixed_strand"], "reac", r["reactor_q0"], "asym", r["mutau_asym_q0"],
                      "H3", r["H3_eig1_gap"], r["H3_t1_eigvec_defect"])


if __name__ == "__main__":
    run()
