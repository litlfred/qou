"""Split the composite beta-minus Q error into free-neutron and binding-difference parts.

Diagnostic only. Preregistration: PREREGISTRATION.md beside this file. Exact frame
Q(A,Z) = Q_n + B(A,Z+1) - B(A,Z). Measured values are comparison boundaries only.
mpmath throughout; float() appears only in display.
"""
import json, os, sys
from mpmath import mp, mpf, sqrt, cbrt, matrix, lu_solve, nstr
from qou_substrate.witness import atomic_write_json

mp.dps = 50
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
QN_EXP = mpf("0.78233")          # CODATA m_n - m_H (comparison only)


def load():
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))
    t = json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
    qn_model = mpf(t["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    rows = {}
    for r in w["data"]["rows"]:
        if r.get("B_pred_MeV") is None or r.get("B_AME_MeV") is None:
            continue
        rows[(r["A"], r["Z"])] = r
    return rows, qn_model


def median(xs):
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def measured_set():
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    keep, bame = {}, {}
    for e in ame["entries"]:
        Z, N, A = int(e["Z"]), int(e["N"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            bame[(A, Z)] = mpf(str(e["binding_energy_total_keV"])) / 1000
        if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q = mpf(str(e["beta_decay_energy_keV"])) / 1000
        if q > mpf("0.01"):
            keep[(A, Z)] = q
    return keep, bame


def main():
    col = sys.argv[1] if len(sys.argv) > 1 else "B_pred_MeV"
    rows, qn_model = load()
    meas, bame = measured_set()
    dqn = qn_model - QN_EXP
    T = []
    for (A, Z), r in rows.items():
        s = rows.get((A, Z + 1))
        if s is None:
            continue
        if (A, Z) not in meas:
            continue
        if (A, Z) not in bame or (A, Z + 1) not in bame:
            continue
        bz, bz1 = bame[(A, Z)], bame[(A, Z + 1)]
        q_exp = meas[(A, Z)]
        frame_gap = q_exp - (QN_EXP + bz1 - bz)   # atomic-frame consistency check
        dz = mpf(r[col]) - bz
        dz1 = mpf(s[col]) - bz1
        ddb = dz1 - dz
        ec = lambda x: mpf(x["E_C_corpus_MeV"]) if x.get("E_C_corpus_MeV") else None
        dc = None
        if ec(r) is not None and ec(s) is not None:
            dc = -(ec(s) - ec(r))   # Coulomb enters B with a minus sign
        T.append(dict(A=A, Z=Z, N=A - Z, q_exp=q_exp, ddb=ddb, dc=dc, gap=frame_gap))
    n = len(T)
    m1 = median([abs(dqn + t["ddb"]) / t["q_exp"] for t in T])
    m2 = median([abs(t["ddb"]) / t["q_exp"] for t in T])
    m3 = median([abs(dqn) / t["q_exp"] for t in T])
    sq_qn = n * dqn ** 2
    sq_db = sum(t["ddb"] ** 2 for t in T)
    cross = 2 * dqn * sum(t["ddb"] for t in T)
    tot = sq_qn + sq_db + cross
    out = dict(binding_column=col, n_transitions=n, dQn_MeV=nstr(dqn, 12),
               M1_median_rel_total=nstr(m1, 6), M2_median_rel_binding_only=nstr(m2, 6),
               M3_median_rel_neutron_only=nstr(m3, 6),
               M4_share_qn=nstr(sq_qn / tot, 6), M4_share_dB=nstr(sq_db / tot, 6), M4_share_cross=nstr(cross / tot, 6),
               rms_dDB_MeV=nstr(sqrt(sq_db / n), 8),
               frame_check_max_abs_MeV=nstr(max(abs(t["gap"]) for t in T), 6))
    # scored fields in the same shape as the tetrahedral probe's composite arms
    rels = [abs(dqn + t["ddb"]) / t["q_exp"] for t in T]
    out["scored"] = dict(
        exothermic=sum(1 for t in T if t["q_exp"] + dqn + t["ddb"] > 0),
        mean_abs_rel_err=nstr(sum(rels) / n, 12),
        median_abs_rel_err=nstr(m1, 12))
    # by A band
    bands = [(1, 20), (20, 60), (60, 150), (150, 400)]
    out["by_band"] = {}
    for lo, hi in bands:
        S = [t for t in T if lo <= t["A"] < hi]
        if not S:
            continue
        out["by_band"][f"{lo}-{hi - 1}"] = dict(
            n=len(S),
            median_rel_total=nstr(median([abs(dqn + t["ddb"]) / t["q_exp"] for t in S]), 5),
            median_rel_binding_only=nstr(median([abs(t["ddb"]) / t["q_exp"] for t in S]), 5),
            rms_dDB=nstr(sqrt(sum(t["ddb"] ** 2 for t in S) / len(S)), 6),
            mean_dDB=nstr(sum(t["ddb"] for t in S) / len(S), 6))
    # M5 Coulomb vs strong in the model's own dDB (where corpus Coulomb present)
    C = [t for t in T if t["dc"] is not None]
    out["M5_n_with_corpus_coulomb"] = len(C)
    # M6 diagnostic regression of dDB on shape differences (comparison only)
    def shapes(A, Z):
        N = A - Z
        pair = mpf(1) if (Z % 2 == 0 and N % 2 == 0) else (mpf(-1) if (Z % 2 and N % 2) else mpf(0))
        return [mpf((N - Z) ** 2) / A, pair / sqrt(A), mpf(Z * (Z - 1)) / cbrt(A)]
    X, y = [], []
    for t in T:
        a = shapes(t["A"], t["Z"]); b = shapes(t["A"], t["Z"] + 1)
        X.append([bb - aa for aa, bb in zip(a, b)] + [mpf(1)]); y.append(t["ddb"])
    k = 4
    XtX = matrix(k, k); Xty = matrix(k, 1)
    for row, yy in zip(X, y):
        for i in range(k):
            Xty[i] += row[i] * yy
            for j in range(k):
                XtX[i, j] += row[i] * row[j]
    c = lu_solve(XtX, Xty)
    res = [yy - sum(c[i] * row[i] for i in range(k)) for row, yy in zip(X, y)]
    out["M6_diag_coeffs"] = dict(asym=nstr(c[0], 6), pairing=nstr(c[1], 6), coulomb=nstr(c[2], 6), const=nstr(c[3], 6))
    out["M6_rms_after_shapes_MeV"] = nstr(sqrt(sum(r ** 2 for r in res) / n), 6)
    out["M6_median_rel_after_shapes_with_Qn_exp"] = nstr(median([abs(r) / t["q_exp"] for r, t in zip(res, T)]), 5)
    print(json.dumps(out, indent=1, default=str))
    checks = {
        "n_transitions_is_1009": n == 1009,
        "ame_frame_closes_below_1e-3_MeV": max(abs(t["gap"]) for t in T) < mpf("1e-3"),
        "squared_error_shares_sum_to_one": abs(sq_qn / tot + sq_db / tot + cross / tot - 1) < mpf("1e-30"),
    }
    atomic_write_json(os.path.join(HERE, f"composite-beta-error-split-{col}.witness.json"),
                      dict(description="Composite beta-minus Q error split (diagnostic only; prereg PREREGISTRATION.md)",
                           q0Anchor="proton", checks=checks, allPassed=all(checks.values()), data=out),
                      indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
