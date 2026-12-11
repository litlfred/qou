"""Beta- Q by difference-then-scale diagnostic. Prereg: PREREGISTRATION.md.

Exact: inputs are Fractions of their recorded decimal strings; every statistic is a rational. The one square
root (the correlation r = sxy / sqrt(sxx syy)) is taken at display as an integer square root to 30 digits.
"""
import json, os, sys, random
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from _exact_data import load_rows, measured_set, F, median, show, signed_sqrt
from qou_substrate.witness import atomic_write_json


def corr(x, y):
    n = len(x); mx = sum(x) / n; my = sum(y) / n
    sxy = sum((a - mx) * (b - my) for a, b in zip(x, y)); sx = sum((a - mx) ** 2 for a in x); sy = sum((b - my) ** 2 for b in y)
    r2 = sxy ** 2 / (sx * sy)
    return signed_sqrt(r2 if sxy >= 0 else -r2)


def q(xs, p):
    s = sorted(xs); return s[min(len(s) - 1, int(p * len(s)))]


def main():
    rows = load_rows(); meas, bame = measured_set()
    T = []
    for (A, Z), r in rows.items():
        s = rows.get((A, Z + 1))
        if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame:
            continue
        b0, b1 = bame[(A, Z)], bame[(A, Z + 1)]
        m0, m1 = F(r["B_pred_MeV"]), F(s["B_pred_MeV"])
        T.append(dict(A=A, Z=Z, q=meas[(A, Z)], b0=b0, b1=b1, m0=m0, m1=m1,
                      e0=(m0 - b0) / b0, e1=(m1 - b1) / b1, dme=m1 - m0, dbe=b1 - b0))
    out = dict(n=len(T), bands={})
    random.seed(0)
    for lo, hi in [(1, 20), (20, 60), (60, 150), (150, 400)]:
        S = [t for t in T if lo <= t["A"] < hi]
        if len(S) < 5:
            continue
        e0 = [t["e0"] for t in S]; e1 = [t["e1"] for t in S]
        med_e = median([abs(x) for x in e0 + e1])
        med_de = median([abs(t["e1"] - t["e0"]) for t in S])
        amp = median([t["b1"] / t["q"] for t in S])
        k = [t["dme"] / t["dbe"] for t in S]
        km = median(k); iqr = q(k, .75) - q(k, .25)
        sign = sum(1 for t in S if t["dme"] * t["dbe"] < 0) / len(S)
        err_raw = median([abs(t["dme"] - t["dbe"]) / t["q"] for t in S])
        err_k = median([abs(t["dme"] / km - t["dbe"]) / t["q"] for t in S])
        kd = k[:]; random.shuffle(kd)
        err_decoy = median([abs(t["dme"] / kk - t["dbe"]) / t["q"] for t, kk in zip(S, kd)])
        out["bands"][f"{lo}-{hi-1}"] = dict(n=len(S),
            T1_corr_e0_e1=show(corr(e0, e1)), median_abs_e=show(med_e), median_abs_e1_minus_e0=show(med_de),
            T2_median_B_over_Q=show(amp), T2_error_ratio_dQ_over_dB=show(err_raw / med_e),
            T3_k_median=show(km), T3_k_q25=show(q(k, .25)), T3_k_q75=show(q(k, .75)), T3_iqr_over_median=show(iqr / abs(km)),
            T4_median_relQ_err_raw=show(err_raw), T4_with_band_k_oracle=show(err_k), T4_decoy_shuffled_k=show(err_decoy),
            T5_sign_flip_fraction=show(sign))
    print(json.dumps(out, indent=1))
    atomic_write_json(os.path.join(HERE, "beta-difference-scaling.witness.json"),
        dict(description="Beta- Q difference-then-scale diagnostic (scope a; prereg PREREGISTRATION.md); exact rational arithmetic",
             q0Anchor="proton", checks={"n_is_1009": out["n"] == 1009}, allPassed=out["n"] == 1009, data=out), indent=1, ensure_ascii=True)


main()
