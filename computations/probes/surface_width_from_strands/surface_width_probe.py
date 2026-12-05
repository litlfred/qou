#!/usr/bin/env python3
"""Surface width σ from the strands (bean qou-fcct). See PREREGISTRATION.md (committed first).

Charge density = FCC core R0 = c_fcc·λ̄_π·A^{1/3} folded with the unit Yukawa kernel of range
a = λ̄_π/k (k crossing strands per bond; production k = 2). Coulomb energy exact from the
folded density. No anchor: c_eff(3) is a prediction compared with the Conditional q0².
AME2020 is the comparison boundary only. mpmath throughout.
"""
from __future__ import annotations
import json
import sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402

_HERE = Path(__file__).resolve().parent
_SIB = _HERE.parent / "coulomb_alpha_one_radius"
sys.path.insert(0, str(_SIB))
import coulomb_alpha_one_radius_probe as P  # noqa: E402
mp = P.mp


def selfenergy_ball_yukawa(R, a):
    """(1/π)∫|F(k)|² dk, F = 3 j1(kR)/(kR) / (1 + k²a²); equals E_C/(Z²e²) in units of 1/λ̄."""
    def f(k):
        x = k * R
        j1x = (mp.sin(x) - x * mp.cos(x)) / x ** 3 if x > mp.mpf("1e-8") else mp.mpf(1) / 3 - x ** 2 / 30
        return (3 * j1x) ** 2 / (1 + (k * a) ** 2) ** 2
    return mp.quad(f, [0, 1 / R, 10 / R, 50 / R, mp.inf]) / mp.pi


def med(v):
    s = sorted(abs(x) for x in v)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    two, three, four = (mp.mpf(k) for k in (2, 3, 4))
    cfcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / two
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    ceff = lambda A, a: mp.mpf(3) / 5 / (selfenergy_ball_yukawa(cfcc * mp.cbrt(A), a) * mp.cbrt(A))  # noqa: E731
    out = {"id": "surface-width-from-strands", "prereg": "PREREGISTRATION.md",
           "q0": mp.nstr(q0, 30), "q0_sq": mp.nstr(q0 ** 2, 20), "c_fcc": mp.nstr(cfcc, 20),
           "lambda_bar_pi_fm": mp.nstr(lam, 10), "k": {}}
    for k in (1, 2, 3):
        a = 1 / mp.mpf(k)
        c3 = ceff(3, a)
        rms3 = mp.sqrt(cfcc ** 2 + 10 * a ** 2 / mp.cbrt(3) ** 2)
        rows, errs = [], []
        for nm, z1, z2, A in P.MIR.PAIRS:
            split = P.MIR.split_ame(z1, z2, A)
            d1 = mp.mpf(P.CE.mirror_displacement_mev(z2, z1, A))
            c = ceff(A, a)
            e = d1 / c / split - 1
            errs.append(e)
            rows.append({"pair": nm, "A": A, "c_eff": mp.nstr(c, 10), "err": mp.nstr(e, 8)})
        out["k"][str(k)] = {"range_over_lam": mp.nstr(a, 6), "range_fm": mp.nstr(a * lam, 8),
                            "helm_equiv_sigma_fm": mp.nstr(mp.sqrt(2) * a * lam, 8),
                            "c_eff_3": mp.nstr(c3, 12), "c_rms_equiv_3": mp.nstr(rms3, 12),
                            "c_eff_3_over_q0sq_minus_1": mp.nstr(c3 / q0 ** 2 - 1, 8),
                            "mirror": rows, "median_abs": mp.nstr(med(errs), 8)}
        print(f"k={k} a={mp.nstr(a*lam,4)} fm  c_eff(3)={mp.nstr(c3,6)} (rms-eq {mp.nstr(rms3,6)})  "
              f"vs q0²={mp.nstr(q0**2,6)}: {mp.nstr(100*(c3/q0**2-1),4)}%  median {mp.nstr(100*med(errs),4)}%")
        for r in rows:
            print(f"   {r['pair']:<9} c_eff {mp.nstr(mp.mpf(r['c_eff']),5)}  err {mp.nstr(100*mp.mpf(r['err']),4)}%")
    k2, k1, k3 = out["k"]["2"], out["k"]["1"], out["k"]["3"]
    r = lambda s: mp.mpf(s)  # noqa: E731
    out["checks"] = {
        "P1_k2_c3_within_10pct_of_q0sq": bool(abs(r(k2["c_eff_3_over_q0sq_minus_1"])) < mp.mpf("0.10")),
        "P2_k1_over_30pct_and_k3_under_minus5pct": bool(r(k1["c_eff_3_over_q0sq_minus_1"]) > mp.mpf("0.30")
                                                       and r(k3["c_eff_3_over_q0sq_minus_1"]) < mp.mpf("-0.05")),
        "P3_k2_median_below_7p8pct": bool(r(k2["median_abs"]) < mp.mpf("0.078")),
        "P4_k2_A_ge_23_within_5pct": all(abs(r(x["err"])) <= mp.mpf("0.05") for x in k2["mirror"] if x["A"] >= 23),
        "P5_k2_helm_sigma_le_1p0fm_range": bool(r(k2["helm_equiv_sigma_fm"]) <= mp.mpf("1.05")),
    }
    print(json.dumps(out["checks"], indent=1))
    (_HERE / "surface-width-from-strands.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
