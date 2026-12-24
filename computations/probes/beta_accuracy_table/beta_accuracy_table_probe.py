"""Beta-minus composite Q accuracy table: OLD / CAP / NEW binding, split by driver.

Diagnostic only; preregistration beside this file.
Exact: every input is a Fraction of its recorded decimal string and every statistic is rational. Square roots (rms)
and the shape regression (whose pairing and Coulomb shapes carry sqrt(A) and A^(1/3)) run in certified arb balls at
python-flint's default context; each printed digit is checked to lie inside its ball. No working precision is set.
Usage: beta_accuracy_table_probe.py OLD_WITNESS.json
  OLD_WITNESS = computations/mass-table-comprehensive.witness.json at main 673c10b8470 (compact fill F1, before 12115):
  git show 673c10b8470:computations/mass-table-comprehensive.witness.json > /tmp/old.json
"""
import json, os, sys
from fractions import Fraction
from flint import arb, arb_mat
from qou_substrate.witness import atomic_write_json

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, HERE)
from _exact_display import show

rat = lambda x: Fraction(str(x))          # exact (not mpmath): a recorded decimal string as a rational
QN_EXP = rat("0.78233")


def nstr(x, sig):
    """Display: rationals exactly, arb balls only when the ball certifies every printed digit."""
    if isinstance(x, arb):
        to_q = lambda b: Fraction(int(b.man_exp()[0])) * Fraction(2) ** int(b.man_exp()[1])
        lo, hi = show(to_q(x.lower()), sig), show(to_q(x.upper()), sig)
        assert lo == hi, f"ball too wide for {sig} digits: {x}"
        return lo
    return show(x, sig)


def _arb(x):
    if isinstance(x, arb):
        return x
    x = Fraction(x)
    return arb(x.numerator) / arb(x.denominator)


def sqrt(x):
    return _arb(x).sqrt()


def cbrt(x):
    return _arb(x).root(3)


def rows_of(path):
    w = json.load(open(path), parse_float=str)
    return {(r["A"], r["Z"]): r for r in w["data"]["rows"]
            if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}


def median_arb(xs):
    """Median of certified balls: the order must be certified (adjacent balls disjoint around the middle)."""
    s = sorted(xs, key=lambda b: b.mid()); n = len(s)
    mid = [n // 2] if n % 2 else [n // 2 - 1, n // 2]
    for i in mid:
        for j in (i - 1, i):
            if 0 <= j and j + 1 < n:
                assert s[j] < s[j + 1] or s[j].mid() == s[j + 1].mid(), "median order not certified"
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def median(xs):
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def measured():
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    keep, bame = {}, {}
    for e in ame["entries"]:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            bame[(A, Z)] = rat(str(e["binding_energy_total_keV"])) / 1000
        if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q = rat(str(e["beta_decay_energy_keV"])) / 1000
        if q > rat("0.01"):
            keep[(A, Z)] = q
    return keep, bame


def shapes(A, Z):
    N = A - Z
    pair = rat(1) if (Z % 2 == 0 and N % 2 == 0) else (rat(-1) if (Z % 2 and N % 2) else rat(0))
    return [_arb(Fraction((N - Z) ** 2, A)), _arb(pair) / sqrt(A), arb(Z * (Z - 1)) / cbrt(A), arb(1)]


def ols(X, y):
    k = len(X[0]); XtX = arb_mat(k, k); Xty = arb_mat(k, 1)
    for row, yy in zip(X, y):
        yy = _arb(yy)
        for i in range(k):
            Xty[i, 0] += row[i] * yy
            for j in range(k):
                XtX[i, j] += row[i] * row[j]
    sol = XtX.solve(Xty)
    c = [sol[i, 0] for i in range(k)]
    return c, [_arb(yy) - sum((c[i] * row[i] for i in range(k)), arb(0)) for row, yy in zip(X, y)]


def rms(v):
    return sqrt(sum((x * x for x in v), arb(0) if v and isinstance(v[0], arb) else Fraction(0)) / len(v))


def analyse(name, rows, col, qn, meas, bame, keyset):
    T = []
    for (A, Z) in keyset:
        r, s = rows[(A, Z)], rows[(A, Z + 1)]
        g = lambda x, k: rat(x[k]) if x.get(k) is not None else Fraction(0)
        dz = rat(r[col]) - bame[(A, Z)]
        dz1 = rat(s[col]) - bame[(A, Z + 1)]
        # model pieces: B_pred = strong - E_C + shell (NEW/CAP); piece differences between Z+1 and Z
        dEC = -(g(s, "E_C_corpus_MeV") - g(r, "E_C_corpus_MeV"))
        dSh = g(s, "B_shell_MeV") - g(r, "B_shell_MeV")
        dB_model = rat(s[col]) - rat(r[col])
        dStrong = dB_model - dEC - dSh
        T.append(dict(A=A, Z=Z, N=A - Z, q=meas[(A, Z)], ddb=dz1 - dz, dEC=dEC, dSh=dSh, dS=dStrong,
                      dBame=bame[(A, Z + 1)] - bame[(A, Z)]))
    n = len(T); dqn = qn - QN_EXP
    rel = [abs(dqn + t["ddb"]) / t["q"] for t in T]
    sq_qn = n * dqn ** 2; sq_db = sum(t["ddb"] ** 2 for t in T); cross = 2 * dqn * sum(t["ddb"] for t in T)
    tot = sq_qn + sq_db + cross
    out = dict(column=name, n=n, Qn_model_MeV=nstr(qn, 10), dQn_MeV=nstr(dqn, 8),
               mean_abs_rel=nstr(sum(rel) / n, 8), median_abs_rel=nstr(median(rel), 8),
               mean_abs_rel_with_exact_Qn=nstr(sum(abs(t["ddb"]) / t["q"] for t in T) / n, 8),
               median_abs_rel_with_exact_Qn=nstr(median([abs(t["ddb"]) / t["q"] for t in T]), 8),
               share_dQn=nstr(sq_qn / tot, 6), share_dDB=nstr(sq_db / tot, 6), share_cross=nstr(cross / tot, 6),
               rms_total_MeV=nstr(sqrt(tot / n), 8), rms_dDB_MeV=nstr(rms([t["ddb"] for t in T]), 8),
               mean_dDB_MeV=nstr(sum(t["ddb"] for t in T) / n, 8),
               n_exothermic=sum(1 for t in T if t["q"] + dqn + t["ddb"] > 0))
    # amplification: a binding error of a few percent against a Q that is ~1e-3 of the binding
    bpar = [bame[(t["A"], t["Z"])] for t in T]
    berr = [abs(rat(rows[(t["A"], t["Z"])][col]) - bame[(t["A"], t["Z"])]) / bame[(t["A"], t["Z"])] for t in T]
    out["amplification"] = dict(median_Q_exp_MeV=nstr(median([t["q"] for t in T]), 5),
                                median_B_parent_MeV=nstr(median(bpar), 6),
                                median_B_over_Q=nstr(median(bpar) / median([t["q"] for t in T]), 5),
                                median_parent_binding_abs_rel_err=nstr(median(berr), 5),
                                mean_parent_binding_abs_rel_err=nstr(sum(berr) / n, 5))
    # model pieces vs AME dB (rms of each Z->Z+1 difference, MeV, and mean)
    out["pieces_rms_MeV"] = dict(
        dB_AME=nstr(rms([t["dBame"] for t in T]), 6), d_strong_budget=nstr(rms([t["dS"] for t in T]), 6),
        d_minus_Coulomb=nstr(rms([t["dEC"] for t in T]), 6), d_shell=nstr(rms([t["dSh"] for t in T]), 6))
    out["pieces_mean_MeV"] = dict(
        dB_AME=nstr(sum(t["dBame"] for t in T) / n, 6), d_strong_budget=nstr(sum(t["dS"] for t in T) / n, 6),
        d_minus_Coulomb=nstr(sum(t["dEC"] for t in T) / n, 6), d_shell=nstr(sum(t["dSh"] for t in T) / n, 6))
    # bands and parity classes
    out["by_band"] = {}
    for lo, hi in [(1, 20), (20, 60), (60, 150), (150, 400)]:
        S = [t for t in T if lo <= t["A"] < hi]
        if S:
            out["by_band"][f"{lo}-{hi-1}"] = dict(
                n=len(S), mean_abs_rel=nstr(sum(abs(dqn + t["ddb"]) / t["q"] for t in S) / len(S), 5),
                median_abs_rel=nstr(median([abs(dqn + t["ddb"]) / t["q"] for t in S]), 5),
                rms_dDB=nstr(rms([t["ddb"] for t in S]), 5), mean_dDB=nstr(sum(t["ddb"] for t in S) / len(S), 5))
    out["by_parent_parity"] = {}
    for label, f in [("even-even parent (daughter odd-odd)", lambda t: t["Z"] % 2 == 0 and t["N"] % 2 == 0),
                     ("odd-odd parent (daughter even-even)", lambda t: t["Z"] % 2 == 1 and t["N"] % 2 == 1),
                     ("odd-A parent", lambda t: (t["Z"] + t["N"]) % 2 == 1)]:
        S = [t for t in T if f(t)]
        out["by_parent_parity"][label] = dict(
            n=len(S), mean_dDB_MeV=nstr(sum(t["ddb"] for t in S) / len(S), 5), rms_dDB=nstr(rms([t["ddb"] for t in S]), 5),
            median_abs_rel=nstr(median([abs(dqn + t["ddb"]) / t["q"] for t in S]), 5))
    # diagnostic shape regression: rms removed by each shape alone, then cumulatively (asym, pairing, Coulomb, const)
    X = [[b - a for a, b in zip(shapes(t["A"], t["Z"])[:3], shapes(t["A"], t["Z"] + 1)[:3])] + [arb(1)] for t in T]
    y = [t["ddb"] for t in T]
    names = ["asym", "pairing", "coulomb", "const"]
    base = rms(y)
    alone = {}
    for i, nm in enumerate(names):
        c, res = ols([[x[i]] for x in X], y)
        alone[nm] = dict(coef=nstr(c[0], 6), rms=nstr(rms(res), 6))
    cum = {}
    for k in range(1, 5):
        c, res = ols([x[:k] for x in X], y)
        cum["+".join(names[:k])] = dict(rms=nstr(rms(res), 6), coefs=[nstr(c[i], 6) for i in range(k)],
                                       median_rel=nstr(median_arb([abs(r) / _arb(t["q"]) for r, t in zip(res, T)]), 5))
    out["shape_regression_diagnostic"] = dict(rms_before=nstr(base, 6), each_alone=alone, cumulative=cum)
    # sensitivity of the headline to the free-neutron Q used (the same dDB, only dQn changes)
    sens = {}
    for lab, qv in [("Qn=0.349879 (tetrahedral witness, used above)", qn), ("Qn=0.325434 (ruled cell)", rat("0.3254339")),
                    ("Qn=0.948344 (T^3 weight-trace split, scored)", rat("0.948344")), ("Qn=0.78233 (exact)", QN_EXP)]:
        r2 = [abs(qv - QN_EXP + t["ddb"]) / t["q"] for t in T]
        sens[lab] = dict(mean=nstr(sum(r2) / n, 6), median=nstr(median(r2), 6))
    out["Qn_sensitivity"] = sens
    return out, T


def main():
    old_path = sys.argv[1]
    new = rows_of(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json"))
    old = rows_of(old_path)
    t = json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
    qn = rat(t["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    meas, bame = measured()
    keyset = sorted(k for k in new if (k[0], k[1] + 1) in new and k in meas and k in bame and (k[0], k[1] + 1) in bame
                    and k in old and (k[0], k[1] + 1) in old and new[k].get("B_pred_cap_rule_MeV") is not None
                    and new[(k[0], k[1] + 1)].get("B_pred_cap_rule_MeV") is not None)
    res = {}
    for nm, rows, col in [("OLD committed (pre-12115)", old, "B_pred_MeV"),
                          ("CAP old rule, current Coulomb", new, "B_pred_cap_rule_MeV"),
                          ("NEW contact budget (12115)", new, "B_pred_MeV")]:
        res[nm], _ = analyse(nm, rows, col, qn, meas, bame, keyset)
    print(json.dumps(res, indent=1))
    checks = {"n_is_1009": all(v["n"] == 1009 for v in res.values())}
    atomic_write_json(os.path.join(HERE, "beta-accuracy-table.witness.json"),
                      dict(description="Composite beta-minus Q accuracy: OLD/CAP/NEW binding (diagnostic; see PREREGISTRATION.md)",
                           q0Anchor="proton", checks=checks, allPassed=all(checks.values()), data=res),
                      indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
