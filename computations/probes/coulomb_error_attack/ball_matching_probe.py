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
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB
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


# Exact Green function G_A = L_A^-1 over Q.  L_A is the leading principal submatrix of L_{A+1}, so G_{A+1} is the
# bordered (Schur-complement) update of G_A: with b the new off-diagonal row of L, u = G_A b and s = 12 - b.u,
# G_{A+1} = [[G_A + u u^T / s, -u / s], [-u^T / s, 1 / s]]  (Horn-Johnson 0.7.3; Zhang, The Schur Complement, ch. 0).
# lam0 = 1 / rho(G_A).  G_A is entrywise >= 0 (certified exactly), so Collatz-Wielandt brackets rho(G_A) rigorously:
# for any x > 0,  min_i (G x)_i / x_i <= rho(G) <= max_i (G x)_i / x_i  (Horn-Johnson Thm 8.1.26); the bracket is
# evaluated in python-flint arb ball arithmetic, so it is a certified enclosure with no iteration tolerance.
from fractions import Fraction  # noqa: E402

import flint  # noqa: E402
import numpy as np  # noqa: E402  # float64-ok: numpy eigensolver seed for certified flint.arb refinement

PREC_BITS = 320


def _row(A, n):
    """Off-diagonal entries L[n][j], j < n, of the grounded cluster Laplacian (integers 0 / -1)."""
    st = sites
    return [(-1 if tuple(st[n][k] - st[j][k] for k in range(3)) in NN else 0) for j in range(n)]


def _grow(G, n):
    """G_{n+1} from G_n (list of lists of Fraction) by the bordered Schur update."""
    b = _row(None, n)
    u = [sum(G[i][j] * b[j] for j in range(n) if b[j]) for i in range(n)]
    sch = 12 - sum(b[i] * u[i] for i in range(n) if b[i])
    Gn = [[G[i][j] + u[i] * u[j] / sch for j in range(n)] + [-u[i] / sch] for i in range(n)]
    Gn.append([-u[j] / sch for j in range(n)] + [Fraction(1) / sch])
    return Gn


def _certified_rho(G, A):
    """Return (lo, hi) arb enclosure endpoints of rho(G_A), after exact certificates L G = I and G >= 0."""
    Gq = flint.fmpq_mat(A, A, [flint.fmpq(x.numerator, x.denominator) for r in G for x in r])
    Lq = flint.fmpq_mat(A, A, [12 if i == j else x for i in range(A) for j, x in enumerate(
        [(-1 if tuple(sites[i][k] - sites[j][k] for k in range(3)) in NN else 0) for j in range(A)])])
    assert Lq * Gq == flint.fmpq_mat(A, A, [1 if i == j else 0 for i in range(A) for j in range(A)])
    assert all(x >= 0 for r in G for x in r)
    flint.ctx.prec = PREC_BITS
    Ga = flint.arb_mat(A, A, [flint.arb(x) for x in Gq.entries()])
    # float64 Perron vector as a start, refined by shifted inverse iteration in ball arithmetic
    w, V = np.linalg.eigh(np.array([[float(x) for x in r] for r in G]))  # float64-ok: numpy eigensolver seed for certified flint.arb refinement
    x = flint.arb_mat(A, 1, [flint.arb(abs(float(t))) + flint.arb(1) / 10**9 for t in V[:, -1]])  # float64-ok: numpy eigensolver seed for certified flint.arb refinement
    for _ in range(4):
        mu = (x.transpose() * Ga * x)[0, 0] / (x.transpose() * x)[0, 0]
        sh = Ga - flint.arb_mat(A, A, [mu.mid() * (1 + flint.arb(10) ** -40) * (1 if i == j else 0) for i in range(A) for j in range(A)])
        try:
            x = sh.solve(x)
        except ZeroDivisionError:      # shift already an eigenvalue to working precision: x is converged
            break
        nrm = (x.transpose() * x)[0, 0].sqrt()
        x = flint.arb_mat(A, 1, [abs(t.mid()) / nrm.mid() for t in x.entries()])   # sign-fixed midpoint renormalise: any x > 0 is valid
    assert all(t > 0 for t in x.entries()), (A, [t.str(5) for t in x.entries()])
    y = Ga * x
    ratios = [y[i, 0] / x[i, 0] for i in range(A)]
    lo = min(r.lower() for r in ratios)
    hi = max(r.upper() for r in ratios)
    return lo, hi


_cur = []
_lam_cache = {}


def lam0(A):
    global _cur
    if not _lam_cache:
        for n in range(max(AS)):
            _cur = _grow(_cur, n)
            if n + 1 in AS:
                _lam_cache[n + 1] = _certified_rho(_cur, n + 1)
    lo, hi = _lam_cache[A]
    assert (hi - lo) < flint.arb(10) ** -40, (A, hi - lo)     # enclosure far tighter than every printed digit
    mid = (lo + hi) / 2
    return mpf(1) / mpf(mid.str(40, radius=False))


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
(HERE / "ball-matching.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({
    "schema": "qou-probe-witness", "scriptFile": "ball_matching_probe.py", "issue": 10973, "pr_conjecture": 11013,
    "dps": 25, "data": {"rows": rows}}, "independent", 'ball-radius geometry; reads no q0 anchor'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1, default=_mpf_json_default) + "\n")
