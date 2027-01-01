#!/usr/bin/env python3
"""Proton placement as the strong ground state, and the S_A average (PREREGISTRATION.md). Scope (a); nothing wired.

Base: one density + octahedra + TF edges (one_density_octahedral_row.py, V5_TF_edges_plus_octahedra).
Only the proton placement in the strong count changes; Coulomb (site sum), octahedra and shell are the row's.
"""
import importlib.util, json, sys
from fractions import Fraction
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("octp", HERE.parent / "octahedral_cells" / "octahedral_cells_probe.py")
O = importlib.util.module_from_spec(spec); spec.loader.exec_module(O)
P, mp, OD = O.P, O.mp, O.OD
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import WitnessBuilder
from pauli_ladder_conditional import mean, median

ev = P.ev
B_PN = ev.b_pair_mev; B_LIKE = ev.b_pair_mev * ev.w_like_ratio
W_F = ev.b_pair_mev * ev.rho_q1; W_T = ev.b_pair_mev * ev.rho_q1 ** 2; W_H = ev.w_hinge
VAR = "TF"

_arr = {}
def arrays(a):
    """float64 incidence arrays for the strong count of the A-site ball (TF shares)."""
    if a in _arr: return _arr[a]
    comp = P.prep(a)
    E = np.array([(u, v) for u, v, _c in comp["edge_caps"]], dtype=np.int64).reshape(-1, 2)
    sh = np.array([float(P.share(VAR, *c)) for c in comp["cls"]])
    F = np.array([(i, j, k) for i, j, k, _c in comp["tri_caps"]], dtype=np.int64).reshape(-1, 3)
    fc = np.array([float(c) for *_x, c in comp["tri_caps"]])
    T = np.array([(i, j, k, m) for i, j, k, m, _c in comp["tet_caps"]], dtype=np.int64).reshape(-1, 4)
    tc = np.array([float(c) for *_x, c in comp["tet_caps"]])
    tidx = {tuple(t): n for n, t in enumerate(map(tuple, T.tolist()))}
    H = np.array([(tidx[tuple(t1)], tidx[tuple(t2)]) for _u, _v, t1, t2, _c in comp["hinge_caps"]], dtype=np.int64).reshape(-1, 2)
    hc = np.array([float(c) for *_x, c in comp["hinge_caps"]])
    _arr[a] = dict(comp=comp, E=E, sh=sh, F=F, fc=fc, T=T, tc=tc, H=H, hc=hc,
                   b=float(B_PN), bl=float(B_LIKE), wf=float(W_F), wt=float(W_T), wh=float(W_H))
    return _arr[a]

def energy(d, s):
    """strong count for placement s (int array, 1 = proton), float64."""
    E, F, T, H = d["E"], d["F"], d["T"], d["H"]
    mixed = s[E[:, 0]] != s[E[:, 1]]
    e = np.dot(d["sh"], d["bl"] + (d["b"] - d["bl"]) * mixed)
    cf = s[F].sum(1); f = d["wf"] * np.dot(d["fc"], (cf == 1) | (cf == 2))
    ct = s[T].sum(1); t2 = ct == 2; t = d["wt"] * np.dot(d["tc"], t2)
    h = d["wh"] * np.dot(d["hc"], t2[H[:, 0]] & t2[H[:, 1]]) if len(H) else 0.0
    return e + f + t + h

def flip_gains(d, s):
    """approximate gain of flipping each site alone (edges, triangles, tetrahedra; hinges left to the exact check)."""
    a = len(s); g = np.zeros(a)
    E = d["E"]
    if len(E):
        mixed = (s[E[:, 0]] != s[E[:, 1]]).astype(float)
        de = d["sh"] * (d["b"] - d["bl"]) * (1 - 2 * mixed)
        np.add.at(g, E[:, 0], de); np.add.at(g, E[:, 1], de)
    for M, w, ok in ((d["F"], d["wf"] * d["fc"], lambda c: (c == 1) | (c == 2)), (d["T"], d["wt"] * d["tc"], lambda c: c == 2)):
        if not len(M): continue
        c = s[M].sum(1); old = ok(c).astype(float)
        for col in range(M.shape[1]):
            si = s[M[:, col]]
            new = ok(c - si + (1 - si)).astype(float)
            np.add.at(g, M[:, col], w * (new - old))
    return g

def ground_state(a, z, start):
    d = arrays(a); s = start.copy(); cur = energy(d, s); it = 0
    while True:
        g = flip_gains(d, s)
        ps = np.where(s == 1)[0]; ns = np.where(s == 0)[0]
        if not len(ps) or not len(ns): break
        tp = ps[np.argsort(-g[ps])[:24]]; tn = ns[np.argsort(-g[ns])[:24]]
        pairs = sorted(((g[i] + g[j], i, j) for i in tp for j in tn), reverse=True)
        moved = False
        for _gg, i, j in pairs[:200]:
            s[i], s[j] = 0, 1
            e2 = energy(d, s)
            if e2 > cur + 1e-9 * max(1.0, abs(cur)):
                cur = e2; moved = True; it += 1; break
            s[i], s[j] = 1, 0
        if not moved: break
    return s, it

def pref_placement(a, z):
    comp = P.prep(a); pp, npf = comp["p_pref"], comp["n_pref"]
    s = np.zeros(a, dtype=np.int64)
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): s[i] = 1
    return s

def strong_mp(a, s):
    """exact-precision strong count for placement s, same terms as P.strong."""
    comp = P.prep(a); is_p = [bool(x) for x in s]
    e = mp.fsum(P.share(VAR, *c_) * (B_PN if is_p[u] != is_p[v] else B_LIKE) for c_, (u, v, _c) in zip(comp["cls"], comp["edge_caps"]))
    cells = (W_F * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + W_T * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + W_H * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells

def ff(x, k):
    r = 1
    for i in range(k): r *= x - i
    return r

def strong_avg(z, n):
    """S_A average over all placements of z protons, exact hypergeometric probabilities (Amendment 1)."""
    a = z + n; comp = P.prep(a)
    def pr(num, k): return Fraction(num, ff(a, k)) if ff(a, k) else Fraction(0)
    pe = pr(2 * z * n, 2); pf = pr(3 * (z * ff(n, 2) + ff(z, 2) * n), 3); pt = pr(6 * ff(z, 2) * ff(n, 2), 4)
    ph = pr(ff(z, 4) * ff(n, 2) + 8 * ff(z, 3) * ff(n, 3) + ff(z, 2) * ff(n, 4), 6)
    q = lambda fr: mp.mpf(fr.numerator) / fr.denominator
    sh = mp.fsum(P.share(VAR, *c_) for c_ in comp["cls"])
    e = sh * B_LIKE + (B_PN - B_LIKE) * q(pe) * sh
    return (e + W_F * q(pf) * mp.fsum(c for *_x, c in comp["tri_caps"]) + W_T * q(pt) * mp.fsum(c for *_x, c in comp["tet_caps"])
            + W_H * q(ph) * mp.fsum(c for *_x, c in comp["hinge_caps"]))

def main():
    set_compute_dps(OD.WORK_DPS)
    # check 0: re-implementation reproduces P.strong at the p_pref placement
    chk = {}
    for a, z in ((4, 2), (16, 8), (56, 26), (208, 82)):
        ref = P.strong(z, a - z, VAR); set_compute_dps(OD.WORK_DPS)
        mine = strong_mp(a, pref_placement(a, z)); fl = energy(arrays(a), pref_placement(a, z))
        chk[f"{a},{z}"] = {"rel_mp": mp.nstr(abs(mine - ref) / ref, 3), "rel_float": mp.nstr(abs(mp.mpf(fl) - ref) / ref, 3)}
        assert abs(mine - ref) / ref < mp.mpf("1e-20"), chk
    print("check0", chk, flush=True)

    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"])
    shell = OD.ShellAtCell(m_p, OD.Q0, OD.C_FCC)
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2: continue
        rows[(int(r["A"]), int(r["Z"]))] = (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
    ame = json.loads(OD.AME.read_text(), parse_float=str)["entries"]
    b_ame = {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None and (a, z) in rows:
            b_ame[(a, z)] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    keys = sorted(b_ame)
    tabs = {"row_p_pref": {}, "S_A_average": {}, "ground_state": {}}
    strong_of = {"row_p_pref": {}, "S_A_average": {}, "ground_state": {}}
    iters = {}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        oct_ = O.oct_term(Z, A - Z, "OV-any"); set_compute_dps(OD.WORK_DPS)
        # The mass table takes the better-bound of the two placements (owner card 2027-01-01 20:19Z); read the row there.
        s0, side = max((P.strong(z, A - z, "S0"), z) for z in {Z, A - Z})
        s_pref = P.strong(side, A - side, VAR); set_compute_dps(OD.WORK_DPS)
        s_avg = strong_avg(Z, A - Z)
        sg, it = ground_state(A, Z, pref_placement(A, Z)); iters[(A, Z)] = it
        s_gs = strong_mp(A, sg)
        for name, sv in (("row_p_pref", s_pref), ("S_A_average", s_avg), ("ground_state", s_gs)):
            pre = b_strong - s0 + sv + oct_ - ecv
            tabs[name][(A, Z)] = pre + shell.delta_b(Z, A - Z, pre)
            strong_of[name][(A, Z)] = sv
        if i % 200 == 0: print("progress", i, len(keys), A, Z, "iters", it, flush=True)

    json.dump({f"{a},{z}": {k: mp.nstr(tabs[k][(a, z)], 12) for k in tabs} | {"AME": mp.nstr(b_ame[(a, z)], 12)} for a, z in keys},
              open(HERE / "binding-by-placement.json", "w"), indent=0)
    out = {"id": "strong-ground-state-placement", "prereg": "PREREGISTRATION.md", "check0": chk, "sets": {"binding": len(keys)}, "variants": {}}
    for name, tab in tabs.items():
        errs = [abs(tab[k] - b_ame[k]) / b_ame[k] for k in keys]
        rows_ = [[mp.mpf(k[0]), mp.mpf(k[0]) ** (mp.mpf(2) / 3), mp.mpf((k[0] - 2 * k[1]) ** 2) / k[0], mp.mpf(k[1] * (k[1] - 1)) / mp.cbrt(k[0])] for k in keys]
        cf = P.lsq(rows_, [b_ame[k] - tab[k] for k in keys])
        out["variants"][name] = {
            "mean_abs_pct": mp.nstr(mean(errs) * 100, 6), "median_abs_pct": mp.nstr(median(errs) * 100, 6),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(tab[k] - b_ame[k]) for k in keys) / mp.fsum(b_ame[k] for k in keys), 6),
            "signed_mean_pct_by_band": {n: mp.nstr(mean([(tab[k] - b_ame[k]) / b_ame[k] for k in keys if lo <= k[0] <= hi]) * 100, 5)
                                        for n, lo, hi in OD.BANDS},
            "residual_projection_MeV_diagnostic_only": {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)},
            "err_4He_pct": (mp.nstr(100 * (tab[(4, 2)] - b_ame[(4, 2)]) / b_ame[(4, 2)], 5) if (4, 2) in tab else "not in the row's set")}
        print(name, json.dumps(out["variants"][name]), flush=True)
    # P1: N = Z, A <= 40
    nz = [k for k in keys if 2 * k[1] == k[0] and k[0] <= 40]
    out["P1_NZ_A<=40_max_change_pct"] = mp.nstr(max(abs(tabs["ground_state"][k] - tabs["row_p_pref"][k]) / b_ame[k] * 100 for k in nz), 5)
    # P2: gain by N - Z
    by = {}
    for k in keys:
        by.setdefault(min((k[0] - 2 * k[1]) // 10, 6), []).append(strong_of["ground_state"][k] - strong_of["row_p_pref"][k])
    out["P2_gain_MeV_by_NminusZ_decade"] = {str(10 * b) + "+": mp.nstr(mean(v), 5) for b, v in sorted(by.items())}
    # P5: charge symmetry of the ground state
    sym = []
    for (A, Z) in keys:
        if 2 * Z < A:
            sg2, _ = ground_state(A, A - Z, 1 - pref_placement(A, Z))  # start from the mirror of the p_pref placement
            sym.append((abs(energy(arrays(A), sg2) - float(strong_of["ground_state"][(A, Z)])) / float(strong_of["ground_state"][(A, Z)]), A, Z))
        if len(sym) >= 50: break
    out["P5_mirror_rel_gap_max"] = mp.nstr(max(x[0] for x in sym), 4)
    out["P5_mirror_rel_gap_mean"] = mp.nstr(sum(x[0] for x in sym) / len(sym), 4)
    # per-conversion strong step along isobars
    steps = {}
    for A in (40, 100, 208):
        zs = sorted(k[1] for k in keys if k[0] == A)
        st = {}
        for Z in zs:
            if (A, Z + 1) not in b_ame: continue
            st[str(Z)] = {name: mp.nstr(strong_of[name][(A, Z + 1)] - strong_of[name][(A, Z)], 5) for name in strong_of}
        steps[str(A)] = st
    out["per_conversion_strong_step_MeV"] = steps
    out["search_iterations"] = {"max": max(iters.values()), "mean": mp.nstr(mp.mpf(sum(iters.values())) / len(iters), 4)}
    json.dump({f"{a},{z}": {k: mp.nstr(strong_of[k][(a, z)], 12) for k in strong_of} for a, z in keys},
              open(HERE / "strong-by-placement.json", "w"), indent=0)
    print(json.dumps({k: v for k, v in out.items() if k != "variants"}, indent=1), flush=True)
    row_ref = json.loads((HERE.parent / "octahedral_cells" / "one-density-octahedral-row.witness.json").read_text())["variants"]["V5_TF_edges_plus_octahedra"]["mean_abs_pct"]
    wb = WitnessBuilder("strong-ground-state-placement", engine="mpmath+numpy-search", output_dir=HERE)
    wb.add_assertion("row_reproduced", computed=mp.nstr(mp.mpf(out["variants"]["row_p_pref"]["mean_abs_pct"]), 4), expected=mp.nstr(mp.mpf(row_ref), 4),
                     source="one-density-octahedral-row.witness.json V5_TF_edges_plus_octahedra mean")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): proton placement in the strong count as (i) p_pref (the row), (ii) S_A average, "
                                  "(iii) strong ground state by swap search; one-density + octahedra + TF base, site-sum Coulomb; nothing wired.",
                   **out}))

if __name__ == "__main__":
    main()
