#!/usr/bin/env python3
"""Ground-state placement with Coulomb on the actual proton sites (PREREGISTRATION.md). Scope (a); nothing wired."""
import importlib.util, json, sys
from collections import Counter
from fractions import Fraction
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("gsp", HERE.parent / "strong_ground_state_placement" / "probe.py")
G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
spec2 = importlib.util.spec_from_file_location("lpa", HERE.parent / "strong_light_pauli" / "probe.py")
L = importlib.util.module_from_spec(spec2); spec2.loader.exec_module(L)
P, O, OD, mp = G.P, G.O, G.OD, G.mp
sys.path.insert(0, str(HERE.parent / "coulomb_lattice_strand_sum"))
import lattice_strand_sum_probe as LS  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(OD.WORK_DPS)
D_STEP = mp.mpf(3) / 2 * OD.LAM; A_RNG = OD.LAM * OD.A_YUK
_V = {}
def V_mp(d2):
    """site-sum pair potential at squared lattice distance d2 (NN = 2)."""
    if d2 not in _V:
        _V[d2] = LS.V(D_STEP * mp.sqrt(mp.mpf(d2) / 2), A_RNG, OD.ALPHA_HC, mp.mpf(1))
    return _V[d2]

_D2 = {}
def d2mat(a):
    if a not in _D2:
        pts = np.array(P.PTS[:a], dtype=np.int64)
        diff = pts[:, None, :] - pts[None, :, :]
        _D2[a] = (diff ** 2).sum(-1)
    return _D2[a]

_VM = {}
def vmat(a):
    if a not in _VM:
        d2 = d2mat(a); vm = np.zeros((a, a))
        for v in np.unique(d2):
            if v: vm[d2 == v] = float(V_mp(int(v)))
        _VM[a] = vm
    return _VM[a]

def ec_mp(a, s):
    d2 = d2mat(a); idx = np.where(s == 1)[0]
    sub = d2[np.ix_(idx, idx)]; iu = np.triu_indices(len(idx), 1)
    return mp.fsum(n * V_mp(int(k)) for k, n in Counter(sub[iu].tolist()).items())

def ec_uniform_mp(a, z):
    if z < 2: return mp.mpf(0)
    d2 = d2mat(a); iu = np.triu_indices(a, 1)
    tot = mp.fsum(n * V_mp(int(k)) for k, n in Counter(d2[iu].tolist()).items())
    return tot * z * (z - 1) / (a * (a - 1))

def full(d, vm, s):
    return G.energy(d, s) - 0.5 * float(s @ vm @ s)

def search(a, s0):
    d = G.arrays(a); vm = vmat(a); s = s0.copy(); cur = full(d, vm, s); it = 0
    while True:
        g = G.flip_gains(d, s)
        pot = vm @ s
        g = g + np.where(s == 1, pot, -pot)
        ps = np.where(s == 1)[0]; ns = np.where(s == 0)[0]
        if not len(ps) or not len(ns): break
        tp = ps[np.argsort(-g[ps])[:24]]; tn = ns[np.argsort(-g[ns])[:24]]
        pairs = sorted(((g[i] + g[j], i, j) for i in tp for j in tn), reverse=True)
        moved = False
        for _gg, i, j in pairs[:200]:
            s[i], s[j] = 0, 1
            e2 = full(d, vm, s)
            if e2 > cur + 1e-9 * max(1.0, abs(cur)):
                cur = e2; moved = True; it += 1; break
            s[i], s[j] = 1, 0
        if not moved: break
    return s, it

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
    arms = ["G_committed", "U", "S", "C"]
    tab = {x: {} for x in arms}; tabL = {x: {} for x in arms}; ecs = {}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, _ec, bs = rows[(A, Z)]
        b_strong = bp - bs + _ec
        oct_ = O.oct_term(Z, A - Z, "OV-any"); s0 = P.strong(Z, A - Z, "S0"); set_compute_dps(OD.WORK_DPS)
        lad = eps_fcc * OD.g_yukawa(A) * (lambda c: mp.mpf(c.numerator) / c.denominator)(L.ladder_coeff(A - Z, Z)); set_compute_dps(OD.WORK_DPS)
        sg, _ = G.ground_state(A, Z, G.pref_placement(A, Z))
        d, vm = G.arrays(A), vmat(A)
        sp = G.pref_placement(A, Z)
        start = sg if full(d, vm, sg) >= full(d, vm, sp) else sp
        sc, it = search(A, start)
        st_g, st_c = G.strong_mp(A, sg), G.strong_mp(A, sc)
        ec_u, ec_s, ec_c = ec_uniform_mp(A, Z), ec_mp(A, sg), ec_mp(A, sc)
        ecs[(A, Z)] = (ec_u, ec_s, ec_c, OD.coulomb_site_sum(Z, A)); set_compute_dps(OD.WORK_DPS)
        for name, stv, ecv in (("U", st_g, ec_u), ("S", st_g, ec_s), ("C", st_c, ec_c)):
            pre = b_strong - s0 + stv + oct_ - ecv
            tab[name][(A, Z)] = pre + shell.delta_b(Z, A - Z, pre)
        tab["G_committed"][(A, Z)] = mp.mpf(base[f"{A},{Z}"]["ground_state"])
        for name in arms: tabL[name][(A, Z)] = tab[name][(A, Z)] - lad
        if i % 200 == 0: print("progress", i, len(keys), A, Z, "iters", it, flush=True)
    out = {"id": "strong-ground-state-coulomb", "prereg": "PREREGISTRATION.md", "n": len(keys), "variants": {}}
    for lab, T in (("", tab), ("+ladder", tabL)):
        for name in arms:
            t = T[name]; err = {k: (t[k] - ame[k]) / ame[k] for k in keys}
            out["variants"][name + lab] = {
                "mean_abs_pct": mp.nstr(100 * L.mean(abs(e) for e in err.values()), 6),
                "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(t[k] - ame[k]) for k in keys) / mp.fsum(ame.values()), 6),
                "signed_mean_pct_by_band": {n: mp.nstr(100 * L.mean(err[k] for k in keys if lo <= k[0] <= hi), 5) for n, lo, hi in OD.BANDS}}
            print(name + lab, json.dumps(out["variants"][name + lab]), flush=True)
    pb = (208, 82)
    out["E_C_208Pb_MeV"] = {"uniform_on_strong_sites": mp.nstr(ecs[pb][0], 8), "strong_gs_placement": mp.nstr(ecs[pb][1], 8),
                            "coulomb_aware_placement": mp.nstr(ecs[pb][2], 8), "site_sum_row (fcc_ball sites)": mp.nstr(ecs[pb][3], 8)}
    heavy = [k for k in keys if k[0] >= 100]
    out["P3_C_ge_U_for_A>=100_fraction"] = mp.nstr(mp.mpf(sum(tab["C"][k] >= tab["U"][k] for k in heavy)) / len(heavy), 4)
    out["P2_S_lt_U_heavy_fraction"] = mp.nstr(mp.mpf(sum(tab["S"][k] < tab["U"][k] for k in keys if k[0] >= 151)) / sum(1 for k in keys if k[0] >= 151), 4)
    out["uniform_vs_row_site_set_EC_rel_median"] = mp.nstr(sorted(abs(ecs[k][0] - ecs[k][3]) / ecs[k][3] for k in keys if k[1] >= 2)[len([k for k in keys if k[1] >= 2]) // 2], 4)
    json.dump({f"{a},{z}": {n: mp.nstr(tab[n][(a, z)], 12) for n in arms} | {"EC_U": mp.nstr(ecs[(a, z)][0], 10), "EC_S": mp.nstr(ecs[(a, z)][1], 10), "EC_C": mp.nstr(ecs[(a, z)][2], 10)}
               for a, z in keys}, open(HERE / "binding-by-arm.json", "w"), indent=0)
    print(json.dumps({k: v for k, v in out.items() if k != "variants"}, indent=1), flush=True)
    wb = WitnessBuilder("strong-ground-state-coulomb", engine="mpmath+numpy-search", output_dir=HERE)
    wb.add_assertion("committed_G_reproduced", computed=out["variants"]["G_committed"]["mean_abs_pct"][:4], expected="4.47",
                     source="strong-ground-state-placement.witness.json ground_state mean 4.4772 %")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): ground-state placement with Coulomb summed over the actual proton sites on the strong's "
                                  "own FCC ball; arms U (uniform), S (strong-GS placement), C (Coulomb-aware placement), each +/- Pauli ladder.", **out}))

if __name__ == "__main__":
    main()
