#!/usr/bin/env python3
"""Shared Strutinsky / residual helpers copied verbatim from
computations/probes/shell_coulomb_attribution/shell_coulomb_attribution_probe.py (PR #11271,
not yet on main) so this probe is self-contained. Original docstring:

Shell and Coulomb attribution of the production binding residual (bean qou-jn4w).

Preregistered in PREREGISTRATION.md (same directory) before the first run.

D1  detrend r = B_pred - B_AME on smooth shapes (diagnostic), bin by magic distance.
D2  Hartree-Fock exchange of a uniform proton gas (derived, no free parameter).
D3  harmonic-oscillator Strutinsky shell correction with hbar*omega from the corpus radius.
D4  HO + framing spin-orbit band (strength not derived, every band point reported).

AME2020 binding enters only as the comparison boundary. All arithmetic is mpmath mpf.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

from mpmath import mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    if str(p) not in sys.path:
        sys.path.insert(0, str(p))

import coulomb_energy as ce  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
MAGIC = [2, 8, 20, 28, 50, 82, 126]
from q_parameter import Q_MP as Q0  # noqa: E402  proton pin
from qou_substrate.constants import M_P_MEV_STR  # noqa: E402
M_NUCLEON_MEV = mp.mpf(M_P_MEV_STR)  # unit for hbar^2/m only (CODATA m_p)


# ---------------------------------------------------------------- data
def load_rows():
    """Production B_pred_MeV from the mass table; AME2020 binding from data/ame2020.json
    (measured, not estimated). Same measured set as binding_error_anatomy."""
    w = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())
    pred = {(r["Z"], r["N"]): r for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None}
    ame = json.loads((COMP / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]
    out = []
    for e in ame:
        Z, A = int(e["Z"]), int(e["A"])
        N = A - Z
        if A < 2 or e.get("binding_energy_per_A_estimated") or (Z, N) not in pred:
            continue
        r = pred[(Z, N)]
        out.append(dict(Z=Z, N=N, A=A, Bp=mp.mpf(r["B_pred_MeV"]),
                        Ba=mp.mpf(str(e["binding_energy_total_keV"])) / 1000))
    return out


def magic_dist(n):
    return min(abs(n - m) for m in MAGIC)


# ---------------------------------------------------------------- least squares (mpf)
def lstsq(X, y):
    k = len(X[0])
    G = mp.matrix(k, k)
    b = mp.matrix(k, 1)
    for row, yi in zip(X, y):
        for i in range(k):
            b[i] += row[i] * yi
            for j in range(k):
                G[i, j] += row[i] * row[j]
    c = mp.lu_solve(G, b)
    return [c[i] for i in range(k)]


def smooth_basis(r):
    A, Z, N = mp.mpf(r["A"]), mp.mpf(r["Z"]), mp.mpf(r["N"])
    return [A, A ** (mp.mpf(2) / 3), (N - Z) ** 2 / A, Z * (Z - 1) / A ** (mp.mpf(1) / 3)]


def rms(v):
    return mp.sqrt(mp.fsum(x * x for x in v) / len(v)) if v else mp.mpf(0)


def mean(v):
    return mp.fsum(v) / len(v) if v else mp.mpf("nan")


# ---------------------------------------------------------------- D2 exchange
def exchange_coefficient_exact():
    import sympy as sp
    lhs = sp.Rational(3, 4) * (3 / sp.pi) ** sp.Rational(1, 3) * (3 / (4 * sp.pi)) ** sp.Rational(1, 3)
    rhs = sp.Rational(3, 4) * (3 / (2 * sp.pi)) ** sp.Rational(2, 3)
    return sp.simplify(lhs - rhs) == 0, mp.mpf(3) / 4 * (3 / (2 * mp.pi)) ** (mp.mpf(2) / 3)


def coulomb_direct_exchange(Z, A, kex):
    if Z < 1:
        return mp.mpf(0)
    e2 = ce.alpha_em_hbar_c_mev_fm()
    R = ce.nuclear_radius_fm(A, cell="one")
    Z = mp.mpf(Z)
    return (mp.mpf(3) / 5 * Z * Z - kex * Z ** (mp.mpf(4) / 3)) * e2 / R


def coulomb_production_ball(Z, A):
    if Z < 2:
        return mp.mpf(0)
    e2 = ce.alpha_em_hbar_c_mev_fm()
    R = ce.nuclear_radius_fm(A, cell="one")
    return mp.mpf(3) / 5 * Z * (Z - 1) * e2 / R


# ---------------------------------------------------------------- D3/D4 Strutinsky
def levels(C=mp.mpf(0), D=mp.mpf(0), Nmax=12):
    out = []
    for n in range(Nmax + 1):
        for l in range(n % 2, n + 1, 2):
            if C == 0:
                out.append((mp.mpf(n) + mp.mpf(3) / 2 + D * l * (l + 1), 2 * (2 * l + 1)))
                continue
            for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                ls = mp.mpf(l) / 2 if tj2 == 2 * l + 1 else -mp.mpf(l + 1) / 2
                out.append((mp.mpf(n) + mp.mpf(3) / 2 + D * l * (l + 1) + C * ls, tj2 + 1))
    out.sort(key=lambda t: t[0])
    return out


def _Ik(t, kmax=5):
    e = mp.exp(-t * t)
    I = [mp.sqrt(mp.pi) / 2 * (1 + mp.erf(t)), -e / 2]
    for k in range(2, kmax + 1):
        I.append(mp.mpf(k - 1) / 2 * I[k - 2] - t ** (k - 1) * e / 2)
    return I


# P_M(x) = generalised Laguerre L_M^{1/2}(x): coefficients in x
LAG = {1: [mp.mpf(3) / 2, mp.mpf(-1)], 2: [mp.mpf(15) / 8, mp.mpf(-5) / 2, mp.mpf(1) / 2]}


def _cum(t, M):
    """(int_{-inf}^t f, int_{-inf}^t u f) for f = pi^{-1/2} e^{-u^2} P_M(u^2)."""
    I = _Ik(t)
    c = LAG[M]
    n0 = mp.fsum(c[j] * I[2 * j] for j in range(len(c))) / mp.sqrt(mp.pi)
    n1 = mp.fsum(c[j] * I[2 * j + 1] for j in range(len(c))) / mp.sqrt(mp.pi)
    return n0, n1


def strutinsky_dE(lv, npart, gamma, M=2):
    if npart == 0:
        return mp.mpf(0)
    # exact sum
    left, Ssum = npart, mp.mpf(0)
    for e, d in lv:
        take = min(d, left)
        Ssum += take * e
        left -= take
        if left == 0:
            break

    def Ntil(lam):
        return mp.fsum(d * _cum((lam - e) / gamma, M)[0] for e, d in lv)

    lo, hi = lv[0][0] - 6 * gamma, lv[-1][0]
    for _ in range(200):
        mid = (lo + hi) / 2
        if Ntil(mid) < npart:
            lo = mid
        else:
            hi = mid
        if hi - lo < mp.mpf(10) ** (-25):
            break
    lam = (lo + hi) / 2
    Et = mp.mpf(0)
    for e, d in lv:
        n0, n1 = _cum((lam - e) / gamma, M)
        Et += d * (e * n0 + gamma * n1)
    return Ssum - Et


def hbar_omega(A):
    hb2m = ce.HBAR_C_MEV_FM ** 2 / M_NUCLEON_MEV
    r0 = ce.LAMBDA_BAR_PI_FM
    return mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * hb2m / r0 ** 2 / mp.cbrt(A)


def shell_dB(rows, lv, gamma, M=2):
    cache = {}

    def dE(n):
        if n not in cache:
            cache[n] = strutinsky_dE(lv, n, gamma, M)
        return cache[n]

    return [-hbar_omega(r["A"]) * (dE(r["Z"]) + dE(r["N"])) for r in rows], cache


