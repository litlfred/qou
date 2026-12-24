#!/usr/bin/env python3
"""Bulk cell cap under the derived port placement (PREREGISTRATION.md). Scope (a); nothing wired."""
import importlib.util, json, sys
from fractions import Fraction
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("gsp", HERE.parent / "strong_ground_state_placement" / "probe.py")
G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
spec2 = importlib.util.spec_from_file_location("lpa", HERE.parent / "strong_light_pauli" / "probe.py")
L = importlib.util.module_from_spec(spec2); spec2.loader.exec_module(L)
P, O, OD, mp = G.P, G.O, G.OD, G.mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
set_compute_dps(OD.WORK_DPS)
RULES = ["GM", "MIN", "PROD", "NONE"]
W_OCT = O.W_OCT["OV-any"]

def rule_cap(rule, caps):
    if rule == "NONE": return mp.mpf(1)
    if rule == "MIN": m = min(caps); return mp.mpf(m.numerator) / m.denominator
    pr = Fraction(1)
    for c in caps: pr *= c
    prm = mp.mpf(pr.numerator) / pr.denominator
    return prm if rule == "PROD" else mp.root(prm, len(caps))

_cells = {}
def cells(a):
    """per-A cell lists with each rule's cap (placement-independent)."""
    if a in _cells: return _cells[a]
    comp = P.prep(a); deg = [0] * a
    for u, v, _c in comp["edge_caps"]: deg[u] += 1; deg[v] += 1
    cv = [min(Fraction(1), Fraction(3, max(1, d))) for d in deg]
    R = {r: {} for r in RULES}
    for r in RULES:
        R[r]["tri"] = [(i, j, k, rule_cap(r, [cv[i], cv[j], cv[k]])) for i, j, k, _c in comp["tri_caps"]]
        R[r]["tet"] = [(i, j, k, m, rule_cap(r, [cv[i], cv[j], cv[k], cv[m]])) for i, j, k, m, _c in comp["tet_caps"]]
        R[r]["hinge"] = [(t1, t2, rule_cap(r, [cv[u], cv[v]])) for u, v, t1, t2, _c in comp["hinge_caps"]]
        R[r]["oct"] = [rule_cap(r, [cv[x] for x in ids]) for ids, _c in O.octahedra(a)]
    _cells[a] = (comp, R)
    return _cells[a]

def strong_rule(z, n, rule):
    a = z + n; comp, R = cells(a); R = R[rule]
    s = G.pref_placement(a, z); is_p = [bool(x) for x in s]
    e = mp.fsum(P.share("TF", *c_) * (G.B_PN if is_p[u] != is_p[v] else G.B_LIKE) for c_, (u, v, _c) in zip(comp["cls"], comp["edge_caps"]))
    return (e + G.W_F * mp.fsum(c for i, j, k, c in R["tri"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
            + G.W_T * mp.fsum(c for i, j, k, m, c in R["tet"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
            + G.W_H * mp.fsum(c for t1, t2, c in R["hinge"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
            + W_OCT * mp.fsum(R["oct"]))

def _line(xs, ys):
    """intercept and slope of the least-squares line, in mpmath (exact closed form)."""
    n = len(xs); mx = mp.fsum(xs) / n; my = mp.fsum(ys) / n
    b = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.fsum((x - mx) ** 2 for x in xs)
    return my - b * mx, b

def main():
    # check: GM reproduces the row's strong + octahedra
    for a, z in ((16, 8), (56, 26), (208, 82)):
        ref = P.strong(z, a - z, "TF") + O.oct_term(z, a - z, "OV-any"); set_compute_dps(OD.WORK_DPS)
        got = strong_rule(z, a - z, "GM")
        assert abs(got - ref) / ref < mp.mpf("1e-20"), (a, z, got, ref)
    print("check GM ok", flush=True)
    # P2: bulk coefficients at N = Z
    bulk = {}
    As = [120, 160, 200, 240, 280, 320, 360, 400, 428]
    x = [1 / mp.cbrt(a) for a in As]
    for r in RULES:
        y = [strong_rule(a // 2, a - a // 2, r) / a for a in As]
        c0, c1 = _line(x, y); bulk[r] = {"bulk_MeV": mp.nstr(c0, 8), "surface_MeV": mp.nstr(-c1, 8)}
    print("bulk", bulk, flush=True)
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"]); m_n = (m_p + mp.mpf(mt["summary"]["m_n_pred_MeV"])) / 2
    shell = OD.ShellAtCell(m_p, OD.Q0, OD.C_FCC)
    eps_fcc = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * OD.ce.HBAR_C_MEV_FM ** 2 / (2 * m_n * (OD.C_FCC * OD.LAM) ** 2)
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2: continue
        rows[(int(r["A"]), int(r["Z"]))] = (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
    base = json.loads((HERE.parent / "strong_ground_state_placement" / "binding-by-placement.json").read_text())
    keys = sorted(tuple(map(int, k.split(","))) for k in base)
    ame = {k: mp.mpf(base[f"{k[0]},{k[1]}"]["AME"]) for k in keys}
    tab = {r: {} for r in RULES}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        s0 = P.strong(Z, A - Z, "S0"); ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        lad = eps_fcc * OD.g_yukawa(A) * (lambda c: mp.mpf(c.numerator) / c.denominator)(L.ladder_coeff(A - Z, Z)); set_compute_dps(OD.WORK_DPS)
        for r in RULES:
            pre = b_strong - s0 + strong_rule(Z, A - Z, r) - ecv
            tab[r][(A, Z)] = pre + shell.delta_b(Z, A - Z, pre) - lad
        if i % 200 == 0: print("progress", i, len(keys), A, Z, flush=True)
    out = {"id": "strong-cell-cap", "prereg": "PREREGISTRATION.md", "n": len(keys), "bulk_N_eq_Z": bulk, "variants": {}}
    for r in RULES:
        t = tab[r]; err = {k: (t[k] - ame[k]) / ame[k] for k in keys}
        out["variants"][r] = {"mean_abs_pct": mp.nstr(100 * L.mean(abs(e) for e in err.values()), 6),
                              "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(t[k] - ame[k]) for k in keys) / mp.fsum(ame.values()), 6),
                              "signed_mean_pct_by_band": {n: mp.nstr(100 * L.mean(err[k] for k in keys if lo <= k[0] <= hi), 5) for n, lo, hi in OD.BANDS}}
        print(r, json.dumps(out["variants"][r]), flush=True)
    out["P1_MIN_le_GM_all"] = all(tab["MIN"][k] <= tab["GM"][k] + mp.mpf("1e-30") for k in keys)
    hv = lambda r: mp.mpf(out["variants"][r]["signed_mean_pct_by_band"]["A_151_plus"])
    out["pass"] = bool(max(hv("MIN"), hv("PROD")) - hv("GM") >= 1)
    print(json.dumps({k: out[k] for k in ("bulk_N_eq_Z", "P1_MIN_le_GM_all", "pass")}), flush=True)
    wb = WitnessBuilder("strong-cell-cap", engine="mpmath", output_dir=HERE)
    wb.add_assertion("GM_is_P_plus_ladder", computed=out["variants"]["GM"]["mean_abs_pct"][:4], expected="7.21",
                     source="strong-light-pauli.witness.json P+L mean 7.21041 %")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): cell caps GM / MIN / PROD / NONE on the p_pref + site-sum + ladder base; nothing wired.", **out}))

if __name__ == "__main__":
    main()
