#!/usr/bin/env python3
"""Global proton-outward placement scored with its own Coulomb (PREREGISTRATION.md). Scope (a); nothing wired."""
import importlib.util, json
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
def _load(name, rel):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / rel)
    mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod); return mod
C = _load("gsc", "strong_ground_state_coulomb/probe.py")
L = _load("lpa", "strong_light_pauli/probe.py")
G, P, O, OD, mp = C.G, C.P, C.O, C.OD, C.mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
set_compute_dps(OD.WORK_DPS)

def outward_placement(a, z):
    comp = P.prep(a); pts = P.PTS[:a]
    r2 = lambda i: sum(c * c for c in pts[i])
    pp = sorted(comp["p_pref"], key=lambda i: (-r2(i), -i)); npf = sorted(comp["n_pref"], key=lambda i: (-r2(i), -i))
    s = np.zeros(a, dtype=np.int64)
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): s[i] = 1
    return s

def main():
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
    arms = ["ROW", "IN-own", "OUT-own", "OUT+C"]
    tab = {x: {} for x in arms}; strong = {x: {} for x in arms[1:]}; ecs = {}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        oct_ = O.oct_term(Z, A - Z, "OV-any"); s0 = P.strong(Z, A - Z, "S0"); ec_row = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        lad = eps_fcc * OD.g_yukawa(A) * (lambda c: mp.mpf(c.numerator) / c.denominator)(L.ladder_coeff(A - Z, Z)); set_compute_dps(OD.WORK_DPS)
        s_in = G.pref_placement(A, Z); s_out = outward_placement(A, Z); s_oc, _it = C.search(A, s_out)
        st_row = P.strong(Z, A - Z, "TF"); set_compute_dps(OD.WORK_DPS)
        ec_here = {}
        for name, s, stv, ecv in (("ROW", None, st_row, ec_row), ("IN-own", s_in, None, None), ("OUT-own", s_out, None, None), ("OUT+C", s_oc, None, None)):
            if s is not None:
                stv, ecv = G.strong_mp(A, s), C.ec_mp(A, s); strong[name][(A, Z)] = stv
            ec_here[name] = ecv
            pre = b_strong - s0 + stv + oct_ - ecv
            tab[name][(A, Z)] = pre + shell.delta_b(Z, A - Z, pre) - lad
        ecs[(A, Z)] = ec_here
        if i % 200 == 0: print("progress", i, len(keys), A, Z, flush=True)
    out = {"id": "strong-outward-placement", "prereg": "PREREGISTRATION.md", "n": len(keys), "variants": {}}
    for name in arms:
        t = tab[name]; err = {k: (t[k] - ame[k]) / ame[k] for k in keys}
        out["variants"][name] = {"mean_abs_pct": mp.nstr(100 * L.mean(abs(e) for e in err.values()), 6),
                                 "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(t[k] - ame[k]) for k in keys) / mp.fsum(ame.values()), 6),
                                 "signed_mean_pct_by_band": {n: mp.nstr(100 * L.mean(err[k] for k in keys if lo <= k[0] <= hi), 5) for n, lo, hi in OD.BANDS}}
        print(name, json.dumps(out["variants"][name]), flush=True)
    pb = (208, 82)
    ecu = C.ec_uniform_mp(208, 82)
    out["E_C_208Pb_MeV"] = {k: mp.nstr(v, 8) for k, v in ecs[pb].items()} | {"uniform_on_strong_sites": mp.nstr(ecu, 8)}
    out["P1_OUT_EC_208_rel_below_uniform"] = mp.nstr((ecu - ecs[pb]["OUT-own"]) / ecu, 4)
    sel = [k for k in keys if k[0] >= 40 and 2 * k[1] < k[0]]
    out["P2_OUT_strong_below_IN_fraction"] = mp.nstr(mp.mpf(sum(strong["OUT-own"][k] < strong["IN-own"][k] for k in sel)) / len(sel), 4)
    hv = lambda n: mp.mpf(out["variants"][n]["signed_mean_pct_by_band"]["A_151_plus"])
    out["P3_OUT_above_IN_heavy"] = bool(hv("OUT-own") > hv("IN-own"))
    best = max(hv("OUT-own"), hv("OUT+C"))
    out["P4_best_within_1_of_ROW"] = bool(abs(best - hv("ROW")) <= 1)
    out["pass"] = bool(best - hv("ROW") >= 1)
    json.dump({f"{a},{z}": {n: mp.nstr(strong[n][(a, z)], 12) for n in strong} for a, z in keys}, open(HERE / "strong-by-arm.json", "w"), indent=0)
    print(json.dumps({k: v for k, v in out.items() if k != "variants"}, indent=1), flush=True)
    wb = WitnessBuilder("strong-outward-placement", engine="mpmath+numpy-search", output_dir=HERE)
    wb.add_assertion("ROW_is_P_plus_ladder", computed=out["variants"]["ROW"]["mean_abs_pct"][:4], expected="7.21",
                     source="strong-light-pauli.witness.json P+L mean 7.21041 %")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): global proton-outward L1_0 placement (outside-in) with Coulomb on its own proton pairs, "
                                  "plus Coulomb-aware swap search; + Pauli ladder; nothing wired.", **out}))

if __name__ == "__main__":
    main()
