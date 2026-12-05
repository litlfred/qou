#!/usr/bin/env python3
# polynomial_q_not_applicable: graph-spectral geometry probe, no q.
"""E15 of issue #10973 (preregistration.md, addendum E15): work the BallMatching conjecture of PR #11013.

R_b(A) = pi*sqrt(2)*R_Q(A), R_Q = 1/sqrt(lambda0) of the grounded FCC cluster Laplacian L_D = 12 I - Adj
(missing bonds grounded), in units of the bond length d. R_V(A) = (3A/(4 pi sqrt 2))^(1/3) is the radius of the
ball with the volume of A FCC cells (cell volume d^3/sqrt 2). Extra (not preregistered): R_rms = sqrt(5/3)*rms
site radius about the centroid, the uniform-ball radius with the sites' own second moment. mpmath throughout.
"""
import contextlib
import io
import json
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent.parent
for rel in ("computations", "computations/substrate", "computations/probes", "tools/qou-substrate/python"):
    sys.path.insert(0, str(REPO / rel))
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf  # noqa: E402

with contextlib.redirect_stdout(io.StringIO()):
    from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402

set_compute_dps(25)
NN = {(a, b, 0) for a in (1, -1) for b in (1, -1)} | {(a, 0, b) for a in (1, -1) for b in (1, -1)} | \
     {(0, a, b) for a in (1, -1) for b in (1, -1)}
assert len(NN) == 12
sites = build_fcc_shell_ordering(200)


def lam0(A):
    st = sites[:A]
    L = mp.matrix(A, A)
    for i in range(A):
        L[i, i] = 12
        for j in range(A):
            if i != j and tuple(st[i][k] - st[j][k] for k in range(3)) in NN:
                L[i, j] = -1
    if A <= 40:
        E, _ = mp.eigsy(L)
        return min(E[i] for i in range(A))
    v = mp.matrix([1] * A)                        # inverse iteration, L positive definite
    lam_old = mpf(0)
    for _ in range(200):
        w = mp.lu_solve(L, v)
        lam = mp.fsum(v[i] * v[i] for i in range(A)) / mp.fsum(v[i] * w[i] for i in range(A))
        nrm = mp.sqrt(mp.fsum(x * x for x in w))
        v = w / nrm
        if abs(lam - lam_old) < mpf(10) ** -18:
            break
        lam_old = lam
    return lam


def rms_radius(A):
    st = sites[:A]
    c = [mp.fsum(mpf(p[k]) for p in st) / A for k in range(3)]
    ms = mp.fsum(mp.fsum((p[k] - c[k]) ** 2 for k in range(3)) for p in st) / A
    return mp.sqrt(ms / 2)                        # coordinates have bond length sqrt 2


rows = []
AS = list(range(2, 41)) + [50, 60, 79, 100, 120]
for A in AS:
    l0 = lam0(A)
    Rb = mp.pi * mp.sqrt(2) / mp.sqrt(l0)
    RV = (3 * mpf(A) / (4 * mp.pi * mp.sqrt(2))) ** (mpf(1) / 3)
    Rr = mp.sqrt(mpf(5) / 3) * rms_radius(A)
    r = {"A": A, "lam0": mp.nstr(l0, 12), "Rb_over_d": mp.nstr(Rb, 10), "RV_over_d": mp.nstr(RV, 10),
         "Rb_over_RV": mp.nstr(Rb / RV, 8), "Rb_minus_RV": mp.nstr(Rb - RV, 8),
         "Rrms_ball_over_d": mp.nstr(Rr, 10), "Rb_over_Rrms": mp.nstr(Rb / Rr, 8)}
    rows.append(r)
    print(r, flush=True)
(HERE / "ball-matching.witness.json").write_text(json.dumps(q0_stamped({
    "schema": "qou-probe-witness", "producer": "ball_matching_probe.py", "issue": 10973, "pr_conjecture": 11013,
    "dps": 25, "data": {"rows": rows}}, "independent", 'ball-radius geometry; reads no q0 anchor'), indent=1, default=_mpf_json_default) + "\n")
