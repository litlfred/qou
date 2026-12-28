#!/usr/bin/env python3
"""Surface-share attribution (PREREGISTRATION.md in this directory): a copy of
../bulk_terms_site_geometry/bulk_arms.py run at 50 digits. With NOSHARE=k every TFCG edge takes the share for k cells
(arm U4: NOSHARE=4). Usage: [NOSHARE=4] surface_share_arms.py F1. Output arm-F1.json / arm-F14.json here.

Original docstring follows. Bulk terms on the site-sum geometry: arms B0, B1, B2, B12 and diagnostic G3 (PREREGISTRATION.md).

Runs the production producer's own source (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`)
the same way `coulomb_fcc_site_radii/compensation_arm.py` does: every `ec_single_yukawa(Z, A, r0)` returns the
isospin-averaged FCC site-sum E_C(Z, A) at d = (3/2) lam_pi with the Y_half spread (arm X_half). On top of that:
  B1  a_kin_fcc evaluated at the site density rho_s = sqrt2/d^3 (factor (16 sqrt2/27)^(2/3));
  B2  the Slater Coulomb exchange -(3/4)(3/(2 pi))^(2/3) e^2 Z^(4/3)/R_s, R_s = d (3A/(4 pi sqrt2))^(1/3), added to E_C;
  B12 both;
  M0, M2  B0, B2 with every cell cap = min of its vertex caps (addendum 2);
  JL, JM  B2 with inter-quartet edge shares x J(4,4)/J(1,1), lowest-spin / Markov (addendum 3);
  MO1     B2 with the min cap and O1's octahedral weight (addendum 4);
  O1-O3   B2 with w_oct = n_eff(j) w_tet, the octahedral Turaev-Viro weight at edge label j (addendum 3).
All other terms are held. The producer's witness is never written. Nothing is fitted: g_v, g_s, kappa and the G3 fits
are diagnostics of the residual against AME2020 and feed nothing back.
Usage: bulk_arms.py C0|B0|B1|B2|B12|M0|M2|JL|JM|O1|O2|O3|MO1   (C0 = production ball Coulomb, for the G4/G5 diagnostics)
"""
import json
import sys
from collections import defaultdict
from pathlib import Path


HERE = Path(__file__).resolve().parents[1] / "bulk_terms_site_geometry"
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
arm = sys.argv[1]
ARMS3 = ("JL", "JM", "O1", "O2", "O3", "MO1", "S1", "S2", "S3", "S4", "F1", "F2", "L1", "L2")
assert arm in ("C0", "B0", "B1", "B2", "B12", "M0", "M2") + ARMS3, arm
SITE = arm != "C0"
USE_RHO = arm in ("B1", "B12")
USE_EX = arm in ("B2", "B12", "M2") + ARMS3
import os as _os
MINCAP = arm in ("M0", "M2", "MO1") or bool(_os.environ.get("MINCAP"))
# Addendum 3. Junction ratios J(4,4)/J(1,1) and octahedral n_eff, read from the 2026-12-05 witnesses.
_PR = HERE.parent
_JT = json.loads((_PR / "quartet_junction_weight" / "junction-transfer-table.witness.json").read_text())
_JM = json.loads((_PR / "quartet_junction_weight" / "junction-transfer-markov.witness.json").read_text())
_OT = json.loads((_PR / "octahedral_tv_weight" / "octahedral-tv.witness.json").read_text())
JR = {"JL": _JT["result"]["J_over_b"]["4,4"], "JM": _JM["result"]["J_over_J11_equals_over_b_pair"]["4,4"]}.get(arm)
NEFF = None if _os.environ.get("NOOCT") else {f"O{u['j']}": u["n_eff_full"] for u in _OT["uniform"]}.get("O1" if arm in ("MO1", "S1", "S2", "S3", "S4", "F1", "F2", "L1", "L2") else arm)
SYM = arm if arm in ("S1", "S2", "S3", "S4") else None  # addendum 7: cell-count symmetry term

import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402
# Addendum 9: j = 1 octahedral weights in tetrahedron units, same colour and mixed colour
_U1 = [u for u in _OT["uniform"] if u["j"] == 1][0]
_LNW = mp.log(mp.mpf(_U1["W_tet"]))
N_SAME = mp.log(mp.mpf(_U1["Z_same_k0"])) / _LNW
N_MIXED = mp.log(mp.mpf(_U1["Z_full"]) - mp.mpf(_U1["Z_same_k0"])) / _LNW

_SS = S.SiteSum(340)
_D = S.spacings(_SS.C)["D2"]
_A = S.spreads(_SS.C)["Y_half"]
_E2 = _SS.C["aq"] * _SS.C["hbar_c"]
_EX_C = mp.mpf(3) / 4 * (mp.mpf(3) / (2 * mp.pi)) ** (mp.mpf(2) / 3)
AKIN_SCALE = (16 * mp.sqrt(2) / 27) ** (mp.mpf(2) / 3)


def r_s(a):
    """Radius of the uniform ball holding A sites at the site density sqrt2/d^3, fm."""
    return _D * mp.cbrt(3 * mp.mpf(a) / (4 * mp.pi * mp.sqrt(2)))


def e_x(z, a):
    if z < 2:
        return mp.mpf(0)
    return -_EX_C * _E2 * mp.mpf(z) ** (mp.mpf(4) / 3) / r_s(a)


def _site_ec(z, a):
    if a > 340:
        raise ValueError(f"A = {a} beyond the site table")
    v = mp.mpf(_SS.E_C(z, a, _D, _A))
    return v + e_x(z, a) if USE_EX else v


# 50 digits: the producer iterates its Lipkin-Nogami solver to a 1e-40 fixed point, out of reach at 30.
src = PROD.read_text(encoding="utf-8").replace("WORK_DPS = 110","WORK_DPS = 50")
import os
if os.environ.get("NOSHARE"):
    _a="tfcg_shares[comp[\"edge_nt\"][e] + comp[\"edge_no\"][e]]"
    assert src.count(_a)>=1
    src=src.replace(_a,"tfcg_shares[int(os.environ[\"NOSHARE\"])]")

yuk = ("    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:\n"
       "        if z_i < 2 or a_i < 1:\n            return zero\n")
akin = "    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * ((m_pi ** 2) / m_p_pred)\n"
edits = [
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            if arm_name.startswith('arm_4'):\n"
     "                _H.setdefault('terms', {})[(zi, ni)] = (ec_val, e_sym_val)\n"
     "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
    ("    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n",
     "    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n    _H['a_vol'] = a_vol_tfcg\n    _H['a_surf'] = a_surf_tfcg\n"),
]
if SITE:
    edits.append((yuk, yuk + "        return _SITE(z_i, a_i)\n"))
if JR is not None:
    anchor = "            for e in comp[\"edges\"]\n        }\n        p_tfcg = precompute_incident_star_polynomials("
    assert src.count(anchor) == 1, "junction anchor"
    src = src.replace(anchor, anchor.replace("        p_tfcg =", "        sh_tfcg = {e_j: (s_j * _JR if _inter(comp['pts'][e_j[0]], comp['pts'][e_j[1]]) else s_j) "
                                               "for e_j, s_j in sh_tfcg.items()}\n        p_tfcg ="), 1)
if NEFF is not None:
    edits.append(("    w_oct = b_pair * (rho_q1 ** 4)\n", "    w_oct = b_pair * (rho_q1 ** 4)\n    w_oct = _NEFF * w_tet\n"))
if SYM is not None:
    # Addendum 7. Keep the heavy-shell spline in Z; regress Delta E_cell(A, D) = E(A, A/2) - E(A, (A-D)/2) on (D, D^2/A).
    edits.append(("        if ac == 4:\n            b_k4_tfcg = eval_poly_continuous(p_tfcg, two)\n",
                  "        _H.setdefault('polys', {})[ac] = p_tfcg\n        _H.setdefault('comps', {})[ac] = (comp, sh_tfcg)\n        if ac == 4:\n            b_k4_tfcg = eval_poly_continuous(p_tfcg, two)\n"))
    edits.append(("    _H['a_vol'] = a_vol_tfcg\n",
                  "    _H['a_vol'] = a_vol_tfcg\n    _cW, _cS = _SYMFIT(_H, eval_poly_continuous, (b_pair, b_like, w_face, w_tet, w_hinge))\n"))
    _es = "            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)\n"
    _cell = "(_cW * d_iso + _cS * mp.mpf(d_iso * d_iso) / am)"
    _new = (_es + "            e_sym_val = e_sym_val - " + _cell + "\n") if SYM == "S2" else (
        "            e_sym_val = -(a_kin_fcc / (one + kappa_ss * ua)) * (mp.mpf(d_iso * d_iso) / am) - " + _cell + "\n")
    edits.append((_es, _new))
    # The Q_beta evaluator carries its own copy of the symmetry term; give it the same replacement.
    _qb = "            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))\n"
    _cd = "((_cW * df + _cS * mp.mpf(df * df) / am) - (_cW * di + _cS * mp.mpf(di * di) / am))"
    _qn = (_qb + "            d_sym = d_sym - " + _cd + "\n") if SYM == "S2" else (
        "            d_sym = (-(a_eff / two) * (mp.mpf(df * df) / am)) - (-(a_eff / two) * (mp.mpf(di * di) / am)) - " + _cd + "\n")
    edits.append((_qb, _qn))
if arm in ("L1", "L2"):
    # Addendum 13: virial half coefficient = ((2 x0 + 1)/3)(a_vol + (9/5) a_kin), contact-force exchange.
    _X0 = "mp.mpf(0)" if arm == "L1" else "((one - mp.mpf('0.4357102469')) / (one + mp.mpf('0.4357102469')))"
    _CP = "(((two * " + _X0 + " + one) / three) * (a_vol_tfcg + (mp.mpf(9) / five) * a_kin_fcc))"
    _es = "            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)\n"
    edits.append((_es, "            e_sym_val = -(a_kin_fcc / (one + kappa_ss * ua)) * (mp.mpf(d_iso * d_iso) / am)"
                  " - (" + _CP + " / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 4)) / am)\n"))
    _qb = "            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))\n"
    edits.append((_qb, "            d_sym = (-(a_eff / two) * (mp.mpf(df * df - di * di) / am))"
                  " - (" + _CP + " / (one + kappa_ss * ua)) * (mp.mpf(df * (df + 4) - di * (di + 4)) / am)\n"))
    edits.append(("    _H['a_vol'] = a_vol_tfcg\n", "    _H['a_vol'] = a_vol_tfcg\n    _H['c_pot'] = " + _CP + "\n"))
if arm in ("F1", "F2"):
    # Addendum 10: the kinetic half softens with kappa_k (fermi-split.json, Y_half), the virial half keeps kappa_ss.
    _KK = json.loads((HERE / "fermi-split.json").read_text())["Y_half"]["kappa_k"]
    # Addendum 11 (F2): the virial half softens with kappa_v (contact isovector, int rho^2) instead of kappa_ss.
    _KV = ("mp.mpf('" + json.loads((HERE / "fermi-split.json").read_text())["Y_half"]["kappa_v"] + "')") if arm == "F2" else "kappa_ss"
    _es = "            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)\n"
    edits.append((_es, "            e_sym_val = -(a_kin_fcc / (one + mp.mpf('" + _KK + "') * ua)) * (mp.mpf(d_iso * d_iso) / am)"
                  " - (a_kin_fcc / (one + " + _KV + " * ua)) * (mp.mpf(d_iso * (d_iso + 4)) / am)\n"))
    _qb = "            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))\n"
    edits.append((_qb, "            _ak = a_kin_fcc / (one + mp.mpf('" + _KK + "') * ua)\n"
                  "            d_sym = (-_ak * (mp.mpf(df * df - di * di) / am)) - (a_kin_fcc / (one + " + _KV + " * ua)) * (mp.mpf(df * (df + 4) - di * (di + 4)) / am)\n"))
if USE_RHO:
    edits.append((akin, akin + "    a_kin_fcc = a_kin_fcc * _AKIN_SCALE\n    _H['a_kin_fcc'] = a_kin_fcc\n"))
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(COMP)]

if MINCAP:
    # Arm M (addendum 2): cell cap = min of the vertex caps, in place of their geometric mean.
    import unified_bstarstar_joint_probe as U
    usrc = Path(U.__file__).read_text(encoding="utf-8")
    old = "    def cap_root(k_arity: int, idxs: tuple[int, ...]) -> mp.mpf:\n        den = 1\n"
    assert usrc.count(old) == 1
    usrc = usrc.replace(old, old.replace("        den = 1\n", "        return min(mp.mpf(CAP_PORTS) / mp.mpf(eff[ix]) for ix in idxs)\n"), 1)
    exec(compile(usrc, U.__file__, "exec"), U.__dict__)
if _os.environ.get("HARMCAP"):
    # Addendum 2, arm H: pooled ports, cell cap = P / mean(eff) = harmonic mean of the vertex caps.
    import unified_bstarstar_joint_probe as U
    usrc = Path(U.__file__).read_text(encoding="utf-8")
    old = "    def cap_root(k_arity: int, idxs: tuple[int, ...]) -> mp.mpf:\n        den = 1\n"
    assert usrc.count(old) == 1
    usrc = usrc.replace(old, old.replace("        den = 1\n", "        return mp.mpf(CAP_PORTS) * len(idxs) / mp.mpf(sum(eff[ix] for ix in idxs))\n"), 1)
    exec(compile(usrc, U.__file__, "exec"), U.__dict__)


def _e_mf(comp, sh, wts, p):
    """Addendum 8: the cell count with every site at proton occupancy p (octahedra are Z-independent, left out)."""
    b_pair, b_like, w_face, w_tet, w_hinge = wts
    q = 1 - p
    pq = p * q
    e = sum(sh[e_] for e_ in comp["edges"]) * (b_like + 2 * pq * (b_pair - b_like))
    e += w_face * sum(c[3] for c in comp["tri_caps"]) * 3 * pq
    e += w_tet * sum(c[4] for c in comp["tet_caps"]) * 6 * pq * pq
    e += w_hinge * sum(c[6] for c in comp["hinge_caps"]) * (pq * pq * (p * p + q * q) + 8 * pq ** 3)
    return e


def _symfit(H, ev, wts):
    """Addendum 7: pooled least squares of Delta E_cell on (D, D^2/A); diagnostic third shape D^2/A^(4/3).
    Addendum 8 (S3): the same with the mean-field cell count."""
    pts = []
    for ac, poly in H["polys"].items():
        if ac == 4:
            continue
        if SYM in ("S3", "S4"):
            comp, sh = H["comps"][ac]
            e0 = _e_mf(comp, sh, wts, mp.mpf(1) / 2)
            for d in range(0, ac // 4 + 1, 2):
                pz = mp.mpf(ac - d) / (2 * ac)
                de = e0 - _e_mf(comp, sh, wts, pz)
                if SYM == "S4":  # addendum 9: same-colour octahedra weigh n_same, the rest n_mixed
                    s_ = pz ** 2 + (1 - pz) ** 2
                    de += (N_MIXED - N_SAME) * wts[3] * comp["oct_caps_sum"] * (s_ ** 3 - mp.mpf(1) / 8)
                pts.append((ac, d, de))
            continue
        e0 = ev(poly, mp.mpf(ac) / 2)
        for d in range(0, ac // 4 + 1, 2):
            pts.append((ac, d, e0 - ev(poly, mp.mpf(ac - d) / 2)))

    def fit(shapes):
        M = mp.matrix([[f(a, d) for f in shapes] for a, d, _ in pts])
        y = mp.matrix([v for *_, v in pts])
        c = mp.lu_solve(M.T * M, M.T * y)
        r = y - M * c
        return [c[i] for i in range(len(shapes))], mp.sqrt(sum(x ** 2 for x in r) / (len(pts) - len(shapes)))

    two_, rms2 = fit([lambda a, d: mp.mpf(d), lambda a, d: mp.mpf(d * d) / a])
    three_, rms3 = fit([lambda a, d: mp.mpf(d), lambda a, d: mp.mpf(d * d) / a,
                        lambda a, d: mp.mpf(d * d) / mp.mpf(a) ** (mp.mpf(4) / 3)])
    H["symfit"] = {"n_points": len(pts), "c_W": two_[0], "c_S": two_[1], "rms_MeV": rms2,
                   "diag_three_shape": {"c_W": three_[0], "c_S": three_[1], "c_S_surf": three_[2], "rms_MeV": rms3},
                   "points_A_D_dE": [[a, d, v] for a, d, v in pts]}
    return two_[0], two_[1]


def _wkb_or_nan(*a):
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": mp.nan}


g = {"_wkb_or_nan": _wkb_or_nan, "__name__": "bulk_terms_probe", "__file__": str(PROD), "_H": {},
     "_SITE": _site_ec, "_AKIN_SCALE": AKIN_SCALE,
     "_JR": mp.mpf(JR) if JR is not None else None, "_NEFF": mp.mpf(NEFF) if NEFF is not None else None,
     "_SYMFIT": _symfit, "_inter": lambda p, r: tuple(c // 2 for c in p) != tuple(c // 2 for c in r)}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
ame = {(e["Z"], e["N"]): e for e in json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]}
rows = []
K = mp.mpf(1000)
for (z, n), (ec, es) in H["terms"].items():
    e = ame.get((z, n))
    if not e or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    a = z + n
    rows.append((a, H["bmap"][(z, n)] - mp.mpf(str(e["binding_energy_per_A_keV"])) * a / K, ec, -es, z, n))


def median(v):
    v = sorted(v)
    m = len(v) // 2
    return v[m] if len(v) % 2 else (v[m - 1] + v[m]) / 2


band = lambda lo, hi: median([d for a, d, *_ in rows if lo <= a <= hi])  # noqa: E731


def normal_solve(cols, y):
    """Least squares by the exact normal equations (closed form), in mpmath at the producer's working precision."""
    k = len(cols)
    G = mp.matrix(k, k)
    b = mp.matrix(k, 1)
    for i in range(k):
        b[i] = mp.fsum(ci * yi for ci, yi in zip(cols[i], y))
        for j in range(k):
            G[i, j] = mp.fsum(ci * cj for ci, cj in zip(cols[i], cols[j]))
    c = mp.lu_solve(G, b)
    res = [yi - mp.fsum(c[i] * cols[i][t] for i in range(k)) for t, yi in enumerate(y)]
    return c, res, G


# isobar refit (same as T4/T5): one intercept per A (A >= 100, >= 5 members) plus kappa_C, kappa_S.
# The per-A intercepts are eliminated exactly by demeaning within each A (Frisch-Waugh-Lovell).
byA = defaultdict(list)
for r in rows:
    byA[r[0]].append(r)
As = sorted(a for a, rs in byA.items() if a >= 100 and len(rs) >= 5)
cx, cy, yy = [], [], []
for a in As:
    rs = byA[a]
    md, mc, ms = (mp.fsum(r[i] for r in rs) / len(rs) for i in (1, 2, 3))
    for r in rs:
        cx.append(r[2] - mc)
        cy.append(r[3] - ms)
        yy.append(r[1] - md)
coef, res_i, G_i = normal_solve([cx, cy], yy)
n_iso = len(yy)
s2 = mp.fsum(v * v for v in res_i) / (n_iso - len(As) - 2)
cov = s2 * G_i ** -1
# bulk gap and G3 residual shapes, measured bulk A >= 57
cls = g["classify_nuclear_phase"]
bulk = [(a, d, z) for a, d, _ec, _es, z, n in rows if a >= 57 and cls(z, n) == "bulkFccHoneycomb"]
Ab = [mp.mpf(a) for a, _, _ in bulk]
Zb = [mp.mpf(z) for _, _, z in bulk]
db = [d for _, d, _ in bulk]
T23, T13, T53 = mp.mpf(2) / 3, mp.mpf(1) / 3, mp.mpf(5) / 3


def lsq(cols):
    c, res, G = normal_solve(cols, db)
    s2g = mp.fsum(v * v for v in res) / (len(db) - len(cols))
    Gi = G ** -1
    return [c[i] for i in range(len(cols))], [mp.sqrt(s2g * Gi[i, i]) for i in range(len(cols))], mp.sqrt(s2g)


A23 = [a ** T23 for a in Ab]
coul = [z * z / a ** T13 for a, z in zip(Ab, Zb)]
cg, seg, rms_g = lsq([Ab, A23])
g3 = {"A,A^(2/3)": (cg, seg, rms_g), "A,Z^2/A^(1/3)": lsq([Ab, coul]), "A^(2/3),Z^2/A^(1/3)": lsq([A23, coul])}
# G4 (addendum 1, exploratory)
asym = [(a - 2 * z) ** 2 / a for a, z in zip(Ab, Zb)]
g4 = {"A,A^(2/3),(N-Z)^2/A": lsq([Ab, A23, asym]), "A,A^(5/3)": lsq([Ab, [a ** T53 for a in Ab]]),
      "A,A^(2/3),Z^2/A^(1/3)": lsq([Ab, A23, coul])}
ec208 = [ec for a, _d, ec, _es, z, _n in rows if a == 208 and z == 82]
out = {
    "arm": arm, "site_sum_coulomb": SITE, "junction_ratio": JR, "octahedron_n_eff": NEFF, "a_kin_scale": AKIN_SCALE if USE_RHO else 1, "coulomb_exchange": USE_EX,
    "E_x_208Pb_MeV": e_x(82, 208), "E_C_208Pb_MeV": ec208[0] if ec208 else None,
    "a_vol_tfcg": H["a_vol"], "a_surf_tfcg": H["a_surf"], "min_cell_cap": MINCAP,
    "binding_2548_median_pct": a4["binding_2548_median_pct"],
    "light_A_le_16_median_abs_pct": median(
        [abs(b / (mp.mpf(str(ame[k]["binding_energy_per_A_keV"])) * sum(k) / K) - 1) * 100
         for k, b in H["bmap"].items() if sum(k) <= 16 and k in ame and not ame[k].get("binding_energy_per_A_estimated")
         and ame[k].get("binding_energy_per_A_keV")]),
    "signed_median_dB_MeV": {"A57-150": band(57, 150), "A151-208": band(151, 208), "A>208": band(209, 999)},
    "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"],
    "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"],
    "qbeta_1013_unified_median_pct": a4["qbeta_1013_unified_median_pct"],
    "isobar_refit": {"n": n_iso, "kappa_C": coef[0], "kappa_C_se": mp.sqrt(cov[0, 0]),
                     "kappa_S": coef[1], "kappa_S_se": mp.sqrt(cov[1, 1])},
    "bulk_gap": {"n": len(db), "g_v": cg[0], "g_v_se": seg[0], "g_s": cg[1], "g_s_se": seg[1], "rms_MeV": rms_g,
                 "required_surface_over_volume": cg[1] / abs(cg[0])},
    "G3_residual_shapes": {k: {"coef": v[0], "se": v[1], "rms_MeV": v[2]} for k, v in g3.items()},
    "G4_residual_shapes": {k: {"coef": v[0], "se": v[1], "rms_MeV": v[2]} for k, v in g4.items()},
    "cell_symmetry_fit": H.get("symfit"), "lane_c_pot_MeV": H.get("c_pot"),
    "B_model_MeV_by_Z_N": {f"{z},{n}": b for (z, n), b in sorted(H["bmap"].items())},
    "bulk_rows_A_Z_dB_EC": [[a, z, d, ec] for a, d, ec, _es, z, n in rows if a >= 57 and cls(z, n) == "bulkFccHoneycomb"],
}
_mpj = lambda x: mp.nstr(x, 20)  # noqa: E731  (mpmath values written as decimal strings; no float64)
(Path(__file__).resolve().parent / f"arm-{arm}{os.environ.get('NOSHARE','')}{'M' if os.environ.get('MINCAP') else ''}{'X' if os.environ.get('NOOCT') else ''}{'H' if os.environ.get('HARMCAP') else ''}.json").write_text(json.dumps(out, indent=1, default=_mpj) + "\n")
print(json.dumps({k: v for k, v in out.items() if k not in ("B_model_MeV_by_Z_N", "bulk_rows_A_Z_dB_EC")}, indent=1, default=_mpj))
