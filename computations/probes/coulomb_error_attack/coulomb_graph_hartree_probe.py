#!/usr/bin/env python3
# polynomial_q_not_applicable: archimedean graph-Coulomb probe at proton-pinned q_0.
"""E11 of issue #10973 (preregistration.md, addendum E11): electric graph + representation block.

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


def ground_mode(A):
    st = sites[:A]
    L = mp.matrix(A, A)
    for i in range(A):
        L[i, i] = 12
        for j in range(A):
            if i != j and tuple(st[i][k] - st[j][k] for k in range(3)) in NN:
                L[i, j] = -1
    E, V = mp.eigsy(L)
    i0 = min(range(A), key=lambda i: E[i])
    a = [V[r, i0] for r in range(A)]
    n2 = mp.fsum(x * x for x in a)
    return E[i0], [x * x / n2 for x in a]


lam, rho, hartree = {}, {}, {}
for A in sorted({p[3] for p in PAIRS}):
    lam[A], rho[A] = ground_mode(A)
    st = sites[:A]
    hartree[A] = mp.fsum(rho[A][i] * rho[A][j] * kern(tuple(st[i][k] - st[j][k] for k in range(3)))
                         for i in range(A) for j in range(A) if i != j) / 2
check("ground mode density sums to 1", all(abs(mp.fsum(rho[A]) - 1) < mpf(10) ** -20 for A in rho))

D = {"lambda_bar_pi": lam_pi, "q0^2 lambda_bar_pi": Q0 ** 2 * lam_pi}
rows = []
for lbl, zlo, zhi, A in PAIRS:
    cmp_ = CDE_14 if A == 14 else bsplit(zlo, zhi, A)
    dz = zhi * (zhi - 1) - zlo * (zlo - 1)
    num_f = alpha_hc * (zhi * (zhi - 1) * f_derived(A, zhi) - zlo * (zlo - 1) * f_derived(A, zlo))
    row = {"pair": lbl, "A": A, "cmp_MeV": s(cmp_), "R_Q_bond": s(1 / mp.sqrt(lam[A]))}
    for dn, d in D.items():
        R = mp.pi * mp.sqrt(2) * d / mp.sqrt(lam[A])               # H1 radius
        h1 = num_f / (mp.sqrt(mpf(3) / 5) * R)
        h2 = alpha_hc * mp.sqrt(2) / d * dz * hartree[A]
        row[f"H1[{dn}]_err_pct"] = s(100 * (h1 / cmp_ - 1), 6)
        row[f"H2[{dn}]_err_pct"] = s(100 * (h2 / cmp_ - 1), 6)
    rows.append(row)

base = {k: None for k in ("H1", "H2")}
cfree = []
d0 = D["lambda_bar_pi"]
def val(kind, lbl, zlo, zhi, A):
    dz = zhi * (zhi - 1) - zlo * (zlo - 1)
    if kind == "H2":
        return dz * hartree[A]
    return (zhi * (zhi - 1) * f_derived(A, zhi) - zlo * (zlo - 1) * f_derived(A, zlo)) * mp.sqrt(lam[A])
v3 = {k: val(k, *PAIRS[0]) for k in base}
c3 = bsplit(1, 2, 3)
dev = {k: [] for k in base}
for p in PAIRS[1:]:
    lbl, zlo, zhi, A = p
    rc = (CDE_14 if A == 14 else bsplit(zlo, zhi, A)) / c3
    r = {"pair": lbl}
    for k in base:
        x = val(k, *p) / v3[k] / rc
        r[k + "_rho_over_cmp"] = s(x, 6)
        if A != 14:
            dev[k].append(abs(x - 1))
    cfree.append(r)
med = {k: sorted(v)[len(v) // 2] for k, v in dev.items()}
h2_rows = [mpf(r["H2_rho_over_cmp"]) for r in cfree if r["pair"] != "14C/14N(T=1)"]
mono = all(a > b for a, b in zip(h2_rows, h2_rows[1:])) or all(a < b for a, b in zip(h2_rows, h2_rows[1:]))
h2a = (not mono) and med["H2"] < mpf("0.12")
h2b = abs(mpf(rows[0]["H2[q0^2 lambda_bar_pi]_err_pct"])) < 20
for r in rows:
    print(r)
for r in cfree:
    print(r)
print("median c-free |rho/rho_cmp-1|", {k: s(v, 4) for k, v in med.items()}, " H2a", h2a, " H2b", h2b)
for n, ok in CHECKS:
    print(("PASS " if ok else "FAIL ") + n)
(HERE / "coulomb-graph-hartree.witness.json").write_text(json.dumps(q0_stamped({
    "schema": "qou-probe-witness", "scriptFile": "coulomb_graph_hartree_probe.py", "issue": 10973,
    "q0": Q_50_DIGIT_STR, "dps": DPS,
    "data": {"absolute_rows": rows, "c_free_rows": cfree, "median_c_free": {k: s(v) for k, v in med.items()},
             "H2a_flat_within_12pct_held": h2a, "H2b_3H_within_20pct_held": h2b,
             "H2c": "d not derived; d = q0^2 lambda_bar_pi is #11007's Conditional row (post hoc per #10932)",
             "hartree_sum_D3_units": {A: s(v) for A, v in hartree.items()},
             "checks": [{"name": n, "pass": ok} for n, ok in CHECKS]}}, "proton"), indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")
sys.exit(0 if all(ok for _, ok in CHECKS) else 1)
