"""Law S: one Jackson-lattice length for the Coulomb shape AND radius (p-shell).
Preregistered in preregistration.md (same directory, committed first). mpmath 60 dps,
proton pin. AME splits appear in comparison columns only."""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p_ in (COMP / "substrate", COMP, COMP / "probes", COMP / "probes" / "coulomb_pshell_shape"):
    sys.path.insert(0, str(p_))
from coulomb_shape_factor_qbessel_probe import (  # noqa: E402
    hahn_exton_on_lattice, shell_f, shell_f_double_sum)
from types import SimpleNamespace  # noqa: E402

from coulomb_energy import alpha_em_hbar_c_mev_fm, LAMBDA_BAR_PI_FM  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402
q0 = Q_MP
p = 1 / q0
aHc = alpha_em_hbar_c_mev_fm()
c = q0 ** 2
STEP = Q_50_DIGIT_STR
TAIL = mp.mpf(10) ** -25


def _orbital(nu, n_shift):
    """Copied verbatim from coulomb_pshell_shape_probe.orbital (that module exits at import)."""
    out = {}
    kmin = -2
    small = 0
    while small < 4:
        kmin -= 1
        w = p ** (2 * kmin) * hahn_exton_on_lattice(nu, kmin + n_shift, STEP) ** 2
        small = small + 1 if w < TAIL ** 2 else 0
    kmax = int(mp.ceil(2 * mp.log(TAIL) / ((2 + 2 * nu) * mp.log(p)))) + 5 - n_shift
    for k in range(kmin, kmax + 1):
        out[k] = p ** (2 * k) * hahn_exton_on_lattice(nu, k + n_shift, STEP) ** 2
    tot = mp.fsum(out.values())
    return {k: v / tot for k, v in out.items()}


def _mixed_f(Z, rho_s, rho_p):
    """Copied verbatim from coulomb_pshell_shape_probe.mixed_f."""
    ns, np_ = min(Z, 2), max(Z - 2, 0)
    keys = sorted(set(rho_s) | set(rho_p))
    rs = [p ** k for k in keys]
    ws = [(ns * rho_s.get(k, 0) + np_ * rho_p.get(k, 0)) / Z for k in keys]
    return shell_f(rs, ws)[0], shell_f_double_sum(rs, ws)


ps = SimpleNamespace(orbital=_orbital, mixed_f=_mixed_f)
three5 = mp.mpf(3) / 5


def rho_sq(Z, rho_s, rho_p):
    ns, np_ = min(Z, 2), max(Z - 2, 0)
    keys = set(rho_s) | set(rho_p)
    return mp.fsum((ns * rho_s.get(k, 0) + np_ * rho_p.get(k, 0)) / Z * p ** (2 * k) for k in keys)


def f_of(Z, rho_s, rho_p):
    return ps.mixed_f(Z, rho_s, rho_p)[0] if Z >= 3 else ps.mixed_f(2, rho_s, {})[0]


rho_s = ps.orbital(mp.mpf(1) / 2, 0)
R3 = mp.sqrt(three5) * c * LAMBDA_BAR_PI_FM * mp.mpf(3) ** (mp.mpf(1) / 3)   # anchor
L = R3 / mp.sqrt(rho_sq(2, rho_s, {}))

AME = [("3H/3He", 3, 1, "0.763750"), ("7Li/7Be", 7, 3, "1.643920"), ("11B/11C", 11, 5, "2.763600"),
       ("13C/13N", 13, 6, "3.003000"), ("15N/15O", 15, 7, "3.536700")]


def EC(Z, f, r):
    return f * Z * (Z - 1) * aHc / r if Z >= 2 else mp.mpf(0)


out = {"anchor_R3_rms_fm": mp.nstr(R3, 20), "L_fm": mp.nstr(L, 20), "variants": {}}
checks = []
slopes = {}
for n_p in (0, 1, -1):
    rho_p = ps.orbital(mp.mpf(3) / 2, n_p)
    ratio_ps = mp.sqrt(mp.fsum(v * p ** (2 * k) for k, v in rho_p.items()) / rho_sq(2, rho_s, {}))
    rows = {}
    for name, A, Zl, d in AME:
        Zh = Zl + 1
        fl, fh = f_of(Zl, rho_s, rho_p), f_of(Zh, rho_s, rho_p)
        rl, rh = L * mp.sqrt(rho_sq(Zl, rho_s, rho_p)), L * mp.sqrt(rho_sq(Zh, rho_s, rho_p))
        S_own = EC(Zh, fh, rh) - EC(Zl, fl, rl)
        S_low = EC(Zh, fh, rl) - EC(Zl, fl, rl)
        Rv = mp.sqrt(three5) * c * LAMBDA_BAR_PI_FM * mp.mpf(A) ** (mp.mpf(1) / 3)
        V = EC(Zh, fh, Rv) - EC(Zl, fl, Rv)
        dB = mp.mpf(d)
        rows[name] = {"A": A, "r_rms_lo_fm": mp.nstr(rl, 8), "r_rms_hi_fm": mp.nstr(rh, 8),
                      "r_rms_volume_law_fm": mp.nstr(Rv, 8),
                      "S_own_MeV": mp.nstr(S_own, 10), "S_lowZ_radius_MeV": mp.nstr(S_low, 10),
                      "volume_law_MeV": mp.nstr(V, 10), "AME_MeV_comparison": d,
                      "S_own_pct": mp.nstr(100 * (S_own / dB - 1), 5),
                      "S_low_pct": mp.nstr(100 * (S_low / dB - 1), 5),
                      "volume_pct": mp.nstr(100 * (V / dB - 1), 5)}
    # drift slopes over A = 3..15 (least squares of ln(pred/AME) on ln A)
    def slope(key):
        xs = [mp.log(r["A"]) for r in rows.values()]
        ys = [mp.log(1 + mp.mpf(r[key]) / 100) for r in rows.values()]
        xm, ym = mp.fsum(xs) / len(xs), mp.fsum(ys) / len(ys)
        return mp.fsum((x - xm) * (y - ym) for x, y in zip(xs, ys)) / mp.fsum((x - xm) ** 2 for x in xs)
    sl = {"S_own": slope("S_own_pct"), "volume": slope("volume_pct")}
    out["variants"][f"n_p={n_p}"] = {"rho_p_over_rho_s": mp.nstr(ratio_ps, 12), "rows": rows,
                                     "drift_slope": {k: mp.nstr(v, 8) for k, v in sl.items()}}
    slopes[n_p] = sl
    print(f"\n== n_p = {n_p}   rho_p/rho_s = {mp.nstr(ratio_ps, 8)}   L = {mp.nstr(L, 8)} fm")
    print(f"{'pair':9s} {'r_lo':>7s} {'r_hi':>7s} {'r_vol':>7s} {'S_own%':>8s} {'S_low%':>8s} {'vol%':>8s}")
    for name, r in rows.items():
        print(f"{name:9s} {r['r_rms_lo_fm'][:6]:>7s} {r['r_rms_hi_fm'][:6]:>7s} {r['r_rms_volume_law_fm'][:6]:>7s}"
              f" {r['S_own_pct'][:7]:>8s} {r['S_low_pct'][:7]:>8s} {r['volume_pct'][:7]:>8s}")
    print("drift slope d ln(pred/AME)/d ln A:", {k: mp.nstr(v, 5) for k, v in sl.items()})

prim = out["variants"]["n_p=0"]
checks.append(("anchor: S reproduces volume law at A=3", abs(mp.mpf(prim["rows"]["3H/3He"]["S_own_pct"]) - mp.mpf(prim["rows"]["3H/3He"]["volume_pct"])) < mp.mpf("1e-3")))
pr = {}
pr["P1 rho_p/rho_s > 1"] = mp.mpf(prim["rho_p_over_rho_s"]) > 1
pshell = [r for n, r in prim["rows"].items() if r["A"] > 3]
pr["P2 S over-predicts every p-shell split by +10..+40 %"] = all(10 <= mp.mpf(r["S_own_pct"]) <= 40 for r in pshell)
pr["P2b volume law under-predicts A=11,13,15"] = all(mp.mpf(r["volume_pct"]) < 0 for r in pshell if r["A"] >= 11)
pr["P3 slope negative (volume), positive (S)"] = slopes[0]["volume"] < 0 < slopes[0]["S_own"]
rp = [mp.mpf(out["variants"][f"n_p={k}"]["rho_p_over_rho_s"]) for k in (1, 0, -1)]
pr["P4 n_p=+-1 moves rho_p by about q0^-+1 (within 5 %)"] = abs(rp[0] / rp[1] * q0 - 1) < mp.mpf("0.05") and abs(rp[2] / rp[1] / q0 - 1) < mp.mpf("0.05")
print()
for n, ok in checks:
    print(("PASS " if ok else "FAIL ") + n)
for n, ok in pr.items():
    print(("HELD " if ok else "MISSED ") + n)
out["checks"] = {n: bool(v) for n, v in checks}
out["predictions"] = {n: bool(v) for n, v in pr.items()}
out["q0Anchor"], out["q0Value"], out["mp_dps"] = "proton", Q_50_DIGIT_STR, 60
from qou_substrate.witness import atomic_write_json  # noqa: E402
atomic_write_json(HERE / "coulomb-same-lattice-radius.result.json", out, default=str)
sys.exit(0 if all(v for _, v in checks) else 1)
