#!/usr/bin/env python3
# polynomial_q_not_applicable: archimedean Coulomb decomposition and graph-circuit probe at proton-pinned q_0.
"""Attack the 3H Coulomb error (issue #10973). Preregistration: ./preregistration.md.

Sections (match the preregistered expectations):
  E1  decomposition of main's Delta E_C(3He-3H) into Cartan coefficient, EM unit, shape, radius.
  E2  exact identity E(s1+mu) - E(s1-mu) = 4 s 1^T W mu, checked numerically; quantum charge
      candidates C1-C4 at A = 3.
  E3  finite graph circuit: 1/2 q^T L^+ q, pair-only, and grounded (L + eps I)^{-1}.
  E4  infinite FCC lattice circuit (#10871's Green's function): nearest-neighbour ratio to 1/r.
  E5  c-free ratio rho = Delta E_C(14C->14N) / Delta E_C(3H->3He) under each shape.
  E6  candidate values of the cell radius coefficient c.
  E7  c-free ratio on every mirror pair.
  E10 pressure radius with #11007 shape and c = q0^2 (anchors N3, N1, NL).
  E9  spacing d candidates; isospin-uniform placement vs Thomson.
  E8  pressure-defined radius 1/sqrt(lambda_0) of the Dirichlet cluster; grounded circuit L_D^{-1}.

AME2020 / ENSDF numbers are COMPARISONS ONLY and enter no formula. mpmath throughout.
"""
from __future__ import annotations

import contextlib
import io
import json
import sys
from itertools import combinations
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
COMP = PROBES.parent
REPO = COMP.parent
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python",
             "computations/substrate", "computations", "computations/probes",
             "computations/probes/coulomb_pshell_shape"):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf  # noqa: E402

DPS = 50
set_compute_dps(DPS)

import coulomb_energy as ce  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

set_compute_dps(DPS)
Q0 = mpf(Q_50_DIGIT_STR)
CHECKS: list[tuple[str, bool]] = []


def check(name: str, ok: bool) -> None:
    CHECKS.append((name, bool(ok)))


def s(x, n=12) -> str:
    return mp.nstr(mpf(x), n)


def qn(n, q=Q0):
    """Symmetric q-number [n]_q = (q^n - q^-n)/(q - q^-1)."""
    return (q ** n - q ** (-n)) / (q - 1 / q)


# ── comparison data (AME2020 file in repo; ENSDF E_x) ─────────────────────────
AME = {}
for e in json.loads((COMP / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]:
    if not e.get("estimated", False):
        AME[(int(e["Z"]), int(e["A"]))] = e


def mex(z, a):
    return mpf(AME[(z, a)]["mass_excess_keV"]) / 1000


DELTA_NH = mex(0, 1) - mex(1, 1)                    # m_n - m_H, comparison
CDE_3 = mex(2, 3) - mex(1, 3) + DELTA_NH            # Coulomb displacement 3H/3He, comparison
EX_14N_T1 = mpf("2.312798")                          # ENSDF 14N 0+ T=1 analog, comparison
CDE_14 = (mex(7, 14) + EX_14N_T1) - mex(6, 14) + DELTA_NH
RHO_CMP = CDE_14 / CDE_3

out: dict = {"comparison_only": {"CDE_3H_3He_MeV": s(CDE_3), "CDE_14C_14N_T1_MeV": s(CDE_14),
                                 "rho_cmp": s(RHO_CMP), "Ex_14N_T1_MeV_ENSDF": s(EX_14N_T1)}}

# ── E1 decomposition ─────────────────────────────────────────────────────────
alpha_hc = ce.alpha_em_hbar_c_mev_fm()
lam_pi = ce.LAMBDA_BAR_PI_FM
alpha_mpi = alpha_hc / lam_pi
f_s = ce.qhankel_shape_factor()
f_ball = ce.uniform_ball_shape_factor()
geo3 = mp.sqrt(mpf(3) / 5) * mpf(3) ** (mpf(1) / 3)
dEC_main = mpf(str(ce.mirror_displacement_mev(2, 1, 3, cell="one")))
dEC_rebuilt = 2 * alpha_mpi * f_s / geo3
check("E1 rebuilt C_Q*alpha*m_pi*f/(sqrt(3/5)*3^(1/3)) equals main", abs(dEC_rebuilt - dEC_main) < mpf(10) ** -30)
dEC_ball = 2 * alpha_mpi * f_ball / geo3
r_eff = alpha_hc / dEC_main                              # 1/<1/r_pp> at c = 1, fm
ratio = dEC_main / CDE_3
out["E1"] = {
    "dEC_main_MeV": s(dEC_main), "C_Q": 2, "alpha_m_pi_MeV": s(alpha_mpi),
    "f_qhankel": s(f_s), "f_ball": s(f_ball), "geometry_sqrt35_3cuberoot": s(geo3),
    "dEC_ball_MeV": s(dEC_ball), "model_over_cmp": s(ratio),
    "pp_effective_distance_fm_c1": s(r_eff),
    "pp_effective_distance_needed_fm_cmp": s(alpha_hc / CDE_3),
    "single_factor_needed": {
        "c": s(ratio), "f_at_c1": s(f_s / ratio), "f_needed_over_ball": s(f_s / ratio / f_ball),
        "unit_alpha_m_pi_scale": s(1 / ratio)},
    "exchange_A_le_4_MeV": "0 (two 0s protons, opposite spins: no Fock term)",
    "status": {"C_Q": "exact", "alpha": "derived, conditional (Witten-kappa Gram sorry)",
               "m_pi": "CAL-3", "f": "derived for A<=4 (q-Hankel); ball imported A>=5",
               "A^(1/3)": "conditional (volume extensivity)", "c": "selected (=1)",
               "correlation_and_cm": "not in model"},
}
print(f"E1  dEC main {s(dEC_main,8)}  cmp {s(CDE_3,8)}  ratio {s(ratio,6)}  "
      f"alpha*m_pi {s(alpha_mpi,8)}  r_eff(c=1) {s(r_eff,6)} fm  needed {s(alpha_hc/CDE_3,6)} fm")

# ── E2 Cartan identity and quantum charge candidates ─────────────────────────
set_compute_dps(DPS)
W = mp.matrix([[mpf("0.3"), mpf("1.7"), mpf("-0.4")], [mpf("1.7"), mpf("2.1"), mpf("0.9")],
               [mpf("-0.4"), mpf("0.9"), mpf("0.5")]])
mu = mp.matrix([mpf(1) / 2, mpf(-1) / 2, mpf(1) / 2])
one = mp.matrix([1, 1, 1])
sh = mpf(1) / 2


def qform(v, M):
    return (v.T * M * v)[0]


lhs = qform(sh * one + mu, W) - qform(sh * one - mu, W)
rhs = 4 * sh * (one.T * W * mu)[0]
check("E2 identity E(s1+mu)-E(s1-mu) = 4 s 1^T W mu (random symmetric W)", abs(lhs - rhs) < mpf(10) ** -40)
# with W 1 = 0 the split vanishes
Wn = W - mp.matrix([[sum(W[i, k] for k in range(3)) / 3 for _ in range(3)] for i in range(3)])
Wn = (Wn + Wn.T) / 2
Wn = Wn - mp.matrix([[sum(Wn[i, k] for k in range(3)) / 3 for _ in range(3)] for i in range(3)])
Lk3 = mp.matrix([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
check("E2 kernel with W1=0 (graph Laplacian K3) gives zero mirror split",
      abs(qform(sh * one + mu, Lk3) - qform(sh * one - mu, Lk3)) < mpf(10) ** -40)
# quantum charge candidates, factor relative to classical at A = 3 (one pp pair)
cands = {
    "C1_classical": mpf(1),
    "C2_qnumber_pair_count_[Z][Z-1]/(Z(Z-1))": qn(2) * qn(1) / 2,
    "C3a_linear_weight_[2mu]_q_at_mu_half": qn(1),
    "C3b_linear_weight_[2mu]_{q^2}_from_q^{4mu}": (Q0 ** 2 - Q0 ** -2) / (Q0 ** 2 - Q0 ** -2),
}
# C4: R-matrix Cartan phase q^{2 mu_i mu_j}; energy coefficient = log of phase / log q = 2 mu_i mu_j
pp = 2 * (mpf(1) / 2) * (mpf(1) / 2)
nn = 2 * (mpf(-1) / 2) * (mpf(-1) / 2)
cands["C4_R_matrix_phase_q^{2mu mu}_mirror_split_pp_minus_nn"] = pp - nn
check("E2q C4 quadratic Cartan phase is mirror-even (pp = nn)", pp == nn)
needed = 1 / ratio
check("E2q no candidate C1-C3 within 5% of the needed factor",
      all(abs(v / needed - 1) > mpf("0.05") for k, v in cands.items() if not k.startswith("C4")))
out["E2"] = {"identity_check_abs": s(abs(lhs - rhs), 3),
             "candidates_factor": {k: s(v) for k, v in cands.items()},
             "needed_factor": s(needed), "q0_inv_sq_known_in_advance_post_hoc": s(Q0 ** -2)}
print("E2  candidates", {k: s(v, 6) for k, v in cands.items()}, " needed", s(needed, 6))

# ── E3 finite graph circuit ──────────────────────────────────────────────────


def laplacian(n, edges):
    L = mp.zeros(n, n)
    for i, j in edges:
        L[i, j] -= 1
        L[j, i] -= 1
        L[i, i] += 1
        L[j, j] += 1
    return L


def pinv_connected(L):
    n = L.rows
    J = mp.matrix([[mpf(1) / n] * n for _ in range(n)])
    return mp.inverse(L + J) - J


def total_E(qv, G):
    return qform(qv, G) / 2


def pair_E(qv, G):
    n = G.rows
    return mp.fsum(qv[i] * qv[j] * G[i, j] for i in range(n) for j in range(i + 1, n))


def vec(bits):
    return mp.matrix([mpf(b) for b in bits])


K3 = [(0, 1), (0, 2), (1, 2)]
P3 = [(0, 1), (1, 2)]
graphs3 = {"K3": K3, "P3": P3}
e3 = {}
for gname, edges in graphs3.items():
    L = laplacian(3, edges)
    Gp = pinv_connected(L)
    rows = {}
    for he3 in ([1, 1, 0], [1, 0, 1]):
        h3 = [1 - b for b in he3]                    # mirror: 3H = complement
        rows[f"3He{he3}"] = {
            "total_Lplus_split": s(total_E(vec(he3), Gp) - total_E(vec(h3), Gp)),
            "pair_Lplus_split": s(pair_E(vec(he3), Gp) - pair_E(vec(h3), Gp)),
            "grounded_pair_split": {
                str(eps): s(pair_E(vec(he3), mp.inverse(L + eps * mp.eye(3)))
                            - pair_E(vec(h3), mp.inverse(L + eps * mp.eye(3))))
                for eps in (mpf("0.1"), mpf(1), mpf(10))},
        }
        check(f"E3 {gname} 3He{he3}: total L+ energy mirror split is 0",
              abs(total_E(vec(he3), Gp) - total_E(vec(h3), Gp)) < mpf(10) ** -40)
    e3[gname] = rows
# K3 pair-only sign
Gk3 = pinv_connected(laplacian(3, K3))
check("E3 K3 pair-only L+ split negative (wrong sign)", pair_E(vec([1, 1, 0]), Gk3) < 0)
# K14: 14C (Z=6), 14N (Z=7), 14O (Z=8 = complement of 14C)
L14 = laplacian(14, [(i, j) for i in range(14) for j in range(i + 1, 14)])
G14 = pinv_connected(L14)
z = lambda k: vec([1] * k + [0] * (14 - k))  # noqa: E731
E14 = {k: total_E(z(k), G14) for k in (6, 7, 8)}
check("E3 K14 total L+ energy: 14C equals 14O (mirror pair, charge complement)",
      abs(E14[6] - E14[8]) < mpf(10) ** -40)
e3["K14_total_Lplus"] = {"14C": s(E14[6]), "14N": s(E14[7]), "14O": s(E14[8]),
                         "14N_minus_14C": s(E14[7] - E14[6])}
eps_list = (mpf("0.1"), mpf(1), mpf(10))
e3["K_n_grounded_pair_offdiag_formula"] = "1/(eps (n+eps)) : depends on eps (capacitance to ground)"
for eps in eps_list:
    Gg = mp.inverse(laplacian(3, K3) + eps * mp.eye(3))
    check(f"E3 K3 grounded pair split = 1/(eps(3+eps)) at eps={s(eps,2)}",
          abs((pair_E(vec([1, 1, 0]), Gg) - pair_E(vec([1, 0, 0]), Gg)) - 1 / (eps * (3 + eps)))
          < mpf(10) ** -40)
out["E3"] = e3
print("E3  K3 3He[1,1,0]", e3["K3"]["3He[1, 1, 0]"])
print("    P3", e3["P3"])
print("    K14", e3["K14_total_Lplus"])

# ── E4 / E5 FCC lattice circuit (#10871 Green's function) ────────────────────
with contextlib.redirect_stdout(io.StringIO()):
    import watson_cserti_fcc_greens_coulomb_probe as wf  # noqa: E402
    from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
set_compute_dps(40)
wf.WORK_DPS = 40
ev = wf.WatsonFccGreensEvaluator(n_theta=60, n_rho=120, max_coord=16)
I000, I110 = ev.I_fcc(0, 0, 0), ev.I_fcc(1, 1, 0)
# continuum-matched: G~ = (2 sqrt2 pi / d) I ; nn distance = d (for (1,1,0): (d/sqrt2)*sqrt2)
nn_lattice_over_cont = 2 * mp.sqrt(2) * mp.pi * I110
check("E4 Watson I_FCC(0)-I_FCC(1,1,0) = 1/3", abs(I000 - I110 - mpf(1) / 3) < mpf(10) ** -20)
out["E4"] = {"I000": s(I000), "I110": s(I110), "nn_lattice_over_1_over_r": s(nn_lattice_over_cont),
             "needs": "lattice spacing d (selected: d_Bor = 8 G_q hbar c / m_p in #10871) + q0^-2 factor (postulated)"}
print(f"E4  lattice/continuum at nearest neighbour {s(nn_lattice_over_cont, 6)}")

sites = build_fcc_shell_ordering(250)


def pair_cont(dx, dy, dz):
    return 1 / mp.sqrt(mpf(dx * dx + dy * dy + dz * dz))


_cache: dict = {}


def pair_watson(dx, dy, dz):
    k = tuple(sorted((abs(dx), abs(dy), abs(dz))))
    if k not in _cache:
        _cache[k] = 2 * mp.pi * ev.I_fcc(*k)   # same units as pair_cont (1/|v|, v in D_3 coords)
    return _cache[k]


def fcc_split(A, zlo, zhi, fn):
    st = sites[:A]
    elo, _ = wf.thomson_ground_state(st, zlo, fn)
    ehi, _ = wf.thomson_ground_state(st, zhi, fn)
    return ehi - elo


rho = {}
for tag, fn in (("fcc_thomson_continuum_1_over_r", pair_cont), ("fcc_thomson_watson_lattice", pair_watson)):
    d3 = fcc_split(3, 1, 2, fn)
    d14 = fcc_split(14, 6, 7, fn)
    rho[tag] = d14 / d3
# shape-factor models (c cancels)
g14 = mp.sqrt(mpf(3) / 5) * mpf(14) ** (mpf(1) / 3)
dEC14_main = mpf(str(ce.mirror_displacement_mev(7, 6, 14, cell="one")))
rho["main_qhankel3_ball14"] = dEC14_main / dEC_main
rho["all_ball"] = (12 * f_ball / g14) / (2 * f_ball / geo3)
_ps_path = COMP / "probes" / "coulomb_pshell_shape" / "coulomb_pshell_shape_probe.py"
_ps_src = _ps_path.read_text().replace("sys.exit(0 if ok else 1)", "pass")  # run the existing probe, keep its globals
ps_ns: dict = {"__file__": str(_ps_path), "__name__": "coulomb_pshell_shape_probe"}
with contextlib.redirect_stdout(io.StringIO()):
    exec(compile(_ps_src, str(_ps_path), "exec"), ps_ns)
set_compute_dps(DPS)
f6 = ps_ns["results"]["primary n_p = 0"][6]
f7 = ps_ns["results"]["primary n_p = 0"][7]
rho["pshell_wired_test_only"] = ((42 * f7 - 30 * f6) / g14) / (2 * f_s / geo3)
dEC14_pshell = alpha_mpi * (42 * f7 - 30 * f6) / g14
check("E5 main rho reproduces 3.209", abs(rho["main_qhankel3_ball14"] - mpf("3.2090")) < mpf("0.001"))
# preregistered prediction "no model within 5 %" is RECORDED, not gated: it failed for the FCC lattice.
pred_e5_held = all(abs(v / RHO_CMP - 1) > mpf("0.05") for v in rho.values())
out["E5"] = {"rho": {k: s(v) for k, v in rho.items()}, "rho_cmp": s(RHO_CMP),
             "rho_over_cmp": {k: s(v / RHO_CMP) for k, v in rho.items()},
             "dEC_14C_14N_main_c1_MeV": s(dEC14_main), "dEC_14C_14N_pshell_c1_MeV": s(dEC14_pshell),
             "f6_pshell": s(f6), "f7_pshell": s(f7),
             "prereg_none_within_5pct_held": pred_e5_held,
             "placement_note": "FCC rows use #10871 shell ordering and Thomson (energy-minimising) proton placement"}
print("E5  rho", {k: s(v, 6) for k, v in rho.items()}, " cmp", s(RHO_CMP, 6))

# ── E7 c-free ratio on every mirror pair (addendum, preregistered) ─────────
set_compute_dps(40)
fp = ps_ns["results"]["primary n_p = 0"]


def bsplit(zlo, zhi, A):
    return (mpf(AME[(zlo, A)]["binding_energy_total_keV"]) - mpf(AME[(zhi, A)]["binding_energy_total_keV"])) / 1000


base_cmp = bsplit(1, 2, 3)
base = {"main": dEC_main, "ball": 2 * alpha_mpi * f_ball / geo3, "pshell": dEC_main,
        "lattice_cont": fcc_split(3, 1, 2, pair_cont), "lattice_watson": fcc_split(3, 1, 2, pair_watson)}
e7 = []
dev = {k: [] for k in base}
for lbl, zlo, zhi, A in wf.MIRROR_PAIRS[1:]:
    gA = mp.sqrt(mpf(3) / 5) * mpf(A) ** (mpf(1) / 3)
    pair_ct = zhi * (zhi - 1) - zlo * (zlo - 1)
    vals = {
        "main": mpf(str(ce.mirror_displacement_mev(zhi, zlo, A, cell="one"))),
        "ball": alpha_mpi * pair_ct * f_ball / gA,
        "pshell": (alpha_mpi * (zhi * (zhi - 1) * fp[zhi] - zlo * (zlo - 1) * fp[zlo]) / gA
                   if zhi <= 8 and zlo >= 3 else None),
        "lattice_cont": fcc_split(A, zlo, zhi, pair_cont),
        "lattice_watson": fcc_split(A, zlo, zhi, pair_watson),
    }
    rc = bsplit(zlo, zhi, A) / base_cmp
    row = {"pair": lbl, "rho_cmp": s(rc)}
    for k, v in vals.items():
        if v is None:
            row[k] = None
            continue
        r = v / base[k] / rc
        row[k] = s(r)
        dev[k].append(abs(r - 1))
    e7.append(row)


def median(xs):
    xs = sorted(xs)
    m = len(xs)
    return (xs[m // 2] if m % 2 else (xs[m // 2 - 1] + xs[m // 2]) / 2) if m else None


med = {k: median(v) for k, v in dev.items()}
p1 = med["lattice_watson"] < med["main"] and med["lattice_cont"] < med["main"]
p2 = all(mpf(r["main"]) < 1 for r in e7)
p3 = all(mpf(r["main"]) < mpf(r["pshell"]) < mpf(r["lattice_watson"]) for r in e7 if r["pshell"] is not None)
out["E7"] = {"rows_rho_over_cmp": e7, "median_abs_dev": {k: s(v) for k, v in med.items()},
             "P1_lattice_beats_main": p1, "P2_main_all_below": p2, "P3_pshell_between": p3}
print("E7  median |rho/rho_cmp-1|", {k: s(v, 4) for k, v in med.items()}, " P1", p1, " P2", p2)
for r in e7:
    print("   ", r)

# ── E8 pressure-defined radius and pressure-grounded circuit (addendum, preregistered) ──
# Graph only: A-site FCC cluster (#10871 shell ordering), unit conductance on nearest-neighbour
# bonds, the 12 - deg missing neighbours of each site grounded. L_D = 12 I - Adj. Its ground
# amplitude has constant quantum pressure Q = lambda_0 (Bohm balance, #10906 qp_eq_of_stationary).
set_compute_dps(30)
NN = set(wf.FCC_NN_12)


def dirichlet_L(A):
    st = sites[:A]
    L = mp.matrix(A, A)
    for i in range(A):
        L[i, i] = 12
        for j in range(A):
            if i != j and tuple(st[i][k] - st[j][k] for k in range(3)) in NN:
                L[i, j] = -1
    return L


def lam0(A):
    E, _ = mp.eigsy(dirichlet_L(A))
    return min(E[i] for i in range(A))


def thomson_idx(st, K, z):
    """Same algorithm as #10871's thomson_ground_state, on an index kernel K."""
    n = len(st)
    nrm = [p[0] ** 2 + p[1] ** 2 + p[2] ** 2 for p in st]
    if z <= 1:
        return mpf(0)
    if n <= 16:
        return min(mp.fsum(K[c[a], c[b]] for a in range(z) for b in range(a + 1, z))
                   for c in combinations(range(n), z))
    i0, j0 = min(((i, j) for i in range(n) for j in range(i + 1, n)), key=lambda t: (K[t[0], t[1]], -nrm[t[0]]))
    ch = {i0, j0}
    pot = [K[i, i0] + K[i, j0] for i in range(n)]
    while len(ch) < z:
        nx = min((i for i in range(n) if i not in ch), key=lambda i: (pot[i], -nrm[i], i))
        ch.add(nx)
        for i in range(n):
            pot[i] += K[i, nx]
    eps = mpf(10) ** -20
    while True:
        best, sw = mpf(0), None
        for u in sorted(ch):
            for v in range(n):
                if v in ch:
                    continue
                g = pot[u] - (pot[v] - K[v, u])
                if g > best + eps:
                    best, sw = g, (u, v)
        if sw is None:
            break
        ch.remove(sw[0]); ch.add(sw[1])
        for i in range(n):
            pot[i] += K[i, sw[1]] - K[i, sw[0]]
    c = sorted(ch)
    return mp.fsum(K[c[a], c[b]] for a in range(z) for b in range(a + 1, z))


def v2_split(A, zlo, zhi):
    K = mp.inverse(dirichlet_L(A))
    for i in range(A):
        K[i, i] = 0          # pair energy only, the same convention as #10871 Thomson (self terms dropped)
    st = sites[:A]
    return thomson_idx(st, K, zhi) - thomson_idx(st, K, zlo)


RQ = {}
e8rows = []
pairs8 = [("14C/14N", 6, 7, 14)] + [(l, a, b, A) for l, a, b, A in wf.MIRROR_PAIRS[1:]]
for A in sorted({3} | {p[3] for p in pairs8}):
    RQ[A] = 1 / mp.sqrt(lam0(A))
v2_3 = v2_split(3, 1, 2)
dev8 = {"V1_main_f": [], "V1_ball": [], "V2_grounded": []}
for lbl, zlo, zhi, A in pairs8:
    rc = RHO_CMP if A == 14 else bsplit(zlo, zhi, A) / base_cmp
    pc = zhi * (zhi - 1) - zlo * (zlo - 1)
    v1m = (pc * f_ball) / (2 * f_s) * RQ[3] / RQ[A]
    v1b = mpf(pc) / 2 * RQ[3] / RQ[A]
    v2 = v2_split(A, zlo, zhi) / v2_3
    r = {"pair": lbl, "rho_cmp": s(rc), "RQ_A_over_RQ_3": s(RQ[A] / RQ[3]),
         "A13_over_313": s((mpf(A) / 3) ** (mpf(1) / 3)),
         "V1_main_f": s(v1m / rc), "V1_ball": s(v1b / rc), "V2_grounded": s(v2 / rc)}
    e8rows.append(r)
    if A != 14:
        dev8["V1_main_f"].append(abs(v1m / rc - 1)); dev8["V1_ball"].append(abs(v1b / rc - 1))
        dev8["V2_grounded"].append(abs(v2 / rc - 1))
med8 = {k: median(v) for k, v in dev8.items()}
q2 = all(mpf(r["V1_ball"]) > 1 for r in e8rows)
q3 = all(mpf(r["V2_grounded"]) < 1 for r in e8rows)
out["E8"] = {"lambda0_bond_units": {A: s(1 / RQ[A] ** 2) for A in RQ},
             "R_Q_bond_units": {A: s(RQ[A]) for A in RQ},
             "rows_rho_over_cmp": e8rows, "median_abs_dev_mirror7": {k: s(v) for k, v in med8.items()},
             "Q1_no_c_only_ratios": True,
             "Q1_reason": "lambda0 has units 1/(bond length)^2; MeV needs alpha hbar c / bond length, a length the graph does not fix",
             "Q2_V1_overshoots_held": q2, "Q3_V2_undershoots_held": q3}
print("E8  R_Q", {A: s(v, 5) for A, v in RQ.items()})
print("E8  median", {k: s(v, 4) for k, v in med8.items()}, " Q2", q2, " Q3", q3)
for r in e8rows:
    print("   ", r)

# ── E6 cell radius candidates ────────────────────────────────────────────────
set_compute_dps(DPS)
wit = json.loads((COMP / "probes" / "watson-cserti-fcc-greens-coulomb-probe.witness.json").read_text())


def find_key(d, key):
    if isinstance(d, dict):
        for k, v in d.items():
            if k == key:
                return v
            r = find_key(v, key)
            if r is not None:
                return r
    return None


d_bor = mpf(find_key(wit, "d_Bor_fm"))
c_cands = {
    "c=1 (main)": mpf(1),
    "c^3=3/2 (#10962 arm)": (mpf(3) / 2) ** (mpf(1) / 3),
    "d_Bor as pp distance (#10871, no blob)": d_bor / r_eff,
    "d_Bor * q0^2 (#10871 with postulated blob)": d_bor * Q0 ** 2 / r_eff,
}
out["E6"] = {"c_needed_cmp": s(ratio), "candidates_c": {k: s(v) for k, v in c_cands.items()},
             "candidates_c_over_needed": {k: s(v / ratio) for k, v in c_cands.items()},
             "d_Bor_fm": s(d_bor), "forced": "none"}
print("E6  c candidates", {k: s(v, 6) for k, v in c_cands.items()}, " needed", s(ratio, 6))

# ── E9 spacing d and placement (addendum, preregistered) ─────────────────────
set_compute_dps(40)


def unif_split(A, zlo, zhi, fn):
    """Isospin-symmetric reading: every site pair carries <Q_i Q_j> = Z(Z-1)/(A(A-1))."""
    st = sites[:A]
    S = mp.fsum(fn(st[i][0] - st[j][0], st[i][1] - st[j][1], st[i][2] - st[j][2])
                for i in range(A) for j in range(i + 1, A))
    return mpf(zhi * (zhi - 1) - zlo * (zlo - 1)) / (A * (A - 1)) * S


u3 = unif_split(3, 1, 2, pair_watson)
e9rows, dev9 = [], []
for lbl, zlo, zhi, A in [("14C/14N", 6, 7, 14)] + list(wf.MIRROR_PAIRS[1:]):
    rc = RHO_CMP if A == 14 else bsplit(zlo, zhi, A) / base_cmp
    r = unif_split(A, zlo, zhi, pair_watson) / u3 / rc
    e9rows.append({"pair": lbl, "uniform_watson_rho_over_cmp": s(r)})
    if A != 14:
        dev9.append(abs(r - 1))
med_unif = median(dev9)
t1b = abs(med_unif - med["ball"]) < abs(med_unif - med["lattice_watson"])
# physical energy of a D_3 displacement v: alpha hbar c * sqrt(2)/d * K(v) (r_phys = d |v| / sqrt(2))
d_needed = {
    "thomson_1_over_r": alpha_hc * mp.sqrt(2) * fcc_split(3, 1, 2, pair_cont) / CDE_3,
    "thomson_watson": alpha_hc * mp.sqrt(2) * fcc_split(3, 1, 2, pair_watson) / CDE_3,
    "uniform_watson": alpha_hc * mp.sqrt(2) * u3 / CDE_3,
}
d_cands = {"lambda_bar_pi": lam_pi, "d_Bor = 8 G_q hbar c/m_p": d_bor,
           "sqrt2 d_Bor": mp.sqrt(2) * d_bor, "d_Bor q0^2 (post hoc)": d_bor * Q0 ** 2}
d_vol_main = (mp.sqrt(2) * 4 * mp.pi / 3) ** (mpf(1) / 3) * lam_pi   # FCC cell volume = main's c=1 cell volume
out["E9"] = {"rows": e9rows, "median_abs_dev_uniform_watson": s(med_unif),
             "T1b_uniform_closer_to_ball_held": t1b,
             "T1a": "Thomson forced only for a classical (definite) placement; an isospin eigenstate gives the uniform average",
             "d_needed_fm_cmp_only": {k: s(v) for k, v in d_needed.items()},
             "d_candidates_fm": {k: s(v) for k, v in d_cands.items()},
             "d_candidates_over_needed_thomson_watson": {k: s(v / d_needed["thomson_watson"]) for k, v in d_cands.items()},
             "d_volume_matched_to_main_c1_fm": s(d_vol_main),
             "d_Bor_provenance": "8 G_q and m_p are chosen in #10871; WatsonFccThomsonBlobCoulombClass carries scale_mev as a field",
             "T2_forced": "none"}
print("E9  uniform median", s(med_unif, 4), " T1b", t1b)
print("E9  d needed", {k: s(v, 6) for k, v in d_needed.items()})
print("E9  d cands / needed", {k: s(v / d_needed["thomson_watson"], 5) for k, v in d_cands.items()})
for r in e9rows:
    print("   ", r)

# ── E10 pressure radius with #11007's shape and c = q0^2 (addendum, preregistered) ──
set_compute_dps(30)
RQ[1] = 1 / mp.sqrt(mpf(12))
c_q0 = Q0 ** 2


def f_derived(A, Z):
    """#11007's shape_factor(A, 'derived', Z): q-Hankel A <= 4; p-shell 5 <= A <= 16, 3 <= Z <= 8."""
    if A <= 4:
        return f_s
    if A <= 16 and Z <= 8:
        return f_s if Z <= 2 else fp[Z]
    return f_ball


def radius(A, law):
    if law == "A13":
        return c_q0 * lam_pi * mpf(A) ** (mpf(1) / 3)
    if law == "N3":
        return c_q0 * lam_pi * mpf(3) ** (mpf(1) / 3) * RQ[A] / RQ[3]
    if law == "N1":
        return c_q0 * lam_pi * RQ[A] / RQ[1]
    if law == "NL":
        return c_q0 * lam_pi * RQ[A]
    raise ValueError(law)


e10 = []
laws = ("A13", "N3", "N1", "NL")
for lbl, zlo, zhi, A in [("3H/3He", 1, 2, 3), ("14C/14N(T=1)", 6, 7, 14)] + list(wf.MIRROR_PAIRS[1:]):
    cmp_ = CDE_14 if A == 14 else bsplit(zlo, zhi, A)
    num = alpha_hc * (zhi * (zhi - 1) * f_derived(A, zhi) - zlo * (zlo - 1) * f_derived(A, zlo))
    row = {"pair": lbl, "cmp_MeV": s(cmp_)}
    for law in laws:
        v = num / (mp.sqrt(mpf(3) / 5) * radius(A, law))
        row[law + "_MeV"] = s(v)
        row[law + "_err_pct"] = s(100 * (v / cmp_ - 1), 6)
    e10.append(row)
mir = [r for r in e10 if r["pair"] not in ("14C/14N(T=1)",)]
r1 = all(abs(mpf(r["N3_err_pct"])) <= 12 for r in mir[1:])
r2 = all(mpf(r["N1_err_pct"]) > 0 for r in e10) and mpf(e10[0]["N1_err_pct"]) > 25
out["E10"] = {"rows": e10, "c": "q0^2 (Conditional row of #11007; post hoc per #10932)",
              "R1_N3_within_12pct_held": r1, "R2_N1_overshoots_held": r2,
              "R3": "no anchor derived; c stays a selection"}
print("E10  R1", r1, " R2", r2)
for r in e10:
    print("    ", r["pair"], {k: r[k + "_err_pct"] for k in laws})

npass = sum(ok for _, ok in CHECKS)
for name, ok in CHECKS:
    print(("PASS " if ok else "FAIL ") + name)
print(f"{npass}/{len(CHECKS)} checks")
out["checks"] = [{"name": n, "pass": ok} for n, ok in CHECKS]
(HERE / "coulomb-error-attack.witness.json").write_text(json.dumps(
    q0_stamped({"schema": "qou-probe-witness", "scriptFile": "coulomb_error_attack_probe.py", "issue": 10973,
     "q0": Q_50_DIGIT_STR, "dps": DPS, "data": out}, "proton"), indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")
sys.exit(0 if npass == len(CHECKS) else 1)
