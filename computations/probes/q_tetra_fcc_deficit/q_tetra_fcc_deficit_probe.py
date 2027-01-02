"""FCC edge deficit of regular hyperbolic tetrahedron + octahedron with edge 2 ln q.

Reading only (Taylor-Woodward sec. 9, context). Preregistration: preregistration.md.
mpmath throughout; q0 from the proton pin. No measured value enters.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json, sys, os
from mpmath import mp, mpf, matrix, sqrt, acos, cosh, log, pi, degrees, lu_solve

with mp.workdps(max(70, mp.dps)):  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
    _comp = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
    for _p in (os.path.join(_comp, "substrate"), _comp):
        sys.path.insert(0, _p)
    from q_parameter import Q_50_DIGIT_STR  # noqa: E402

    def _refuse_raw(o):
        """Every value is serialised as a string first; a raw number reaching json is a bug."""
        raise TypeError(f"unserialised value of type {type(o).__name__}")


    def mink(a, b):
        return -a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3]

    def hyperboloid(x):
        """Klein point x (|x|<1) -> unit timelike vector."""
        n2 = sum(t * t for t in x)
        s = 1 / sqrt(1 - n2)
        return [s] + [s * t for t in x]

    def face_normal(p1, p2, p3, inside):
        """Spacelike unit normal to the plane through p1,p2,p3, pointing away from `inside`."""
        # solve mink(n, p_i) = 0 with n = (n0,n1,n2,1)-style: use 3x4 null space via cofactors
        rows = [[-p[0], p[1], p[2], p[3]] for p in (p1, p2, p3)]
        n = []
        for j in range(4):
            sub = matrix([[r[k] for k in range(4) if k != j] for r in rows])
            n.append((-1) ** j * mp.det(sub))
        # n satisfies sum_k rows[i][k] n[k] = 0, i.e. mink(n, p_i) = 0
        nn = sqrt(mink(n, n))
        n = [t / nn for t in n]
        if mink(n, inside) > 0:
            n = [-t for t in n]
        return n

    def dihedral(n1, n2):
        return pi - acos(mink(n1, n2))

    def klein_dist(a, b):
        return mp.acosh(-mink(hyperboloid(a), hyperboloid(b)))

    def solve_r(verts_unit, edge_pair, ell):
        """Find Klein scale r with distance between scaled vertices = ell."""
        i, j = edge_pair
        # Closed form (milestone qou-sdx0): for unit u_i, u_j with c = u_i.u_j, the scaled
        # points r u_i, r u_j have cosh d = (1 - r^2 c) / (1 - r^2), so
        # r^2 = (cosh ell - 1) / (cosh ell - c); no root find.
        ui, uj = verts_unit[i], verts_unit[j]
        assert all(abs(sum(t * t for t in u) - 1) < mpf(10) ** (-mp.dps + 5) for u in (ui, uj))
        c = sum(a * b for a, b in zip(ui, uj))
        C = cosh(ell)
        return sqrt((C - 1) / (C - c))

    def tetra_theta(ell):
        u = [[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]]
        u = [[mpf(t) / sqrt(3) for t in v] for v in u]
        r = solve_r(u, (0, 1), ell)
        P = [hyperboloid([r * t for t in v]) for v in u]
        c = hyperboloid([0, 0, 0])
        nA = face_normal(P[0], P[1], P[2], c)
        nB = face_normal(P[0], P[1], P[3], c)
        return dihedral(nA, nB)

    def octa_theta(ell):
        u = [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1], [0, 0, -1]]
        u = [[mpf(t) for t in v] for v in u]
        r = solve_r(u, (0, 2), ell)
        P = [hyperboloid([r * t for t in v]) for v in u]
        c = hyperboloid([0, 0, 0])
        # faces (+x,+y,+z) and (+x,+y,-z) share edge +x,+y
        nA = face_normal(P[0], P[2], P[4], c)
        nB = face_normal(P[0], P[2], P[5], c)
        return dihedral(nA, nB)

    def run(q):
        ell = 2 * log(q)
        tT, tO = tetra_theta(ell), octa_theta(ell)
        return ell, tT, tO, 2 * pi - 2 * tT - 2 * tO

    q0 = mpf(Q_50_DIGIT_STR)
    ell, tT, tO, d = run(q0)
    closed = acos((q0**2 + q0**-2) / (2 * (q0**2 + 1 + q0**-2)))
    checks = {}
    checks["P1"] = abs(tT - closed) < mpf("1e-40")
    qs = 1 + mpf("1e-20")
    _, sT, sO, sd = run(qs)
    checks["P2"] = abs(sT - acos(mpf(1) / 3)) < mpf("1e-15") and abs(sO - acos(-mpf(1) / 3)) < mpf("1e-15") and abs(sd) < mpf("1e-15")
    checks["P3"] = d > 0
    ratios = []
    for e in ["1e-3", "1e-5", "1e-7"]:
        l_, _, _, d_ = run(1 + mpf(e))
        ratios.append(d_ / l_**2)
    checks["P4"] = abs(ratios[-1] - ratios[-2]) < mpf("1e-6") * abs(ratios[-1]) and ratios[-1] != 0
    checks["P5"] = mpf("0.1") < degrees(d) < 2
    q02 = q0**2
    cands = {"delta": d, "delta_over_ell2": d / ell**2, "2pi_over_2pi_minus_delta": 2 * pi / (2 * pi - d),
             "inv_2lnq": 1 / ell}
    near = {k: v for k, v in cands.items() if abs(v / q02 - 1) < mpf("0.01")}
    checks["P6"] = len(near) == 0

    out = {
        "description": "FCC edge deficit of regular hyperbolic tetrahedron and octahedron with edge 2 ln q (reading; Taylor-Woodward sec 9 context). Issue #11074.",
        "q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR,
        "ell": mp.nstr(ell, 40), "theta_T_deg": mp.nstr(degrees(tT), 30), "theta_O_deg": mp.nstr(degrees(tO), 30),
        "theta_T_closed_form_deg": mp.nstr(degrees(closed), 30),
        "deficit_rad": mp.nstr(d, 30), "deficit_deg": mp.nstr(degrees(d), 30),
        "deficit_over_ell2_limit": mp.nstr(ratios[-1], 30),
        "candidates_vs_q0sq": {k: mp.nstr(v, 20) for k, v in cands.items()}, "q0_squared": mp.nstr(q02, 30),
        "near_q0sq_within_1pct": sorted(near),
        "predictions": {k: bool(v) for k, v in checks.items()},
    }
    print(json.dumps(out, indent=1, default=_refuse_raw))
    with open(os.path.join(os.path.dirname(__file__), "q-tetra-fcc-deficit.witness.json"), "w") as fh:
        json.dump(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), fh, indent=1, default=_refuse_raw)
