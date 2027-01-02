#!/usr/bin/env python3
"""Shell and Coulomb attribution of the production binding residual (bean qou-jn4w).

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

mp.dps = 40
MAGIC = [2, 8, 20, 28, 50, 82, 126]
from q_parameter import Q_MP as Q0  # noqa: E402  proton pin
from qou_substrate.constants import M_P_MEV_STR  # noqa: E402
M_NUCLEON_MEV = mp.mpf(M_P_MEV_STR)  # unit for hbar^2/m only (CODATA m_p)


# ---------------------------------------------------------------- data
INPUT_SHA = None  # commit whose inputs this run reads; None = the live tree


def pin_inputs(sha, coulomb=True):
    """Read the mass table, AME2020 and (unless coulomb=False) coulomb_energy as at commit
    `sha` (owner ruling 2026-12-27: a preregistered probe re-runs on the inputs of its
    registered run)."""
    global INPUT_SHA, ce
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    import pinned_inputs  # noqa: E402
    INPUT_SHA = sha
    if coulomb:
        ce = pinned_inputs.module_at(sha, "computations/coulomb_energy.py", "coulomb_energy_pinned",
                                     pinned_inputs.COULOMB_DATA)


def load_rows():
    """Production B_pred_MeV from the mass table; AME2020 binding from data/ame2020.json
    (measured, not estimated). Same measured set as binding_error_anatomy."""
    if INPUT_SHA is None:
        w = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())
    else:
        sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
        import pinned_inputs  # noqa: E402
        w = json.loads(pinned_inputs.text_at(INPUT_SHA, "computations/mass-table-comprehensive.witness.json"))
    pred = {(r["Z"], r["N"]): r for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None}
    if INPUT_SHA is None:
        ame_text = (COMP / "data" / "ame2020.json").read_text()
    else:
        ame_text = pinned_inputs.text_at(INPUT_SHA, "computations/data/ame2020.json")
    ame = json.loads(ame_text, parse_float=str)["entries"]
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


# ---------------------------------------------------------------- main
REGISTERED_INPUTS = "98fa665d33b20aa27e843eb419a2c736be4793ba"  # commit of the registered run (owner ruling 2026-12-27)


def main():
    # coulomb_energy stays live: this probe already asks it for the registered radius
    # (cell="one", the old c = 1), which the module at the registration commit cannot take.
    pin_inputs(REGISTERED_INPUTS, coulomb=False)
    rows = load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [smooth_basis(r) for r in heavy]
    coef = lstsq(X, res)
    fit = [mp.fsum(c * x for c, x in zip(coef, xr)) for xr in X]
    rt = [a - b for a, b in zip(res, fit)]
    out = {"n_rows_all": len(rows), "n_rows_A_ge_16": len(heavy),
           "raw_rms_MeV": rms(res), "detrended_rms_MeV": rms(rt),
           "detrend_coef": dict(zip(["A", "A^2/3", "(N-Z)^2/A", "Z(Z-1)/A^1/3"], coef))}

    # D1 binned
    def binned(key):
        b = {}
        for r, x in zip(heavy, rt):
            d = min(magic_dist(r[key]), 4)
            b.setdefault(d, []).append(x)
        return {d: (len(v), mean(v)) for d, v in sorted(b.items())}

    bz, bn = binned("Z"), binned("N")
    out["binned_Z"], out["binned_N"] = bz, bn
    p1 = bz[0][1] < bz[4][1] and bn[0][1] < bn[4][1]

    # D2 exchange
    ok_sym, kex = exchange_coefficient_exact()
    pb = next(r for r in rows if r["Z"] == 82 and r["N"] == 126)
    dpb = coulomb_direct_exchange(82, 208, kex) - coulomb_production_ball(82, 208)
    errs_old, errs_new, d_all = [], [], []
    for r in rows:
        dC = 0 if r["A"] <= 16 else coulomb_direct_exchange(r["Z"], r["A"], kex) - coulomb_production_ball(r["Z"], r["A"])
        d_all.append(dC)
        errs_old.append(abs(r["Bp"] - r["Ba"]) / r["Ba"] * 100)
        errs_new.append(abs(r["Bp"] - dC - r["Ba"]) / r["Ba"] * 100)
    dmean = mean(errs_new) - mean(errs_old)
    p2 = (-10 < dpb < -3) and abs(dmean) < mp.mpf("0.5")
    # exchange shape on detrended residual: its own regression coefficient (diagnostic)
    xs = [-(mp.mpf(r["Z"]) ** (mp.mpf(4) / 3)) / mp.cbrt(r["A"]) for r in heavy]
    kfit = mp.fsum(a * b for a, b in zip(xs, rt)) / mp.fsum(a * a for a in xs)
    out["D2"] = dict(exchange_coef_symbolic_ok=ok_sym, k_ex=kex, dC_Pb208_MeV=dpb,
                     mean_err_pct_old=mean(errs_old), mean_err_pct_new=mean(errs_new),
                     dmean_pp=dmean, Pb208_B_AME=pb["Ba"], Pb208_B_pred=pb["Bp"],
                     detrended_coef_on_minus_Z43_over_A13=kfit)

    # D3 HO shell correction
    lv0 = levels()
    plateau = {}
    for g in (mp.mpf("1.0"), mp.mpf("1.2"), mp.mpf("1.4")):
        plateau[str(g)] = {n: strutinsky_dE(lv0, n, g) for n in (8, 20, 28, 40, 50, 82, 126)}
    dB, cacheHO = shell_dB(heavy, lv0, mp.mpf("1.2"))

    def band_effect(dB):
        new = [a - b for a, b in zip(rt, dB)]  # residual r~ - dB (B_pred + dB)
        light = [i for i, r in enumerate(heavy) if r["A"] <= 40]
        hv = [i for i, r in enumerate(heavy) if r["A"] > 40]
        return dict(
            rms_light_before=rms([rt[i] for i in light]), rms_light_after=rms([new[i] for i in light]),
            rms_heavy_before=rms([rt[i] for i in hv]), rms_heavy_after=rms([new[i] for i in hv]),
            best_scale=mp.fsum(a * b for a, b in zip(rt, dB)) / mp.fsum(b * b for b in dB),
            corr=mp.fsum(a * b for a, b in zip(rt, dB)) / mp.sqrt(mp.fsum(a * a for a in rt) * mp.fsum(b * b for b in dB)))

    # sign: r~ = B_pred - B_AME (after detrend); adding dB to B_pred changes r~ by +dB
    def band_effect_add(dB):
        e = band_effect([-x for x in dB])
        return e

    d3 = band_effect_add(dB)
    p3 = d3["rms_light_after"] < d3["rms_light_before"] and not (d3["rms_heavy_after"] < d3["rms_heavy_before"])
    out["D3"] = dict(effect=d3, plateau=plateau, hbar_omega_A208=hbar_omega(208), hbar_omega_A16=hbar_omega(16),
                     dE_closures={n: cacheHO.get(n) for n in (2, 8, 20, 28, 40, 50, 70, 82, 112, 126) if n in cacheHO})

    # D4 band
    band = {}
    all_improve = True
    for C in (mp.mpf("-0.06"), -mp.log(Q0), mp.mpf("-0.15"), mp.mpf("-0.195")):
        for D in (mp.mpf(0), mp.mpf("-0.02")):
            lv = levels(C, D)
            dBb, cache = shell_dB(heavy, lv, mp.mpf("1.2"))
            eff = band_effect_add(dBb)
            band[f"C={mp.nstr(C, 6)},D={mp.nstr(D, 3)}"] = dict(
                effect=eff, dE_magic={n: cache.get(n) for n in (28, 50, 82, 126) if n in cache})
            if not eff["rms_heavy_after"] < eff["rms_heavy_before"]:
                all_improve = False
    out["D4"] = band
    p4 = all_improve
    out["predictions"] = dict(P1=p1, P2=p2, P3=p3, P4=p4)
    return out


def _fmt(o):
    if isinstance(o, dict):
        return {str(k): _fmt(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [_fmt(v) for v in o]
    if isinstance(o, mp.mpf):
        return mp.nstr(o, 12)
    return o


if __name__ == "__main__":
    o = _fmt(main())
    for k, v in o.items():
        print(k, v)
    w = WitnessBuilder("shell-coulomb-attribution", engine="mpmath")
    w.set_description("Shell and Coulomb attribution of the production binding residual "
                      "(bean qou-jn4w). Diagnostic detrend plus derived Coulomb exchange and "
                      "Strutinsky shell corrections; nothing wired. Preregistered.")
    w.add_parameter("q0", mp.nstr(Q0, 20))
    for k, v in o.items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, o["predictions"], Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md")
    w.save()
