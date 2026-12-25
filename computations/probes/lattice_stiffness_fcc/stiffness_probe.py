"""Quadrupole stiffness of deformed FCC clusters: port-capped arm_4 bond energy against raw missing neighbours.

See PREREGISTRATION.md (pushed before this file). Diagnostic only, nothing wired, no measured nuclear input.

    python3 computations/probes/lattice_stiffness_fcc/stiffness_probe.py [--gate-only] [--write-out]

Writes stiffness.witness.json (and stiffness.out.txt when --write-out or --gate-only is passed) next to this file.
"""
from __future__ import annotations

import itertools
import json
import math
import os
import sys
import time
from collections import defaultdict
from decimal import Decimal
from fractions import Fraction
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "85")

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
    "computations/probes/coulomb_fcc_site_radii",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
import numpy as np  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)
from unified_bstarstar_joint_probe import (  # noqa: E402
    build_tfcg_oct_complex,
    eval_poly_continuous,
    group_td_stars,
    precompute_incident_star_polynomials,
)
import sitesum  # noqa: E402

# production's own a_vol, a_surf as its witness records them (gate G0)
PROD_WITNESS = REPO / "computations" / "nuclear" / "nilsson-oddodd-qbeta-and-translead-qalpha.witness.json"

NUCLEI = ((150, 62), (166, 68), (238, 92))
BETA_FRACS = tuple(Fraction(-10 + k, 40) for k in range(23))
BETAS = [float(b) for b in BETA_FRACS]
BETAS_STR = [str((Decimal(-250 + 25 * k) / Decimal(1000)).normalize()) for k in range(23)]
AXES = {"100": (0.0, 0.0, 1.0), "110": (1.0, 1.0, 0.0), "111": (1.0, 1.0, 1.0)}
LEB26_FRAC = {"100": Fraction(6, 21), "110": Fraction(48, 105), "111": Fraction(72, 280)}
LEB14_FRAC = {"100": Fraction(6, 15), "110": Fraction(0, 1), "111": Fraction(24, 40)}
_NMP = int(os.environ.get("PROBE_MP", "4"))  # offsets per axis on [0, 2); addendum 2 uses 8
MP_IDX = tuple(range(_NMP))
MP = tuple((2 * i + 1) / _NMP for i in MP_IDX)
MP_STR = tuple(str((Decimal(2 * i + 1) / Decimal(_NMP)).normalize()) for i in MP_IDX)
TAG = "" if _NMP == 4 else f"-mp{_NMP}"
HEAVY_FCC_SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)
FN = ("M_raw", "M_port", "M_gm", "M_tet", "B_arm4", "S_coul")


# ── arm_4 constants, built at 85-dps exactly as lipkin_nogami_shared_core_qbeta_qalpha_probe.main does ──
def arm4_constants():
    set_compute_dps(DPS)
    one = mp.mpf(1)
    q0 = q_at(DPS)
    q_inv = one / q0
    h = q0 - q_inv
    hbar = one - q_inv
    qn = lambda m: (q0 ** m - q0 ** (-m)) / h  # noqa: E731
    z_markov = q0 ** 3 / (q0 ** 2 + one)
    q_half_inv = one / mp.sqrt(q0)
    m_e = mp.mpf(str(M_E_MEV))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=DPS)
    q_m1 = (one + q0) / hbar ** 3
    rho = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta = qn(2) ** 2 / (qn(3) ** 2 * qn(4))
    b_pair = m_e * q_m1 * slot1["b1_k2_markov"]
    c = {
        "b_pair": b_pair,
        "b_like": b_pair * slot1["w_like_over_pn"],
        "w_face": b_pair * rho,
        "w_tet": b_pair * rho ** 2,
        "w_oct": b_pair * rho ** 4,
    }
    c["w_hinge"] = c["w_tet"] * eta
    c["shares"] = {k: z_markov * q_half_inv ** k for k in range(5)}
    return c


def hole_key(p):
    return ((2 * p[0] - 1) ** 2 + (2 * p[1] - 1) ** 2 + (2 * p[2] - 1) ** 2, p)


def arm4_bond_ref(pts_sorted, C):
    """Reference B_arm4 via full polynomial table (used by G0 self-check against fast_cluster_eval)."""
    one = mp.mpf(1)
    A = len(pts_sorted)
    comp = build_tfcg_oct_complex(A, pts_sorted, {})
    stars = group_td_stars(comp["p_pref"], comp["pts"]) + group_td_stars(comp["n_pref"], comp["pts"])
    deg = comp["deg"]
    sh = {
        e: (one if (deg[e[0]] <= 3 and deg[e[1]] <= 3) else C["shares"][comp["edge_nt"][e] + comp["edge_no"][e]])
        for e in comp["edges"]
    }
    polys = precompute_incident_star_polynomials(
        comp, stars, sh, C["b_pair"], C["b_like"], C["w_face"], C["w_tet"], C["w_hinge"]
    )
    return eval_poly_continuous(polys, mp.mpf(A) / 2) + C["w_oct"] * comp["oct_caps_sum"]


# ── deformed cluster selection ──
_R = 10
_LAT = np.array(
    [p for p in itertools.product(range(-_R, _R + 2), repeat=3) if sum(p) % 2 == 0], dtype=np.int64
)
_LEX = np.lexsort((_LAT[:, 2], _LAT[:, 1], _LAT[:, 0]))
_LEXRANK = np.empty(len(_LAT), dtype=np.int64)
_LEXRANK[_LEX] = np.arange(len(_LAT))


def select(A, beta, u, n):
    a2 = beta * math.sqrt(5 / (4 * math.pi))
    a0 = -a2 * a2 / 5
    d = _LAT - np.asarray(u)
    r = np.sqrt((d * d).sum(1))
    nn = np.asarray(n, dtype=float)
    nn = nn / np.linalg.norm(nn)
    with np.errstate(invalid="ignore", divide="ignore"):
        c = np.where(r > 0, d @ nn / np.where(r > 0, r, 1), 1.0)
    f = r / (1 + a0 + a2 * 0.5 * (3 * c * c - 1))
    f = np.round(f, 12)  # exact-tie detection at float precision
    order = np.lexsort((_LEXRANK, f))
    sel = order[:A]
    return [tuple(int(v) for v in _LAT[i]) for i in sel]


_NN = tuple(p for p in itertools.product((-1, 0, 1), repeat=3) if sum(x * x for x in p) == 2)


def fast_cluster_eval(pts_sorted: tuple[tuple[int, int, int], ...], C: dict, root_cache: dict, gm_cache: dict):
    """Simultaneous 85-dps evaluation of (M_raw, M_port, M_gm, M_tet, B_arm4, min_deg) on an ordered cluster.

    Evaluates only the single radial-star spline interval containing z = A / 2 and accumulates integer
    multiplicity histograms per cap-root denominator before multiplying by 85-dps mpmath radicals.
    """
    one, two, three, four, six = (mp.mpf(x) for x in (1, 2, 3, 4, 6))
    half = one / two
    inv24 = one / mp.mpf(24)
    A = len(pts_sorted)
    idx_of_pt = {p: ix for ix, p in enumerate(pts_sorted)}
    edges: list[tuple[int, int]] = []
    adj: list[set[int]] = [set() for _ in range(A)]
    deg = [0] * A
    for i, (xi, yi, zi) in enumerate(pts_sorted):
        for dx, dy, dz in _NN:
            j = idx_of_pt.get((xi + dx, yi + dy, zi + dz))
            if j is not None and j > i:
                edges.append((i, j))
                adj[i].add(j)
                adj[j].add(i)
                deg[i] += 1
                deg[j] += 1
    edges.sort()

    triangles: list[tuple[int, int, int]] = []
    for i, j in edges:
        for k in sorted(adj[i].intersection(adj[j])):
            if k > j:
                triangles.append((i, j, k))

    tetrahedra: list[tuple[int, int, int, int]] = []
    for i, j, k in triangles:
        for m in sorted(adj[i].intersection(adj[j]).intersection(adj[k])):
            if m > k:
                tetrahedra.append((i, j, k, m))

    eff = [3 if d <= 3 else d for d in deg]

    # Combinatorial counts in exact integers + 85-dps M_gm
    e2 = 2 * len(edges)
    m_raw = mp.mpf(12 * A - e2)
    m_port = mp.mpf(sum(3 - (d if d < 3 else 3) for d in deg))
    m_tet = mp.mpf(8 * A - 4 * len(tetrahedra))
    min_deg = min(deg)

    gm_cnt: dict[int, int] = defaultdict(int)
    for u, v in edges:
        gm_cnt[eff[u] * eff[v]] += 1
    gm_sum = mp.mpf(0)
    for den, cnt in gm_cnt.items():
        if den == 9:
            val = one
        else:
            val = gm_cache.get(den)
            if val is None:
                val = mp.mpf(3) / mp.sqrt(mp.mpf(den))
                gm_cache[den] = val
        gm_sum += mp.mpf(cnt) * val
    m_gm = mp.mpf(3 * A) - two * gm_sum

    def get_cap_root(k_arity: int, den: int) -> mp.mpf:
        num = 3 ** k_arity
        if num == den:
            return one
        key = (k_arity, den)
        val = root_cache.get(key)
        if val is None:
            ratio = mp.mpf(num) / mp.mpf(den)
            if k_arity == 2:
                val = mp.sqrt(ratio)
            elif k_arity == 4:
                val = mp.sqrt(mp.sqrt(ratio))
            else:
                val = ratio ** (one / mp.mpf(k_arity))
            root_cache[key] = val
        return val

    edge_nt = {e: 0 for e in edges}
    edge_tets: dict[tuple[int, int], list[tuple[int, int, int, int]]] = {e: [] for e in edges}
    for tet in tetrahedra:
        i0, i1, i2, i3 = tet
        for uv in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
            edge_nt[uv] += 1
            edge_tets[uv].append(tet)

    pts_set = set(pts_sorted)
    shares = C["shares"]
    # share_idx: -1 represents share == 1 (deg <= 3 on both endpoints), 0..4 represents shares[idx]
    edge_sh_idx: list[tuple[int, int, int]] = []
    for u, v in edges:
        if deg[u] <= 3 and deg[v] <= 3:
            sidx = -1
        else:
            pu, pv = pts_sorted[u], pts_sorted[v]
            dx, dy, dz = pv[0] - pu[0], pv[1] - pu[1], pv[2] - pu[2]
            o_cnt = 0
            for ax_i, d_ax in ((0, dx), (1, dy), (2, dz)):
                if d_ax == 0:
                    continue
                cx = pu[0] + (dx if ax_i == 0 else 0)
                cy = pu[1] + (dy if ax_i == 1 else 0)
                cz = pu[2] + (dz if ax_i == 2 else 0)
                if (
                    (cx + 1, cy, cz) in pts_set
                    and (cx - 1, cy, cz) in pts_set
                    and (cx, cy + 1, cz) in pts_set
                    and (cx, cy - 1, cz) in pts_set
                    and (cx, cy, cz + 1) in pts_set
                    and (cx, cy, cz - 1) in pts_set
                ):
                    o_cnt += 1
            sidx = edge_nt[(u, v)] + o_cnt
        edge_sh_idx.append((u, v, sidx))

    oct_cents = set()
    for px, py, pz in pts_sorted:
        for ox, oy, oz in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
            oct_cents.add((px + ox, py + oy, pz + oz))
    oct_den_cnt: dict[int, int] = defaultdict(int)
    for cx, cy, cz in oct_cents:
        six_pts = (
            (cx + 1, cy, cz),
            (cx - 1, cy, cz),
            (cx, cy + 1, cz),
            (cx, cy - 1, cz),
            (cx, cy, cz + 1),
            (cx, cy, cz - 1),
        )
        if all(sp_pt in idx_of_pt for sp_pt in six_pts):
            den6 = 1
            for sp_pt in six_pts:
                den6 *= eff[idx_of_pt[sp_pt]]
            oct_den_cnt[den6] += 1
    oct_caps_sum = mp.fsum(mp.mpf(cnt) * get_cap_root(6, d6) for d6, cnt in oct_den_cnt.items())

    tri_dens = [(i, j, k, eff[i] * eff[j] * eff[k]) for (i, j, k) in triangles]
    tet_dens = [(i, j, k, m, eff[i] * eff[j] * eff[k] * eff[m]) for (i, j, k, m) in tetrahedra]
    hinge_dens: list[tuple[int, int, int, int, int, int, int]] = []
    for (u, v), tlist in edge_tets.items():
        if len(tlist) >= 2:
            den2 = eff[u] * eff[v]
            for idx1 in range(len(tlist)):
                t1 = tlist[idx1]
                w1 = tuple(x for x in t1 if x != u and x != v)
                for idx2 in range(idx1 + 1, len(tlist)):
                    t2 = tlist[idx2]
                    w2 = tuple(x for x in t2 if x != u and x != v)
                    hinge_dens.append((u, v, w1[0], w1[1], w2[0], w2[1], den2))

    p_pref = [idx for idx, (x, y, z) in enumerate(pts_sorted) if (x & 1, y & 1, z & 1) in ((0, 0, 0), (1, 1, 0))]
    n_pref = [idx for idx, (x, y, z) in enumerate(pts_sorted) if (x & 1, y & 1, z & 1) not in ((0, 0, 0), (1, 1, 0))]
    stars = group_td_stars(p_pref, list(pts_sorted)) + group_td_stars(n_pref, list(pts_sorted))

    z_target = A // 2
    p_int = [0] * A
    z_cur = 0
    target_grp: list[int] = []
    z_start = 0
    for grp in stars:
        if z_cur + len(grp) >= z_target:
            target_grp = grp
            z_start = z_cur
            break
        for ix in grp:
            p_int[ix] = 1
        z_cur += len(grp)

    b_pair, b_like = C["b_pair"], C["b_like"]
    b_diff = b_pair - b_like
    w_face, w_tet, w_hinge, w_oct = C["w_face"], C["w_tet"], C["w_hinge"], C["w_oct"]

    def eval_binary_state() -> mp.mpf:
        like_cnt = [0] * 6  # index 5 is sidx == -1 (share == 1)
        diff_cnt = [0] * 6
        for u, v, sidx in edge_sh_idx:
            k_sh = 5 if sidx < 0 else sidx
            like_cnt[k_sh] += 1
            if p_int[u] != p_int[v]:
                diff_cnt[k_sh] += 1
        e_like = mp.mpf(like_cnt[5]) + sum((mp.mpf(like_cnt[s]) * shares[s] for s in range(5) if like_cnt[s]), mp.mpf(0))
        e_diff = mp.mpf(diff_cnt[5]) + sum((mp.mpf(diff_cnt[s]) * shares[s] for s in range(5) if diff_cnt[s]), mp.mpf(0))

        f_cnt: dict[int, int] = defaultdict(int)
        for i, j, k, den3 in tri_dens:
            s3 = p_int[i] + p_int[j] + p_int[k]
            if s3 == 1 or s3 == 2:
                f_cnt[den3] += 1
        f_acc = mp.fsum(mp.mpf(cnt) * get_cap_root(3, d3) for d3, cnt in f_cnt.items())

        t_cnt: dict[int, int] = defaultdict(int)
        for i, j, k, m, den4 in tet_dens:
            if p_int[i] + p_int[j] + p_int[k] + p_int[m] == 2:
                t_cnt[den4] += 1
        t_acc = mp.fsum(mp.mpf(cnt) * get_cap_root(4, d4) for d4, cnt in t_cnt.items())

        h_cnt: dict[int, int] = defaultdict(int)
        for u, v, wa, wb_v, wc, wd, den2 in hinge_dens:
            su = p_int[u] + p_int[v]
            sa = p_int[wa] + p_int[wb_v]
            sc = p_int[wc] + p_int[wd]
            if (su == 0 and sa == 2 and sc == 2) or (su == 1 and sa == 1 and sc == 1) or (su == 2 and sa == 0 and sc == 0):
                h_cnt[den2] += 1
        h_acc = mp.fsum(mp.mpf(cnt) * get_cap_root(2, d2) for d2, cnt in h_cnt.items())
        return e_like * b_like + e_diff * b_diff + w_face * f_acc + w_tet * t_acc + w_hinge * h_acc

    if z_start + len(target_grp) == z_target:
        for ix in target_grp:
            p_int[ix] = 1
        b_arm4 = eval_binary_state() + w_oct * oct_caps_sum
    else:
        y0 = eval_binary_state()
        tset = set(target_grp)
        inc_e = [(u, v, one if sidx < 0 else shares[sidx]) for (u, v, sidx) in edge_sh_idx if u in tset or v in tset]
        inc_f = [(i, j, k, get_cap_root(3, d3)) for (i, j, k, d3) in tri_dens if i in tset or j in tset or k in tset]
        inc_t = [(i, j, k, m, get_cap_root(4, d4)) for (i, j, k, m, d4) in tet_dens if i in tset or j in tset or k in tset or m in tset]
        inc_h = [
            (u, v, wa, wb_v, wc, wd, get_cap_root(2, d2))
            for (u, v, wa, wb_v, wc, wd, d2) in hinge_dens
            if u in tset or v in tset or wa in tset or wb_v in tset or wc in tset or wd in tset
        ]
        p_vec = [one if x else mp.mpf(0) for x in p_int]

        def eval_inc() -> mp.mpf:
            ea = mp.mpf(0)
            for u, v, sh in inc_e:
                pu, pv = p_vec[u], p_vec[v]
                ea += sh * (b_like + (pu * (one - pv) + (one - pu) * pv) * b_diff)
            fa = mp.mpf(0)
            for i, j, k, cf in inc_f:
                pi, pj, pk = p_vec[i], p_vec[j], p_vec[k]
                fa += cf * (one - (pi * pj * pk + (one - pi) * (one - pj) * (one - pk)))
            ta = mp.mpf(0)
            for i, j, k, m, ct in inc_t:
                pi, pj, pk, pm = p_vec[i], p_vec[j], p_vec[k], p_vec[m]
                qi, qj, qk, qm = one - pi, one - pj, one - pk, one - pm
                ta += ct * (
                    pi * pj * qk * qm
                    + pi * qj * pk * qm
                    + pi * qj * qk * pm
                    + qi * pj * pk * qm
                    + qi * pj * qk * pm
                    + qi * qj * pk * pm
                )
            ha = mp.mpf(0)
            for u, v, wa, wb_v, wc, wd, ch in inc_h:
                pu, pv = p_vec[u], p_vec[v]
                qu, qv = one - pu, one - pv
                pa, pb_ = p_vec[wa], p_vec[wb_v]
                qa, qb_ = one - pa, one - pb_
                pc, pd = p_vec[wc], p_vec[wd]
                qc, qd = one - pc, one - pd
                ha += ch * (
                    (qu * qv) * (pa * pb_) * (pc * pd)
                    + (pu * qv + qu * pv) * (pa * qb_ + qa * pb_) * (pc * qd + qc * pd)
                    + (pu * pv) * (qa * qb_) * (qc * qd)
                )
            return ea + w_face * fa + w_tet * ta + w_hinge * ha

        base_inc = eval_inc()
        ys = [y0]
        for fn in (one / four, half, three / four, one):
            for ix in target_grp:
                p_vec[ix] = fn
            ys.append(y0 + (eval_inc() - base_inc))
        y0, y1, y2, y3, y4 = ys
        d1 = y1 - y0
        d2 = y2 - two * y1 + y0
        d3 = y3 - three * y2 + three * y1 - y0
        d4 = y4 - four * y3 + six * y2 - four * y1 + y0
        b0 = y0
        b1 = d1 - d2 / two + d3 / three - d4 / four
        b2 = d2 / two - d3 / two + mp.mpf(11) * inv24 * d4
        b3 = d3 / six - d4 / four
        b4 = inv24 * d4
        u4 = four * mp.mpf(z_target - z_start) / mp.mpf(len(target_grp))
        b_arm4 = b0 + u4 * (b1 + u4 * (b2 + u4 * (b3 + u4 * b4))) + w_oct * oct_caps_sum

    return {
        "M_raw": m_raw,
        "M_port": m_port,
        "M_gm": m_gm,
        "M_tet": m_tet,
        "B_arm4": b_arm4,
        "min_deg": min_deg,
    }


# ── site-sum Coulomb in exact 85-dps mpmath over integer squared lattice distances ──
class Coul:
    def __init__(self):
        set_compute_dps(DPS)
        C = sitesum.constants()
        self.aq_hc = C["aq"] * C["hbar_c"]
        self.d = sitesum.spacings(C)["D2"]
        self.a = sitesum.spreads(C)["Y_half"]
        self.mpC = C
        # Precompute 85-dps V(r_s) table for every even integer squared distance s = dx^2+dy^2+dz^2 <= 2000
        one, two = mp.mpf(1), mp.mpf(2)
        self.v_table: dict[int, mp.mpf] = {}
        for s in range(2, 2002, 2):
            r = self.d * mp.sqrt(mp.mpf(s) / two)
            self.v_table[s] = (self.aq_hc / r) * (one - mp.exp(-r / self.a) * (one + r / (two * self.a)))
        self._iu_cache: dict[int, tuple[np.ndarray, np.ndarray]] = {}

    def V_mp(self, s: int) -> mp.mpf:
        val = self.v_table.get(s)
        if val is None:
            one, two = mp.mpf(1), mp.mpf(2)
            r = self.d * mp.sqrt(mp.mpf(s) / two)
            val = (self.aq_hc / r) * (one - mp.exp(-r / self.a) * (one + r / (two * self.a)))
            self.v_table[s] = val
        return val

    def S(self, pts) -> mp.mpf:
        n = len(pts)
        iu = self._iu_cache.get(n)
        if iu is None:
            iu = np.triu_indices(n, 1)
            self._iu_cache[n] = iu
        X = np.asarray(pts, dtype=np.int64)
        diff = X[iu[0]] - X[iu[1]]
        s_arr = (diff * diff).sum(1)
        bc = np.bincount(s_arr)
        nz = np.nonzero(bc)[0]
        return mp.fsum(mp.mpf(int(bc[s])) * self.V_mp(int(s)) for s in nz)

    def check(self):
        import lattice_strand_sum_probe as L

        C = self.mpC
        for s in (2, 4, 6, 50):
            r = self.d * mp.sqrt(mp.mpf(s) / 2)
            ref = L.V(r, self.a, C["aq"], C["hbar_c"])
            got = self.V_mp(s)
            assert abs(got - ref) <= mp.mpf("1e-75") * abs(ref), (s, got, ref)


def gate_g0(C):
    pts = build_fcc_shell_ordering(340)
    root_cache: dict = {}
    gm_cache: dict = {}
    us, ys = [], []
    for A in HEAVY_FCC_SHELLS:
        sub = tuple(pts[:A])
        b_fast = fast_cluster_eval(sub, C, root_cache, gm_cache)["B_arm4"]
        b_ref = arm4_bond_ref(list(sub), C)
        assert abs(b_fast - b_ref) < mp.mpf("1e-80"), (A, b_fast, b_ref)
        ys.append(b_fast / mp.mpf(A))
        us.append(mp.mpf(A) ** (-mp.mpf(1) / 3))
    n = mp.mpf(len(us))
    su, su2 = mp.fsum(us), mp.fsum(u * u for u in us)
    sy, suy = mp.fsum(ys), mp.fsum(u * y for u, y in zip(us, ys))
    det = n * su2 - su * su
    a_vol = (su2 * sy - su * suy) / det
    a_surf = -(n * suy - su * sy) / det
    return a_vol, a_surf, ys


def _projection_weights(beta_fracs):
    """Exact rational weights w2, w3 with K2 = Σ w2_i (y_i − y_0), K3 = Σ w3_i (y_i − y_0): the least-squares
    projection onto (1/2)K2 β² + (1/6)K3 β³ written as a fixed linear functional, (MᵀM)⁻¹Mᵀ over ℚ."""
    bs = list(beta_fracs)
    cols = [[b * b / 2 for b in bs], [b ** 3 / 6 for b in bs]]
    g = [[sum(x * y for x, y in zip(ci, cj)) for cj in cols] for ci in cols]
    det = g[0][0] * g[1][1] - g[0][1] * g[1][0]
    inv = [[g[1][1] / det, -g[0][1] / det], [-g[1][0] / det, g[0][0] / det]]
    return [[inv[r][0] * cols[0][i] + inv[r][1] * cols[1][i] for i in range(len(bs))] for r in range(2)]


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def curvature(beta_fracs, ys: list[mp.mpf]) -> dict[str, mp.mpf]:
    """K2, K3 in 85-dps mpmath by the exact rational projection above; and central differences at h = 1/10, 1/5."""
    w2, w3 = _projection_weights(beta_fracs)
    i0 = list(beta_fracs).index(Fraction(0, 1))
    y = [v - ys[i0] for v in ys]
    out = {
        "K2": mp.fsum(_frac_to_mpf(w) * v for w, v in zip(w2, y)),
        "K3": mp.fsum(_frac_to_mpf(w) * v for w, v in zip(w3, y)),
    }
    for k, tag in ((4, "0.1"), (8, "0.2")):  # h = k/40
        h_mp = _frac_to_mpf(Fraction(k, 40))
        yp, ym = ys[i0 + k], ys[i0 - k]
        out[f"K2_cd{tag}"] = (yp + ym - 2 * ys[i0]) / (h_mp * h_mp)
    return out


_W: dict = {}


def _winit():
    set_compute_dps(DPS)
    _W["C"] = arm4_constants()
    _W["coul"] = Coul()
    _W["root_cache"] = {}
    _W["gm_cache"] = {}
    _W["cluster_cache"] = {}


def _work_curve(curve_task):
    """Evaluate all 23 beta points for one (A, ax) curve, sharing the per-worker ordered-cluster memo table."""
    set_compute_dps(DPS)
    A, ax = curve_task
    C, coul = _W["C"], _W["coul"]
    root_cache, gm_cache, cluster_cache = _W["root_cache"], _W["gm_cache"], _W["cluster_cache"]
    denom = mp.mpf(len(MP) ** 3)
    curve_out = {}
    md_curve = 99
    # Clear cluster_cache when A changes so memory stays bounded (< 15k entries per worker)
    if _W.get("last_A") != A:
        cluster_cache.clear()
        _W["last_A"] = A
    for beta_idx, beta in enumerate(BETAS):
        acc = {k: mp.mpf(0) for k in FN}
        md = 99
        for u in itertools.product(MP, repeat=3):
            pts = select(A, beta, u, AXES[ax])
            pts_ord = tuple(sorted(pts, key=hole_key))
            vals = cluster_cache.get(pts_ord)
            if vals is None:
                vals = fast_cluster_eval(pts_ord, C, root_cache, gm_cache)
                vals["S_coul"] = coul.S(pts_ord)
                cluster_cache[pts_ord] = vals
            md = min(md, vals["min_deg"])
            for k in FN:
                acc[k] += vals[k]
        for k in FN:
            acc[k] = acc[k] / denom
        md_curve = min(md_curve, md)
        curve_out[beta_idx] = ({k: fmt(acc[k]) for k in FN}, md)
    return (A, ax), curve_out, md_curve


def gate_select():
    """select() at the hole, β = 0, reproduces production's site sets at its closed shells."""
    pts = build_fcc_shell_ordering(340)
    return all(set(select(A, 0.0, (0.5, 0.5, 0.5), (0, 0, 1))) == set(pts[:A]) for A in HEAVY_FCC_SHELLS)


def main():
    set_compute_dps(DPS)
    gate_only = "--gate-only" in sys.argv
    write_out = "--write-out" in sys.argv
    t0 = time.time()
    C = arm4_constants()
    a_vol, a_surf, ys_g0 = gate_g0(C)
    pw = json.loads(PROD_WITNESS.read_text())["data"]["scales_and_stage_t2_identities"]
    pv, ps = mp.mpf(pw["a_vol_tfcg_MeV"]), mp.mpf(pw["a_surf_tfcg_MeV"])
    lines = [
        f"G0: a_vol = {mp.nstr(a_vol, 12)}, a_surf = {mp.nstr(a_surf, 12)}"
        f" (production witness {mp.nstr(pv, 12)} / {mp.nstr(ps, 12)})"
    ]
    sel_ok = gate_select()
    lines.append(f"G0b: deformed-cluster selection at the hole, beta = 0, equals production's closed shells: {sel_ok}")
    g0_ok = bool(abs(a_vol - pv) < mp.mpf(10) ** -20 and abs(a_surf - ps) < mp.mpf(10) ** -20 and sel_ok)
    lines.append(f"G0 {'PASS' if g0_ok else 'FAIL'}; y(A) = " + ", ".join(f"{float(y):.5f}" for y in ys_g0))
    print("\n".join(lines), flush=True)
    if not g0_ok or gate_only:
        if write_out:
            (HERE / f"stiffness{TAG}.out.txt").write_text("\n".join(lines) + "\n")
        return 0 if g0_ok else 1

    coul = Coul()
    coul.check()
    two_thirds = mp.mpf(2) / mp.mpf(3)
    E_s_of = lambda A: a_surf * (mp.mpf(A) ** two_thirds)  # noqa: E731

    offsets_str = [list(u) for u in itertools.product(MP_STR, repeat=3)]

    import multiprocessing as mpc

    curve_tasks = [(A, ax) for A, _Z in NUCLEI for ax in AXES]
    raw: dict[tuple[int, str, int], dict[str, mp.mpf]] = {}
    min_deg_seen = 99
    n_procs = int(os.environ.get("PROBE_PROCS", "4"))
    print(f"Running {len(curve_tasks)} (A, axis) curves x {len(BETAS)} betas at {DPS} dps on {n_procs} workers...", flush=True)
    with mpc.Pool(n_procs, initializer=_winit) as pool:
        for done_i, ((A, ax), curve_out, md_curve) in enumerate(pool.imap_unordered(_work_curve, curve_tasks, chunksize=1), 1):
            min_deg_seen = min(min_deg_seen, md_curve)
            for beta_idx, (acc_str, _md) in curve_out.items():
                raw[(A, ax, beta_idx)] = {k: mp.mpf(v) for k, v in acc_str.items()}
            print(f"  {done_i}/{len(curve_tasks)} curves ({A}, <{ax}>) done at {time.time() - t0:.1f}s", flush=True)

    res = {}
    res_num = {}
    k_conv = mp.mpf(4) * mp.pi / mp.mpf(5)  # d²/dα₂² = (4π/5) d²/dβ²
    leb26_mp = {a: _frac_to_mpf(fr) for a, fr in LEB26_FRAC.items()}
    leb14_mp = {a: _frac_to_mpf(fr) for a, fr in LEB14_FRAC.items()}
    i0 = list(BETA_FRACS).index(Fraction(0, 1))
    c_4_5 = _frac_to_mpf(Fraction(4, 5))
    c_2_5 = _frac_to_mpf(Fraction(2, 5))
    c_1_5 = _frac_to_mpf(Fraction(1, 5))

    for A, Z in NUCLEI:
        E_s = E_s_of(A)
        zfac = _frac_to_mpf(Fraction(Z * (Z - 1), A * (A - 1)))
        per_axis = {}
        per_axis_ser = {}
        for ax in AXES:
            row = {}
            row_ser = {}
            for k in FN:
                ys = [raw[(A, ax, bi)][k] for bi in range(len(BETAS))]
                cv = curvature(BETA_FRACS, ys)
                F0 = ys[i0]
                if k == "B_arm4":
                    kap = -k_conv * cv["K2"] / E_s
                    kap_cd01 = -k_conv * cv["K2_cd0.1"] / E_s
                    kap_cd02 = -k_conv * cv["K2_cd0.2"] / E_s
                else:
                    kap = k_conv * cv["K2"] / F0 if F0 != 0 else mp.nan
                    kap_cd01 = k_conv * cv["K2_cd0.1"] / F0 if F0 != 0 else mp.nan
                    kap_cd02 = k_conv * cv["K2_cd0.2"] / F0 if F0 != 0 else mp.nan
                k3_k2 = cv["K3"] / cv["K2"] if cv["K2"] != 0 else mp.nan
                row[k] = {
                    "F0": F0,
                    **cv,
                    "kappa": kap,
                    "kappa_cd0.1": kap_cd01,
                    "kappa_cd0.2": kap_cd02,
                    "K3_over_K2": k3_k2,
                    "curve": ys,
                }
                row_ser[k] = {
                    "F0": fmt(F0),
                    "K2": fmt(cv["K2"]),
                    "K3": fmt(cv["K3"]),
                    "K2_cd0.1": fmt(cv["K2_cd0.1"]),
                    "K2_cd0.2": fmt(cv["K2_cd0.2"]),
                    "kappa": fmt(kap),
                    "kappa_cd0.1": fmt(kap_cd01),
                    "kappa_cd0.2": fmt(kap_cd02),
                    "K3_over_K2": fmt(k3_k2),
                    "curve": [fmt(v) for v in ys],
                }
            per_axis[ax] = row
            per_axis_ser[ax] = row_ser
        avg = {}
        avg_ser = {}
        for k in FN:
            k_leb26 = mp.fsum(leb26_mp[a] * per_axis[a][k]["kappa"] for a in AXES)
            k_leb14 = mp.fsum(leb14_mp[a] * per_axis[a][k]["kappa"] for a in AXES)
            K2_leb26 = mp.fsum(leb26_mp[a] * per_axis[a][k]["K2"] for a in AXES)
            aniso = (per_axis["111"][k]["kappa"] - per_axis["100"][k]["kappa"]) / k_leb26 if k_leb26 != 0 else mp.nan
            avg[k] = {
                "kappa_leb26": k_leb26,
                "kappa_leb14": k_leb14,
                "K2_leb26": K2_leb26,
                "aniso": aniso,
            }
            avg_ser[k] = {
                "kappa_leb26": fmt(k_leb26),
                "kappa_leb14": fmt(k_leb14),
                "K2_leb26": fmt(K2_leb26),
                "aniso": fmt(aniso),
            }
        R = avg["B_arm4"]["kappa_leb26"] / avg["M_raw"]["kappa_leb26"]
        band = "carries surface stiffness" if R >= mp.mpf(1) / 2 else ("weak" if R >= mp.mpf(1) / 10 else "insensitive")
        S0 = per_axis["100"]["S_coul"]["F0"]
        E_C0 = zfac * S0
        d2B = k_conv * avg["B_arm4"]["K2_leb26"]
        d2S = k_conv * avg["S_coul"]["K2_leb26"]
        C2_lat = -d2B + zfac * d2S
        c2_bw = c_4_5 * E_s - c_2_5 * E_C0
        c2_arm4_raw = c_2_5 * E_s - c_1_5 * E_C0
        c2_arm4 = c2_arm4_raw if c2_arm4_raw > 0 else mp.mpf(0)
        res_num[A] = {
            "Z": Z,
            "E_s_prod": E_s,
            "E_C_site0": E_C0,
            "per_axis": per_axis,
            "avg": avg,
            "R": R,
            "R_band": band,
            "C2_lat_MeV": C2_lat,
            "C2_lat_surface_part": -d2B,
            "C2_lat_coulomb_part": zfac * d2S,
            "C2_BW_MeV": c2_bw,
            "C2_arm4_dbdef_MeV": c2_arm4,
        }
        res[A] = {
            "Z": int(Z),
            "E_s_prod": fmt(E_s),
            "E_C_site0": fmt(E_C0),
            "per_axis": per_axis_ser,
            "avg": avg_ser,
            "R": fmt(R),
            "R_band": band,
            "C2_lat_MeV": fmt(C2_lat),
            "C2_lat_surface_part": fmt(-d2B),
            "C2_lat_coulomb_part": fmt(zfac * d2S),
            "C2_BW_MeV": fmt(c2_bw),
            "C2_arm4_dbdef_MeV": fmt(c2_arm4),
        }

    out = lines + [f"min degree over all clusters: {min_deg_seen}", ""]
    for A, Z in NUCLEI:
        r = res_num[A]
        out.append(
            f"A = {A} (Z = {Z}): E_s(prod) = {float(r['E_s_prod']):.2f} MeV, E_C(site, β=0) = {float(r['E_C_site0']):.2f} MeV"
        )
        out.append("  functional    κ<100>    κ<110>    κ<111>   κ(Leb26)  κ(Leb14)   Δ aniso   K3/K2(avg axes)")
        for k in FN:
            pa = r["per_axis"]
            k3 = mp.fsum(leb26_mp[a] * pa[a][k]["K3_over_K2"] for a in AXES)
            out.append(
                f"  {k:10s} {float(pa['100'][k]['kappa']):9.4f} {float(pa['110'][k]['kappa']):9.4f} {float(pa['111'][k]['kappa']):9.4f}"
                f" {float(r['avg'][k]['kappa_leb26']):9.4f} {float(r['avg'][k]['kappa_leb14']):9.4f} {float(r['avg'][k]['aniso']):9.3f}"
                f" {float(k3):9.3f}"
            )
        out.append("  central-difference checks, κ at h = 0.1 / 0.2 (axis <100>, <111>):")
        for k in ("M_raw", "B_arm4", "S_coul"):
            pa = r["per_axis"]
            out.append(
                f"    {k:8s} <100> {float(pa['100'][k]['kappa_cd0.1']):.4f} / {float(pa['100'][k]['kappa_cd0.2']):.4f};"
                f" <111> {float(pa['111'][k]['kappa_cd0.1']):.4f} / {float(pa['111'][k]['kappa_cd0.2']):.4f}"
            )
        out.append(f"  R = κ_arm4/κ_raw = {float(r['R']):.4f}  -> {r['R_band']}")
        out.append(
            f"  C2 (d²E/dα₂², MeV): lattice {float(r['C2_lat_MeV']):.2f} (surface {float(r['C2_lat_surface_part']):.2f},"
            f" Coulomb {float(r['C2_lat_coulomb_part']):.2f}); Bohr–Wheeler {float(r['C2_BW_MeV']):.2f};"
            f" arm_4 db_def {float(r['C2_arm4_dbdef_MeV']):.2f} (added to binding)"
        )
        out.append("")
    out.append(f"runtime {time.time() - t0:.0f}s")
    txt = "\n".join(out) + "\n"
    print(txt)
    if write_out:
        (HERE / f"stiffness{TAG}.out.txt").write_text(txt)
    wit = {
        "probe": "lattice_stiffness_fcc",
        "preregistration": "PREREGISTRATION.md",
        "measured_inputs": [],
        "gate_G0": {"a_vol": fmt(a_vol), "a_surf": fmt(a_surf), "pass": g0_ok},
        "betas": BETAS_STR,
        "offsets_canonical": offsets_str,
        "results": {str(A): res[A] for A in res},
        "scriptFile": Path(__file__).name,
    }
    WitnessBuilder.stamp_staleness_metadata(wit, script_path=__file__, engine="python", q0_anchor="proton")
    atomic_write_json(HERE / f"stiffness{TAG}.witness.json", wit, indent=1)
    return 0


if __name__ == "__main__":
    sys.exit(main())
