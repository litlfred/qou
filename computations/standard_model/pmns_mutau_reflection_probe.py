"""P10 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P10).

CP-twisted Klein lift (mu-tau reflection). q-hyperbolic Klein pair t1, t3; one plain, one twisted by
complex conjugation, so the nu columns inside the plain generator's +1 eigenspace rotate as
cos(th) e + i sin(th) e'. Reports mu-tau equality, sin(delta), and sin^2(th12) on a fixed
sin^2(th13) grid at q0 and q -> 1. mpmath 50 dps, proton q0.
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
from pmns_theta13_hecke_deformation_probe import reduced_word, order3  # noqa: E402
from pmns_theta13_qhyperbolic_lift_probe import t, lift  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)
FIXED = (3, 4)
GRID = ["0.005", "0.010", "0.015", "0.020", "0.025", "0.030"]


def klein_vectors(q):
    """Common eigenvectors of t1, t3, keyed by eigenvalue of t1 + 2 t3 (3, -1, 1, -3)."""
    ev, ER = mp.eig(t(1, q) + 2 * t(3, q))
    out = {}
    for k in range(3):
        key = int(mp.nint(mp.re(ev[k])))
        v = mp.matrix([ER[r, k] for r in range(3)])
        out[key] = v / mp.norm(v)
    return out


PAIRS = {"A": (3, -1), "B": (3, 1), "A'": (3, -1), "B'": (3, 1)}


def nu_basis(q, arm, th):
    """P10 arms A, B: twist X = t3 / t1, columns c e + i s e'. P10b arms A', B': X = 1 (plain K),
    real rotation inside the +1 eigenspace of the plain generator (t1 for A', t3 for B')."""
    e = klein_vectors(q)
    pair = PAIRS[arm]
    other = [k for k in e if k not in pair][0]
    a, b = e[pair[0]], e[pair[1]]
    c, s = mp.cos(th), mp.sin(th)
    if arm in ("A", "B"):
        return [c * a + 1j * s * b, 1j * s * a + c * b, e[other]]
    return [c * a + s * b, -s * a + c * b, e[other]]


def pmns(p, q, arm, th):
    _, EV = mp.eig(lift(p, q))
    E = [mp.matrix([EV[r, k] for r in range(3)]) for k in range(3)]
    E = [x / mp.norm(x) for x in E]
    V = nu_basis(q, arm, th)
    return [[mp.fdot([mp.conj(E[a][r]) for r in range(3)], [V[b][r] for r in range(3)]) for b in range(3)]
            for a in range(3)]


def labels(p, q, arm):
    U = pmns(p, q, arm, mp.mpf(0))
    A = [[abs(U[a][b]) ** 2 for b in range(3)] for a in range(3)]
    a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: A[ab[0]][ab[1]])
    rest = [c for c in range(3) if c != b]
    c2 = min(rest, key=lambda c: A[a][c])
    c1 = [c for c in rest if c != c2][0]
    mu, tau = [r for r in range(3) if r != a]
    return a, mu, tau, c1, c2, b, A[a][b]


def angles(p, q, arm, th, lab):
    a, mu, tau, c1, c2, c3, _ = lab
    U = pmns(p, q, arm, th)
    s13 = abs(U[a][c3]) ** 2
    s12 = abs(U[a][c2]) ** 2 / (1 - s13)
    s23 = abs(U[mu][c3]) ** 2 / (1 - s13)
    mutau = max(abs(abs(U[mu][i]) ** 2 - abs(U[tau][i]) ** 2) for i in range(3))
    J = mp.im(U[a][c1] * U[mu][c2] * mp.conj(U[a][c2]) * mp.conj(U[mu][c1]))
    den = mp.sqrt(s12 * (1 - s12) * s23 * (1 - s23)) * (1 - s13) * mp.sqrt(s13)
    sind = J / den if den > mp.mpf(10) ** -40 else mp.mpf(0)
    return s13, s12, s23, mutau, sind


def solve_th(p, q, arm, lab, target):
    lo, hi = mp.mpf(0), mp.pi / 2
    f = lambda th: angles(p, q, arm, th, lab)[0] - target  # noqa: E731
    if f(hi) < 0:
        return None
    for _ in range(170):
        mid = (lo + hi) / 2
        if f(mid) < 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def run():
    q0 = q_at(DPS)
    q1 = mp.mpf(1) + mp.mpf(10) ** -20
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P10",
           "q0": mp.nstr(q0, 30), "grid_sin2_th13": GRID, "rows": []}
    global FIXED
    arms_in = [a for a in sys.argv[1:] if not a.startswith("--")]
    if "--p12" in sys.argv:
        FIXED = (1, 2)
    for arm in (arms_in or ["A", "B"]):
        for p in itertools.permutations((1, 2, 3, 4)):
            if not order3(p):
                continue
            fixed = [x for x, y in zip((1, 2, 3, 4), p) if x == y][0]
            if fixed not in FIXED:
                continue
            for qname, q in (("q0", q0), ("q_to_1", q1)):
                lab = labels(p, q, arm)
                row = {"arm": arm, "g": list(p), "fixed_strand": fixed, "word": reduced_word(p), "q": qname,
                       "reactor_at_theta0": mp.nstr(lab[6], 5), "points": []}
                for g in GRID:
                    th = solve_th(p, q, arm, lab, mp.mpf(g))
                    if th is None:
                        row["points"].append({"sin2_th13": g, "reachable": False})
                        continue
                    s13, s12, s23, mutau, sind = angles(p, q, arm, th, lab)
                    row["points"].append({"sin2_th13": g, "reachable": True, "theta": mp.nstr(th, 12),
                                          "sin2_th12": mp.nstr(s12, 12), "sin2_th23": mp.nstr(s23, 12),
                                          "mutau_max_diff": mp.nstr(mutau, 5), "sin_delta": mp.nstr(sind, 12),
                                          "tm2_classical": mp.nstr(1 / (3 * (1 - mp.mpf(g))), 12),
                                          "tm1_classical": mp.nstr(1 - 2 / (3 * (1 - mp.mpf(g))), 12)})
                out["rows"].append(row)
    arms = arms_in or ["A", "B"]
    if "--p12" in sys.argv:
        out["preregistration"] = out["preregistration"].replace("#P10", "#P12")
        name = "pmns-mutau-reflection-p12-lifts.witness.json"
    elif arms != ["A", "B"]:
        out["preregistration"] += "b"
        name = "pmns-mutau-reflection-consistent-cp.witness.json"
    else:
        name = "pmns-mutau-reflection.witness.json"
    with open(_HERE / name, "w") as f:
        json.dump(q0_stamped(out, "proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    for r in out["rows"]:
        print(r["arm"], r["g"], "fix", r["fixed_strand"], r["q"], "r0", r["reactor_at_theta0"])
        for pt in r["points"]:
            if pt["reachable"]:
                print("   ", pt["sin2_th13"], "s12", pt["sin2_th12"], "s23", pt["sin2_th23"], "mt", pt["mutau_max_diff"],
                      "sd", pt["sin_delta"], "TM2", pt["tm2_classical"][:8], "TM1", pt["tm1_classical"][:8])
            else:
                print("   ", pt["sin2_th13"], "unreachable")


if __name__ == "__main__":
    run()
