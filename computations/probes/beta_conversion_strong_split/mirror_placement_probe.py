"""Mirror-symmetric placement probe (rule M). Preregistration: PREREGISTRATION-mirror.md.

Diagnostic only; production unchanged. AME is the comparison side only. mpmath throughout.
"""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, HERE); sys.path.insert(0, os.path.join(ROOT, "computations"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf, nstr  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
import beta_conversion_strong_split_probe as P  # noqa: E402


def median(xs):
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def main():
    set_compute_dps(max(50, P.mtc.COMPUTE_DPS))
    q = P.mtc.q_at(P.mtc.COMPUTE_DPS)
    m_p = P.mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    set_compute_dps(max(mp.mp.dps, P.mtc.COMPUTE_DPS))
    ev = P.TetrahedralSimplicialEvaluator(q, mpf(str(P.mtc.M_E_MEV)), m_p, max_a=430)
    shell_term = P.ShellTerm(m_p, q)
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))
    prod = {}
    for r in w["data"]["rows"]:
        if r.get("B_pred_MeV") and r["A"] >= 2:
            prod[(r["A"], r["Z"])] = mpf(r["B_pred_MeV"])
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    bame, meas = {}, {}
    for e in ame["entries"]:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            bame[(A, Z)] = mpf(str(e["binding_energy_total_keV"])) / 1000
        if A >= 2 and not e.get("beta_decay_energy_estimated") and e.get("beta_decay_energy_keV") is not None:
            qv = mpf(str(e["beta_decay_energy_keV"])) / 1000
            if qv > mpf("0.01"):
                meas[(A, Z)] = qv

    # Determine all (A, Z) nuclides needed for the identity check and M1..M4 comparisons.
    id_keys = [(A, Z) for (A, Z) in prod if 2 * Z <= A and A <= 60]
    pairs = [
        (A, Z)
        for (A, Z) in prod
        if Z < A - Z and (A, A - Z) in prod and (A, Z) in bame and (A, A - Z) in bame
    ]
    pr = [(A, Z) for (A, Z) in prod if 2 * Z > A and (A, Z) in bame and bame[(A, Z)] > 0]
    allk = [k for k in prod if k in bame and bame[k] > 0]
    keys = [k for k in sorted(meas) if k in prod and (k[0], k[1] + 1) in prod and k in bame and (k[0], k[1] + 1) in bame]

    # Collect unique (A, Z) where production pieces (strong_contact_budget_mev - site-sum Coulomb + ShellTerm) are evaluated.
    eval_az = set(id_keys) | set(pr) | {(A, A - Z) for A, Z in pairs}
    for A, Z in keys:
        if 2 * (Z + 1) > A:
            eval_az.add((A, Z + 1))

    strong_cache = {}
    pre_cache = {}
    shell_items = []
    for A, Z in sorted(eval_az):
        z_min = min(Z, A - Z)
        if (A, z_min) not in strong_cache:
            strong_cache[(A, z_min)] = ev.strong_contact_budget_mev(z_min, A - z_min)
        b_pre = strong_cache[(A, z_min)] - mpf(P.coulomb_energy_mev(Z, A))
        pre_cache[(A, Z)] = b_pre
        shell_items.append((Z, A - Z, b_pre))
    shell_term.prefetch(shell_items)

    def b_rebuilt(A, Z):
        b_pre = pre_cache[(A, Z)]
        return b_pre + shell_term.delta_b(Z, A - Z, b_pre)

    def bm(A, Z):
        return prod[(A, Z)] if 2 * Z <= A else b_rebuilt(A, Z)

    idmax = mpf(0)
    for A, Z in id_keys:
        idmax = max(idmax, abs(prod[(A, Z)] - b_rebuilt(A, Z)))
    idmax_z_gt_n = mpf(0)
    for A, Z in pr:
        idmax_z_gt_n = max(idmax_z_gt_n, abs(prod[(A, Z)] - b_rebuilt(A, Z)))

    # M1 mirror pairs
    m1p, m1m = [], []
    for A, Z in pairs:
        N = A - Z
        d_ame = bame[(A, Z)] - bame[(A, N)]
        m1p.append(abs(prod[(A, Z)] - prod[(A, N)] - d_ame))
        m1m.append(abs(bm(A, Z) - bm(A, N) - d_ame))
    # M2 / M4
    rel = lambda b, a: abs(b - a) / a
    m2p = median([rel(prod[k], bame[k]) for k in pr]); m2m = median([rel(bm(*k), bame[k]) for k in pr])
    m4p = median([rel(prod[k], bame[k]) for k in allk]); m4m = median([rel(bm(*k), bame[k]) for k in allk])
    # M3 composite beta- with production's model Q_n (same as composite_beta_error_split)
    t = json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
    qn = mpf(t["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    m3p = median([abs(qn + prod[(A, Z + 1)] - prod[(A, Z)] - meas[(A, Z)]) / meas[(A, Z)] for A, Z in keys])
    m3m = median([abs(qn + bm(A, Z + 1) - bm(A, Z) - meas[(A, Z)]) / meas[(A, Z)] for A, Z in keys])
    s = lambda x: nstr(x, 6)
    pct = lambda x: nstr(100 * x, 5)
    ex = {f"{A}-{Z}/{A-Z}": dict(prod=s(prod[(A, Z)] - prod[(A, A - Z)]), M=s(bm(A, Z) - bm(A, A - Z)),
                               AME=s(bame[(A, Z)] - bame[(A, A - Z)])) for A, Z in pairs if A in (3, 7, 11, 13, 15, 17, 23, 27, 39, 41)}
    out = dict(
        M1=dict(n_pairs=len(pairs), median_abs_MeV_production=s(median(m1p)), median_abs_MeV_M=s(median(m1m)),
                mean_abs_MeV_production=s(mp.fsum(m1p) / len(m1p)), mean_abs_MeV_M=s(mp.fsum(m1m) / len(m1m)),
                examples=ex),
        M2=dict(n=len(pr), median_rel_pct_production=pct(m2p), median_rel_pct_M=pct(m2m)),
        M3=dict(n=len(keys), median_rel_pct_production=pct(m3p), median_rel_pct_M=pct(m3m)),
        M4=dict(n=len(allk), median_rel_pct_production=pct(m4p), median_rel_pct_M=pct(m4m)),
        identity_check_max_abs_MeV=nstr(idmax, 4),
        production_already_satisfies_rule_M_max_abs_MeV=nstr(idmax_z_gt_n, 4))
    out["predictions"] = dict(
        M1_lowers_or_already_adopted=bool(median(m1m) <= median(m1p) + mpf("1e-5")),
        M1_lowers=bool(median(m1m) < median(m1p)),
        M3_unchanged_within_0p5pp=bool(abs(m3m - m3p) * 100 <= mpf("0.5")),
        production_already_incorporates_rule_M=bool(idmax_z_gt_n < mpf("1e-5")),
    )
    for _k, _v in out.items():
        print(_k, _v)
    checks = {"production_reproduced_Z_le_N_to_1e-5": idmax < mpf("1e-5"), "n_beta_is_1009": len(keys) == 1009}
    atomic_write_json(os.path.join(HERE, "mirror-placement.witness.json"),
                      dict(description="Mirror-symmetric placement probe (rule M); prereg PREREGISTRATION-mirror.md; bean qou-ymc9",
                           q0Anchor="proton", checks=checks, allPassed=all(checks.values()), data=out), indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
