"""Replace the model's isospin cusp by a T(T+1) Casimir; beta before/after. Preregistration beside this file.
Exact Fractions only: every input is a recorded decimal string, every statistic rational. No fitting to data in R0-R3.
Usage: su4_casimir_cusp_replacement_probe.py   (needs the 12115 witness on main and computations/data/ame2020.json)
"""
import json, os
from fractions import Fraction as F

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
rat = lambda x: F(str(x))
import mpmath as _mp
from qou_substrate.constants import Q_50_DIGIT_STR as _Q0
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
# a_kin^FCC (derived eps_F/3), read from its corpus witness at full precision
AKIN = F(json.load(open(os.path.join(ROOT, "computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json")), parse_float=str)
         ["data"]["tfcg_ribbon_framing_and_k2_scales"]["a_kin_k1_fcc_mN_MeV"][:50])
with _mp.workdps(60):
    KAPPA = F(str(_mp.nstr(9 / (4 * _mp.mpf(_Q0)), 50)))  # kappa = 9/(4 q0), a Reading
def A3(A):
    with _mp.workdps(60):
        return F(str(_mp.nstr(_mp.mpf(A) ** (-_mp.mpf(1) / 3), 50)))
QN_EXP = rat("0.78233")


def solve(M, v):
    n = len(M); M = [r[:] + [v[i]] for i, r in enumerate(M)]
    for i in range(n):
        p = next(r for r in range(i, n) if M[r][i] != 0); M[i], M[p] = M[p], M[i]
        for r in range(n):
            if r != i and M[r][i] != 0:
                f = M[r][i] / M[i][i]; M[r] = [a - f * b for a, b in zip(M[r], M[i])]
    return [M[i][n] / M[i][i] for i in range(n)]


def isospin_part(chain):
    """chain: {Z: (Tz, S)}; exact LS of S on [1,|Tz|,Tz^2]; return (m1, m2) or None."""
    pts = [(abs(t), t * t, s) for t, s in chain.values()]
    if len(pts) < 4: return None
    X = [[F(1), a, b] for a, b, _ in pts]; y = [s for *_, s in pts]
    M = [[sum(r[i] * r[j] for r in X) for j in range(3)] for i in range(3)]
    v = [sum(r[i] * yy for r, yy in zip(X, y)) for i in range(3)]
    try: c = solve(M, v)
    except StopIteration: return None
    return c[1], c[2]


def shape5(t):
    import mpmath as mp
    with mp.workdps(60):
        q = mp.mpf(Q0_STR)
        qn = lambda x: (q ** x - q ** (-x)) / (q - 1 / q)
        x = mp.mpf(abs(t).numerator) / mp.mpf(abs(t).denominator)
        return F(mp.nstr(qn(x) * qn(x + 1), 50))


Q0_STR = "1.1099785827513808"


def proj(m1, m2, tzs, shape=None):
    num = den = F(0)
    for t in tzs:
        P = shape(t) if shape else t * t + abs(t); I = m1 * abs(t) + m2 * t * t
        num += I * P; den += P * P
    return num / den


def median(xs):
    s = sorted(xs); n = len(s); return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def dec(x, d=6):
    neg = x < 0; x = abs(x); n = int(x * 10 ** d + F(1, 2)); s = f"{n // 10**d}.{n % 10**d:0{d}d}"
    return ("-" if neg else "") + s


def main():
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")), parse_float=str)
    rows = {(r["A"], r["Z"]): r for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None}
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    bame, meas = {}, {}
    for e in ame["entries"]:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None: bame[(A, Z)] = rat(e["binding_energy_total_keV"]) / 1000
        if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
        q = rat(e["beta_decay_energy_keV"]) / 1000
        if q > rat("0.01"): meas[(A, Z)] = q
    g = lambda r, k: rat(r[k]) if r.get(k) is not None else F(0)
    chains, ame_chains = {}, {}
    for (A, Z), r in rows.items():
        tz = F(A - 2 * Z, 2)
        chains.setdefault(A, {})[Z] = (tz, rat(r["B_pred_MeV"]) + g(r, "E_C_corpus_MeV") - g(r, "B_shell_MeV"))
        if (A, Z) in bame: ame_chains.setdefault(A, {})[Z] = (tz, bame[(A, Z)] + g(r, "E_C_corpus_MeV"))
    k_rules = {}  # rule -> A -> (I_part adj) ; store per-A (m1,m2,k)
    per = {}
    for A, ch in chains.items():
        mm = isospin_part(ch)
        if mm is None: continue
        m1, m2 = mm; tzs = [t for t, _ in ch.values()]
        d = {"R0": F(0), "R1": m1, "R2": m2, "R3": proj(m1, m2, tzs), "R5": proj(m1, m2, tzs, shape5)}
        den = A * (1 + KAPPA * A3(A))
        d["R7"] = -8 * AKIN / den; d["R8"] = -4 * AKIN / den; d["R9"] = -8 * AKIN / A; d["R10"] = -4 * AKIN / A
        am = isospin_part(ame_chains.get(A, {}))
        if am: d["ORACLE"] = proj(am[0], am[1], [t for t, _ in ame_chains[A].values()])
        per[A] = (m1, m2, d)

    def Bnew(A, Z, rule):
        r = rows[(A, Z)]; b = rat(r["B_pred_MeV"])
        if A not in per or rule is None: return b
        m1, m2, d = per[A]
        if rule == "R7A": return b + d["R7"] * (F(A - 2 * Z, 2) ** 2 + abs(F(A - 2 * Z, 2)))
        if rule not in d: return b
        tz = F(A - 2 * Z, 2); P = shape5(tz) if rule == "R5" else tz * tz + abs(tz)
        if rule in ("R8", "R10"): P = tz * tz
        return b - (m1 * abs(tz) + m2 * tz * tz) + d[rule] * P

    qn = rat(json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
             ["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    keys = sorted(k for k in rows if (k[0], k[1] + 1) in rows and k in meas and k in bame and (k[0], k[1] + 1) in bame
                  and rows[k].get("B_pred_cap_rule_MeV") is not None and rows[(k[0], k[1] + 1)].get("B_pred_cap_rule_MeV") is not None)
    out = {"n_transitions": len(keys), "chains_fitted": len(per)}
    for rule in [None, "R0", "R1", "R2", "R3", "ORACLE"]:
        errs, ddbs, changed = [], [], 0
        for (A, Z) in keys:
            b0, b1 = Bnew(A, Z, rule), Bnew(A, Z + 1, rule)
            if rule and A in per and rule in per[A][2]: changed += 1
            ddb = (b1 - bame[(A, Z + 1)]) - (b0 - bame[(A, Z)])
            ddbs.append(ddb); errs.append(abs(qn - QN_EXP + ddb) / meas[(A, Z)])
        n = len(errs); rms2 = sum(x * x for x in ddbs) / n
        ms = {"mean_abs_rel": dec(sum(errs) / n), "median_abs_rel": dec(median(errs)), "mean_dDB_MeV": dec(sum(ddbs) / n),
              "rms_dDB_sq_MeV2": dec(rms2, 4), "n_transitions_with_replaced_chain": changed}
        bands = {}
        for lo, hi in [(1, 20), (20, 60), (60, 150), (150, 400)]:
            sel = [e for (A, Z), e in zip(keys, errs) if lo <= A < hi]
            if sel: bands[f"{lo}-{hi-1}"] = dict(n=len(sel), mean_abs_rel=dec(sum(sel) / len(sel), 4))
        ms["by_band"] = bands
        out[rule or "BASELINE"] = ms
    bind = {}
    kb = sorted(k for k in rows if k in bame and k[0] >= 16 and k[0] in per)
    for rule in [None, "R0", "R1", "R2", "R3", "ORACLE"]:
        rel, res, odd = [], [], []
        for (A, Z) in kb:
            b = Bnew(A, Z, rule); e = b - bame[(A, Z)]
            rel.append(abs(e) / bame[(A, Z)]); res.append(e)
            if A % 2: odd.append(abs(e) / bame[(A, Z)])
        bb = {}
        for lo, hi in [(16, 60), (60, 150), (150, 400)]:
            sel = [abs(Bnew(A, Z, rule) - bame[(A, Z)]) / bame[(A, Z)] for (A, Z) in kb if lo <= A < hi]
            bb[f"{lo}-{hi-1}"] = dict(n=len(sel), median_rel=dec(median(sel), 5))
        bind[rule or "BASELINE"] = dict(n=len(kb), mean_rel=dec(sum(rel) / len(rel), 5), median_rel=dec(median(rel), 5),
                                        median_rel_odd_A=dec(median(odd), 5), rms_MeV_sq=dec(sum(x * x for x in res) / len(res), 4), by_band=bb)
    out["binding_option_C"] = bind
    qa = {}
    ak = sorted(k for k in rows if k[0] >= 20 and k in bame and (k[0] - 4, k[1] - 2) in rows and (k[0] - 4, k[1] - 2) in bame
                and (4, 2) in bame
                and bame[(k[0] - 4, k[1] - 2)] + bame[(4, 2)] - bame[k] > 1)
    for rule in [None, "R0", "R1", "R2", "R3", "ORACLE"]:
        rl, sq = [], []
        for (A, Z) in ak:
            qe = bame[(A - 4, Z - 2)] + bame[(4, 2)] - bame[(A, Z)]
            qm = Bnew(A - 4, Z - 2, rule) + bame[(4, 2)] - Bnew(A, Z, rule)
            rl.append(abs(qm - qe) / qe); sq.append((qm - qe) ** 2)
        bb = {}
        for lo, hi in [(20, 150), (150, 400)]:
            sel = [e for (A, Z), e in zip(ak, rl) if lo <= A < hi]
            if sel: bb[f"{lo}-{hi-1}"] = dict(n=len(sel), median_rel=dec(median(sel), 5))
        qa[rule or "BASELINE"] = dict(n=len(ak), mean_rel=dec(sum(rl) / len(rl), 5), median_rel=dec(median(rl), 5),
                                      mean_sq_MeV2=dec(sum(sq) / len(sq), 4), by_band=bb)
    out["alpha_Q_amendment2"] = qa
    am3 = {}
    for shell in (True, False):
        def Bs(A, Z, rule):
            b = Bnew(A, Z, rule)
            return b if shell else b - g(rows[(A, Z)], "B_shell_MeV")
        for rule in [None, "R3"]:
            lab = f"{rule or 'BASELINE'}_{'shell_on' if shell else 'shell_off'}"
            br = [abs(Bs(A, Z, rule) - bame[(A, Z)]) / bame[(A, Z)] for (A, Z) in kb]
            be = []
            for (A, Z) in keys:
                ddb = (Bs(A, Z + 1, rule) - bame[(A, Z + 1)]) - (Bs(A, Z, rule) - bame[(A, Z)])
                be.append(abs(qn - QN_EXP + ddb) / meas[(A, Z)])
            ae = []
            for (A, Z) in ak:
                qe = bame[(A - 4, Z - 2)] + bame[(4, 2)] - bame[(A, Z)]
                ae.append(abs(Bs(A - 4, Z - 2, rule) + bame[(4, 2)] - Bs(A, Z, rule) - qe) / qe)
            am3[lab] = dict(binding_median=dec(median(br), 5), beta_median=dec(median(be), 5), beta_mean=dec(sum(be) / len(be), 4),
                            alphaQ_median=dec(median(ae), 5))
    par = {}
    for rule in [None, "R3"]:
        for cls, f2 in [("even-even parent", lambda A, Z: Z % 2 == 0 and (A - Z) % 2 == 0), ("odd-odd parent", lambda A, Z: Z % 2 == 1 and (A - Z) % 2 == 1),
                        ("odd-A parent", lambda A, Z: A % 2 == 1)]:
            for lo, hi in [(1, 60), (60, 150), (150, 400)]:
                sel = []
                for (A, Z) in keys:
                    if f2(A, Z) and lo <= A < hi:
                        ddb = (Bnew(A, Z + 1, rule) - bame[(A, Z + 1)]) - (Bnew(A, Z, rule) - bame[(A, Z)])
                        sel.append(abs(qn - QN_EXP + ddb) / meas[(A, Z)])
                if sel: par.setdefault(f"{cls} A{lo}-{hi-1}", {})[rule or "BASELINE"] = dict(n=len(sel), median=dec(median(sel), 4))
    out["amendment3_shell_off"] = am3
    out["amendment3_beta_parity_bands"] = par
    pt = []
    for (A, Z) in keys:
        row = dict(A=A, Z=Z, Q_exp_MeV=dec(meas[(A, Z)], 6))
        for rule in (None, "R3"):
            ddb = (Bnew(A, Z + 1, rule) - bame[(A, Z + 1)]) - (Bnew(A, Z, rule) - bame[(A, Z)])
            row["dDB_" + (rule or "BASELINE") + "_MeV"] = dec(ddb, 8)
        pt.append(row)
    out["per_transition"] = pt
    nucl = sorted({(A, Z) for (A, Z) in keys} | {(A, Z + 1) for (A, Z) in keys})
    out["per_nuclide_R7"] = dict(a_kin_MeV=dec(AKIN, 6), kappa=dec(KAPPA, 6),
        note="dB_R7 = B_R7 - B_pred (MeV), replacement of the model isospin part by the corpus screened 8T(T+1) term; comparison only",
        rows=[dict(A=A, Z=Z, B_pred_MeV=dec(rat(rows[(A, Z)]["B_pred_MeV"]), 6), dB_R7_MeV=dec(Bnew(A, Z, "R7") - rat(rows[(A, Z)]["B_pred_MeV"]), 6)) for (A, Z) in nucl])
    a4 = {}
    xb = [(F(0), F(1, 10)), (F(1, 10), F(1, 5)), (F(1, 5), F(3, 10)), (F(3, 10), F(1))]
    for rule in [None, "R3", "R5", "R7", "R8", "R9", "R10", "R7A"]:
        sg = {}
        for lo, hi in xb:
            sel = []
            for (A, Z) in keys:
                x = F(abs(A - 2 * Z), A)
                if lo <= x < hi:
                    ddb = (Bnew(A, Z + 1, rule) - bame[(A, Z + 1)]) - (Bnew(A, Z, rule) - bame[(A, Z)])
                    sel.append(qn - QN_EXP + ddb)
            sg[f"x{dec(lo,1)}-{dec(hi,1)}"] = dict(n=len(sel), signed_median_MeV=dec(median(sel), 3))
        brel = [abs(Bnew(A, Z, rule) - bame[(A, Z)]) / bame[(A, Z)] for (A, Z) in kb]
        be = [abs(qn - QN_EXP + (Bnew(A, Z + 1, rule) - bame[(A, Z + 1)]) - (Bnew(A, Z, rule) - bame[(A, Z)])) / meas[(A, Z)] for (A, Z) in keys]
        ae, ae2 = [], []
        for (A, Z) in ak:
            qe = bame[(A - 4, Z - 2)] + bame[(4, 2)] - bame[(A, Z)]
            e = abs(Bnew(A - 4, Z - 2, rule) + bame[(4, 2)] - Bnew(A, Z, rule) - qe) / qe
            ae.append(e)
            if 157 <= A <= 198: ae2.append(e)
        a4[rule or "BASELINE"] = dict(signed_by_x_band=sg, binding_median=dec(median(brel), 5), beta_median=dec(median(be), 5), beta_mean=dec(sum(be) / len(be), 4),
                                      alphaQ_median=dec(median(ae), 5), alphaQ_median_A157_198=dec(median(ae2), 5), n_alpha_157_198=len(ae2))
    out["amendment4_q_casimir"] = a4
    ks = [(per[A][2]["R7"], per[A][2]["R3"]) for A in per if A >= 16]
    out["amendment5_k_compare"] = dict(median_R7_k=dec(median([a for a, _ in ks]), 4), median_R3_k=dec(median([b for _, b in ks]), 4),
                                       same_sign_fraction=dec(F(sum(1 for a, b in ks if a * b > 0), len(ks)), 4),
                                       ratio_median=dec(median([a / b for a, b in ks if b != 0]), 4))
    # chain diagnostics (model's own cusp and curvature, A>=16, chains with both signs of Tz)
    st = [(A, m1, m2, per[A][2]["R3"]) for A, (m1, m2, _) in per.items() if A >= 16 and min(t for t, _ in chains[A].values()) < 0 < max(t for t, _ in chains[A].values())]
    out["chain_diagnostics"] = dict(n_straddling=len(st), median_m1_cusp=dec(median([x[1] for x in st]), 4),
                                    median_m2_curv=dec(median([x[2] for x in st]), 4), median_R3_k=dec(median([x[3] for x in st]), 4))
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
    from qou_substrate.witness import atomic_write_json
    atomic_write_json(os.path.join(HERE, "su4-casimir-cusp-replacement.witness.json"),
                      dict(description="SU(4)/isospin Casimir replaces the model isospin cusp: beta before/after (diagnostic; PREREGISTRATION.md)",
                           q0Anchor="proton", checks={"n_is_1009": len(keys) == 1009}, allPassed=len(keys) == 1009, data=out),
                      indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
