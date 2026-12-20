#!/usr/bin/env python3
# polynomial_q_not_applicable: archimedean graph-Coulomb probe at proton-pinned q_0.
"""E13 of issue #10973: grounded-cluster capacitance kernel K_C = 8*pi*(L_D^-1)_ij with E12 Pauli density.
Reuses the E11/E12 setup.

E11 of issue #10973 (preregistration.md, addendum E11): electric graph + representation block.

H1  anchor from the graph Laplacian: R(A) = pi*sqrt(2)*d*R_Q(A) (continuum limit of the FCC Laplacian).
H2  graph Hartree: charge density = ground mode a0^2 of the grounded cluster Laplacian L_D; pair kernel
    = Watson lattice Green's function; block correlator <Q_i Q_j> = Z(Z-1) rho_i rho_j (isospin eigenstate,
    site-symmetric orbital). No ball, no shape factor, no A^(1/3); only the bond length d.

AME2020 / ENSDF values are comparisons only. mpmath throughout.
"""
from __future__ import annotations

import contextlib
import io
import json
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
REPO = COMP.parent
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python", "computations/substrate",
             "computations", "computations/probes", "computations/probes/coulomb_pshell_shape"):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf  # noqa: E402

import coulomb_energy as ce  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

with contextlib.redirect_stdout(io.StringIO()):
    import watson_cserti_fcc_greens_coulomb_probe as wf  # noqa: E402
    from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402

DPS = 30
set_compute_dps(DPS)
wf.WORK_DPS = DPS
Q0 = mpf(Q_50_DIGIT_STR)
CHECKS: list = []


def s(x, n=12):
    return mp.nstr(x, n)


def check(name, ok):
    CHECKS.append((name, bool(ok)))


AME = {}
for e in json.loads((COMP / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]:
    if not e.get("estimated", False):
        AME[(int(e["Z"]), int(e["A"]))] = e


def mex(z, a):
    return mpf(AME[(z, a)]["mass_excess_keV"]) / 1000


def bsplit(zlo, zhi, A):
    return (mpf(AME[(zlo, A)]["binding_energy_total_keV"]) - mpf(AME[(zhi, A)]["binding_energy_total_keV"])) / 1000


CDE_14 = (mex(7, 14) + mpf("2.312798")) - mex(6, 14) + (mex(0, 1) - mex(1, 1))   # ENSDF T=1 analog
PAIRS = [("3H/3He", 1, 2, 3), ("14C/14N(T=1)", 6, 7, 14)] + list(wf.MIRROR_PAIRS[1:])

alpha_hc = ce.alpha_em_hbar_c_mev_fm()
lam_pi = ce.LAMBDA_BAR_PI_FM
f_s = ce.qhankel_shape_factor()
f_ball = ce.uniform_ball_shape_factor()
_ps_path = COMP / "probes" / "coulomb_pshell_shape" / "coulomb_pshell_shape_probe.py"
ps_ns: dict = {"__file__": str(_ps_path), "__name__": "coulomb_pshell_shape_probe"}
with contextlib.redirect_stdout(io.StringIO()):
    exec(compile(_ps_path.read_text().replace("sys.exit(0 if ok else 1)", "pass"), str(_ps_path), "exec"), ps_ns)
set_compute_dps(DPS)
fp = ps_ns["results"]["primary n_p = 0"]


def f_derived(A, Z):
    if A <= 4:
        return f_s
    if A <= 16 and Z <= 8:
        return f_s if Z <= 2 else fp[Z]
    return f_ball


sites = build_fcc_shell_ordering(250)
NN = set(wf.FCC_NN_12)
ev = wf.WatsonFccGreensEvaluator(n_theta=60, n_rho=120, max_coord=16)
_K: dict = {}


def kern(v):
    k = tuple(sorted(abs(x) for x in v))
    if k not in _K:
        _K[k] = 2 * mp.pi * ev.I_fcc(*k)      # units of 1/|v| (D_3 coordinates)
    return _K[k]



def _adjacency(A):
    """Integer grounded-cluster Laplacian L_D (diagonal 12, -1 on FCC nearest neighbours), as nested ints."""
    st = sites[:A]
    return [[12 if i == j else (-1 if tuple(st[i][k] - st[j][k] for k in range(3)) in NN else 0)
             for j in range(A)] for i in range(A)]


_MODES: dict = {}


def modes(A):
    """Eigenpairs of L_D(A); one eigendecomposition per A, reused across Z and exchange settings."""
    if A in _MODES:
        return _MODES[A]
    Li = _adjacency(A)
    L = mp.matrix(A, A)
    for i in range(A):
        for j in range(A):
            L[i, j] = Li[i][j]
    E, V = mp.eigsy(L)
    order = sorted(range(A), key=lambda i: E[i])
    _MODES[A] = ([E[i] for i in order], [[V[r, i] for r in range(A)] for i in order])
    return _MODES[A]


# Exact Green function G_A = L_D(A)^-1 over Q.  L_A is the leading principal submatrix of L_{A+1}, so G_{A+1} is the
# bordered (Schur-complement) update of G_A: with b the new row of L (off-diagonal part), u = G_A b and
# s = 12 - b.u (the Schur complement), G_{A+1} = [[G_A + u u^T / s, -u / s], [-u^T / s, 1 / s]].
# Standard bordered-matrix inverse / Kron reduction (Horn-Johnson 0.7.3; Zhang, The Schur Complement, ch. 0).
from fractions import Fraction  # noqa: E402

_GEXACT: dict = {0: []}


def green_exact(A):
    for n in range(max(_GEXACT) + 1, A + 1):
        G = _GEXACT[n - 1]
        Lb = _adjacency(n)
        b = [Lb[n - 1][j] for j in range(n - 1)]
        u = [sum(G[i][j] * b[j] for j in range(n - 1)) for i in range(n - 1)]
        sch = 12 - sum(b[i] * u[i] for i in range(n - 1))
        Gn = [[G[i][j] + u[i] * u[j] / sch for j in range(n - 1)] + [-u[i] / sch] for i in range(n - 1)]
        Gn.append([-u[j] / sch for j in range(n - 1)] + [Fraction(1) / sch])
        _GEXACT[n] = Gn
    # exact certificate L_A G_A = I for the requested size (rational arithmetic, no tolerance)
    LA = _adjacency(A)
    GA = _GEXACT[A]
    for i in range(A):
        for j in range(A):
            assert sum(LA[i][k] * GA[k][j] for k in range(A)) == (1 if i == j else 0)
    return GA


_GMP: dict = {}


def green_mp(A):
    """Exact rational G_A converted to mpf once (one division per entry)."""
    if A not in _GMP:
        _GMP[A] = [[mpf(x.numerator) / mpf(x.denominator) for x in row] for row in green_exact(A)]
    return _GMP[A]


def occupations(E, Z):
    """Per-spin occupation of each mode: fill levels bottom-up; a partly filled degenerate level evenly."""
    occ = [mpf(0)] * len(E)
    left = mpf(Z) / 2            # protons per spin
    tol = mpf(10) ** -12
    k = 0
    while left > tol and k < len(E):
        lev = [j for j in range(k, len(E)) if abs(E[j] - E[k]) < tol]
        take = min(left, mpf(len(lev)))
        for j in lev:
            occ[j] = take / len(lev)
        left -= take
        k = lev[-1] + 1
    return occ


def coulomb_sum(A, Z, exchange=True):
    if Z < 2:
        return mpf(0)
    E, V = modes(A)
    occ = occupations(E, Z)
    G = green_mp(A)
    n = [2 * mp.fsum(occ[k] * V[k][i] ** 2 for k in range(A)) for i in range(A)]
    tot = mpf(0)
    for i in range(A):
        for j in range(A):
            if i == j:
                continue
            P = n[i] * n[j]
            if exchange:
                g = mp.fsum(occ[k] * V[k][i] * V[k][j] for k in range(A))
                P -= 2 * g * g
            tot += P * KSCALE * G[i][j]
    return tot / 2


# normalisation: K_C = KSCALE * (L_D^-1), with KSCALE fixed by the infinite-lattice limit kern(0) = KSCALE * G_inf(0),
# G_inf(0) = W/4 for L = 12 - Adj (Watson FCC W = 1.3446610732...). The prereg assumed KSCALE = 8*pi; the evaluator's
# I_FCC(0) is W/3, so the measured KSCALE is 8*pi/3. Both recorded; c-free ratios do not depend on it.
W_FCC = mpf("1.344661073154")
k0 = kern((0, 0, 0))
KSCALE = k0 / (W_FCC / 4)
check("KSCALE = 8*pi/3 (measured)", abs(KSCALE / (8 * mp.pi / 3) - 1) < mpf("1e-6"))
print("KSCALE/(8 pi/3) =", s(KSCALE / (8 * mp.pi / 3)))


D = {"lambda_bar_pi": lam_pi, "q0^2 lambda_bar_pi": Q0 ** 2 * lam_pi}
rows, val = [], {}
for lbl, zlo, zhi, A in PAIRS:
    cmp_ = CDE_14 if A == 14 else bsplit(zlo, zhi, A)
    row = {"pair": lbl, "A": A, "cmp_MeV": s(cmp_)}
    for ex in (True, False):
        tag = "HF" if ex else "direct"
        v = coulomb_sum(A, zhi, ex) - coulomb_sum(A, zlo, ex)
        val[(tag, A)] = v
        for dn, d in D.items():
            row[f"{tag}[{dn}]_err_pct"] = s(100 * (alpha_hc * mp.sqrt(2) / d * v / cmp_ - 1), 6)
    rows.append(row)
    print(row)
c3 = bsplit(1, 2, 3)
cfree, dev = [], {"HF": [], "direct": []}
for lbl, zlo, zhi, A in PAIRS[1:]:
    rc = (CDE_14 if A == 14 else bsplit(zlo, zhi, A)) / c3
    r = {"pair": lbl}
    for tag in dev:
        x = val[(tag, A)] / val[(tag, 3)] / rc
        r[tag + "_rho_over_cmp"] = s(x, 6)
        if A != 14:
            dev[tag].append(abs(x - 1))
    cfree.append(r)
    print(r)
med = {k: sorted(v)[len(v) // 2] for k, v in dev.items()}
E12 = {"HF": mpf("0.5476"), "direct": mpf("0.1713")}
print("median", {k: s(v, 4) for k, v in med.items()}, " P13b", med["direct"] < E12["direct"], " P13c", med["HF"] > E12["HF"])
(HERE / "coulomb-graph-capacitance.witness.json").write_text(json.dumps(q0_stamped({
    "schema": "qou-probe-witness", "scriptFile": "coulomb_graph_capacitance_probe.py", "issue": 10973,
    "q0": Q_50_DIGIT_STR, "dps": DPS,
    "data": {"absolute_rows": rows, "c_free_rows": cfree, "median_c_free": {k: s(v) for k, v in med.items()},
             "P13b_direct_below_E12": med["direct"] < E12["direct"], "P13c_HF_above_E12": med["HF"] > E12["HF"], "checks": CHECKS}}, "proton"), indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")
