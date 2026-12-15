"""Quadrupole stiffness of deformed FCC clusters: port-capped arm_4 bond energy against raw missing neighbours.

See PREREGISTRATION.md (pushed before this file). Diagnostic only, nothing wired, no measured nuclear input.

    python3 computations/probes/lattice_stiffness_fcc/stiffness_probe.py [--gate-only]

Writes stiffness.witness.json and stiffness.out.txt next to this file.
"""
from __future__ import annotations

import itertools
import json
import math
import os
import sys
import time
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "30")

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

from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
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

from _precision import set_compute_dps  # noqa: E402
from fractions import Fraction  # noqa: E402

DPS = 30
set_compute_dps(DPS)
# production's own a_vol, a_surf as its witness records them (gate G0)
PROD_WITNESS = REPO / "computations" / "nuclear" / "nilsson-oddodd-qbeta-and-translead-qalpha.witness.json"

NUCLEI = ((150, 62), (166, 68), (238, 92))
BETAS = [round(-0.25 + 0.025 * k, 3) for k in range(23)]
AXES = {"100": (0.0, 0.0, 1.0), "110": (1.0, 1.0, 0.0), "111": (1.0, 1.0, 1.0)}
LEB26 = {"100": 6 / 21, "110": 12 * 4 / 105, "111": 8 * 9 / 280}
LEB14 = {"100": 6 / 15, "110": 0.0, "111": 8 * 3 / 40}
_NMP = int(os.environ.get("PROBE_MP", "4"))  # offsets per axis on [0, 2); addendum 2 uses 8
MP = tuple((i + 0.5) * 2 / _NMP for i in range(_NMP))
TAG = "" if _NMP == 4 else f"-mp{_NMP}"
HEAVY_FCC_SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)
FN = ("M_raw", "M_port", "M_gm", "M_tet", "B_arm4", "S_coul")


# ── arm_4 constants, built exactly as lipkin_nogami_shared_core_qbeta_qalpha_probe.main does ──
def arm4_constants():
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


def arm4_bond(pts_sorted, C):
    """B_arm4 on a site list already ordered as production orders it (distance to the hole)."""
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
# lexicographic rank of every lattice point, for tie-breaking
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
    # the A-th value must not tie with the (A+1)-th beyond the lexicographic rule: lexsort already breaks it
    pts = [tuple(int(v) for v in _LAT[i]) for i in sel]
    return pts


# ── combinatorial functionals ──
_NN = [p for p in itertools.product((-1, 0, 1), repeat=3) if sum(x * x for x in p) == 2]


def counts(pts):
    S = set(pts)
    deg = {p: sum((p[0] + a, p[1] + b, p[2] + c) in S for a, b, c in _NN) for p in pts}
    A = len(pts)
    E2 = sum(deg.values())  # = 2E
    s = {p: min(1.0, 3.0 / deg[p]) if deg[p] else 1.0 for p in pts}
    gm = 0.0
    for p in pts:
        for a, b, c in _NN:
            q = (p[0] + a, p[1] + b, p[2] + c)
            if q in S and q > p:
                gm += math.sqrt(s[p] * s[q])
    # unit tetrahedra of FCC: 4 mutually adjacent sites; count each once via its lexicographically smallest vertex
    T = 0
    for p in pts:
        nb = [q for q in ((p[0] + a, p[1] + b, p[2] + c) for a, b, c in _NN) if q in S and q > p]
        for i, j, k in itertools.combinations(nb, 3):
            if _adj(i, j) and _adj(i, k) and _adj(j, k):
                T += 1
    return {
        "M_raw": 12 * A - E2,
        "M_port": sum(3 - min(3, deg[p]) for p in pts),
        "M_gm": 3 * A - 2 * gm,
        "M_tet": 8 * A - 4 * T,
        "min_deg": min(deg.values()),
    }


def _adj(p, q):
    return (p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 + (p[2] - q[2]) ** 2 == 2


# ── site-sum Coulomb, sitesum's kernel in float64 (checked against sitesum at run start) ──
class Coul:
    def __init__(self):
        C = sitesum.constants()
        self.aq_hc = float(C["aq"] * C["hbar_c"])
        self.d = float(sitesum.spacings(C)["D2"])
        self.a = float(sitesum.spreads(C)["Y_half"])
        self.mpC = C

    def V(self, r):
        a = self.a
        return self.aq_hc / r * (1 - np.exp(-r / a) * (1 + r / (2 * a)))

    def S(self, pts):
        X = np.asarray(pts, dtype=float) * (self.d / math.sqrt(2))
        diff = X[:, None, :] - X[None, :, :]
        r = np.sqrt((diff * diff).sum(-1))
        iu = np.triu_indices(len(pts), 1)
        return float(self.V(r[iu]).sum())

    def check(self):
        import lattice_strand_sum_probe as L

        C = self.mpC
        for s in (2, 4, 6, 50):
            r = mp.mpf(self.d) * mp.sqrt(mp.mpf(s) / 2)
            ref = L.V(r, mp.mpf(self.a), C["aq"], C["hbar_c"])
            got = self.V(float(r))
            assert abs(got - float(ref)) <= 1e-12 * abs(float(ref)), (s, got, ref)


def gate_g0(C):
    pts = build_fcc_shell_ordering(340)
    us, ys = [], []
    for A in HEAVY_FCC_SHELLS:
        ys.append(arm4_bond(pts[:A], C) / A)
        us.append(mp.mpf(A) ** (-mp.mpf(1) / 3))
    n = mp.mpf(len(us))
    su, su2 = mp.fsum(us), mp.fsum(u * u for u in us)
    sy, suy = mp.fsum(ys), mp.fsum(u * y for u, y in zip(us, ys))
    det = n * su2 - su * su
    a_vol = (su2 * sy - su * suy) / det
    a_surf = -(n * suy - su * sy) / det
    return a_vol, a_surf, [float(y) for y in ys]


def _projection_weights(betas):
    """Exact rational weights w2, w3 with K2 = Σ w2_i (y_i − y_0), K3 = Σ w3_i (y_i − y_0): the least-squares
    projection onto (1/2)K2 β² + (1/6)K3 β³ written as a fixed linear functional, (MᵀM)⁻¹Mᵀ over ℚ."""
    bs = [Fraction(b).limit_denominator(1000) for b in betas]
    cols = [[b * b / 2 for b in bs], [b ** 3 / 6 for b in bs]]
    g = [[sum(x * y for x, y in zip(ci, cj)) for cj in cols] for ci in cols]
    det = g[0][0] * g[1][1] - g[0][1] * g[1][0]
    inv = [[g[1][1] / det, -g[0][1] / det], [-g[1][0] / det, g[0][0] / det]]
    return [[inv[r][0] * cols[0][i] + inv[r][1] * cols[1][i] for i in range(len(bs))] for r in range(2)]


def curvature(betas, ys):
    """K2, K3 by the exact rational projection above; and central differences at h = 1/10, 1/5."""
    w2, w3 = _projection_weights(betas)
    i0 = betas.index(0.0)
    y = [v - ys[i0] for v in ys]
    out = {"K2": sum(float(w) * v for w, v in zip(w2, y)), "K3": sum(float(w) * v for w, v in zip(w3, y))}
    for k in (4, 8):  # h = k/40
        h = Fraction(k, 40)
        yp, ym = ys[i0 + k], ys[i0 - k]
        out[f"K2_cd{float(h)}"] = (yp + ym - 2 * ys[i0]) / float(h * h)
    return out


_W: dict = {}


def _winit():
    _W["C"] = arm4_constants()
    _W["coul"] = Coul()


def _work(task):
    A, ax, beta = task
    C, coul = _W["C"], _W["coul"]
    acc = {k: 0.0 for k in FN}
    md = 99
    for u in itertools.product(MP, repeat=3):
        pts = select(A, beta, u, AXES[ax])
        vals = counts(pts)
        md = min(md, vals["min_deg"])
        vals["B_arm4"] = float(arm4_bond(sorted(pts, key=hole_key), C))
        vals["S_coul"] = coul.S(pts)
        for k in FN:
            acc[k] += vals[k] / len(MP) ** 3
    return (A, ax, beta), acc, md


def gate_select():
    """select() at the hole, β = 0, reproduces production's site sets at its closed shells."""
    pts = build_fcc_shell_ordering(340)
    return all(set(select(A, 0.0, (0.5, 0.5, 0.5), (0, 0, 1))) == set(pts[:A]) for A in HEAVY_FCC_SHELLS)


def main():
    gate_only = "--gate-only" in sys.argv
    t0 = time.time()
    C = arm4_constants()
    a_vol, a_surf, ys_g0 = gate_g0(C)
    pw = json.loads(PROD_WITNESS.read_text())["data"]["scales_and_stage_t2_identities"]
    pv, ps = mp.mpf(pw["a_vol_tfcg_MeV"]), mp.mpf(pw["a_surf_tfcg_MeV"])
    lines = [f"G0: a_vol = {mp.nstr(a_vol, 12)}, a_surf = {mp.nstr(a_surf, 12)}"
             f" (production witness {mp.nstr(pv, 12)} / {mp.nstr(ps, 12)})"]
    sel_ok = gate_select()
    lines.append(f"G0b: deformed-cluster selection at the hole, beta = 0, equals production's closed shells: {sel_ok}")
    g0_ok = abs(a_vol - pv) < mp.mpf(10) ** -20 and abs(a_surf - ps) < mp.mpf(10) ** -20 and sel_ok
    lines.append(f"G0 {'PASS' if g0_ok else 'FAIL'}; y(A) = " + ", ".join(f"{y:.5f}" for y in ys_g0))
    print("\n".join(lines), flush=True)
    if not g0_ok or gate_only:
        (HERE / f"stiffness{TAG}.out.txt").write_text("\n".join(lines) + "\n")
        return 0 if g0_ok else 1

    coul = Coul()
    coul.check()
    E_s_of = lambda A: float(a_surf) * A ** (2 / 3)  # noqa: E731

    # All 64 offsets are computed: B_arm4's proton fill is pinned to the hole (1/2,1/2,1/2) and to the
    # p/n sublattice classes, so it is not invariant under every FCC translation (PREREGISTRATION addendum 1).
    offsets = list(itertools.product(MP, repeat=3))

    import multiprocessing as mpc

    # per-cell checkpoint, so an interrupted run resumes where it stopped
    ckpt = Path(os.environ.get("PROBE_CKPT", f"/tmp/lattice_stiffness{TAG}.cells.jsonl"))
    raw = {}
    min_deg_seen = 99
    if ckpt.exists():
        for line in ckpt.read_text().splitlines():
            d = json.loads(line)
            raw[(d["A"], d["ax"], d["beta"])] = d["acc"]
            min_deg_seen = min(min_deg_seen, d["md"])
    tasks = [(A, ax, beta) for A, _Z in NUCLEI for ax in AXES for beta in BETAS if (A, ax, beta) not in raw]
    print(f"{len(raw)} cells from checkpoint {ckpt}, {len(tasks)} to run", flush=True)
    with mpc.Pool(int(os.environ.get("PROBE_PROCS", "4")), initializer=_winit) as pool, ckpt.open("a") as fh:
        for i, (key, acc, md) in enumerate(pool.imap_unordered(_work, tasks, chunksize=1)):
            raw[key] = acc
            min_deg_seen = min(min_deg_seen, md)
            fh.write(json.dumps({"A": key[0], "ax": key[1], "beta": key[2], "acc": acc, "md": md}, default=_mpf_strict_json_default) + "\n")
            fh.flush()
            if i % 23 == 22:
                print(f"{i + 1}/{len(tasks)} cells, {time.time() - t0:.0f}s", flush=True)

    res = {}
    k_conv = 4 * math.pi / 5  # d²/dα₂² = (4π/5) d²/dβ²
    for A, Z in NUCLEI:
        E_s = E_s_of(A)
        zfac = Z * (Z - 1) / (A * (A - 1))
        per_axis = {}
        for ax in AXES:
            row = {}
            for k in FN:
                ys = [raw[(A, ax, b)][k] for b in BETAS]
                cv = curvature(BETAS, ys)
                F0 = ys[BETAS.index(0.0)]
                if k == "B_arm4":
                    kap = -k_conv * cv["K2"] / E_s
                    kap_cd = {h: -k_conv * cv[f"K2_cd{h}"] / E_s for h in (0.1, 0.2)}
                else:
                    kap = k_conv * cv["K2"] / F0 if F0 else float("nan")
                    kap_cd = {h: (k_conv * cv[f"K2_cd{h}"] / F0 if F0 else float("nan")) for h in (0.1, 0.2)}
                row[k] = {"F0": F0, **cv, "kappa": kap, "kappa_cd0.1": kap_cd[0.1], "kappa_cd0.2": kap_cd[0.2],
                          "K3_over_K2": cv["K3"] / cv["K2"] if cv["K2"] else float("nan"), "curve": ys}
            per_axis[ax] = row
        avg = {}
        for k in FN:
            avg[k] = {
                "kappa_leb26": sum(LEB26[a] * per_axis[a][k]["kappa"] for a in AXES),
                "kappa_leb14": sum(LEB14[a] * per_axis[a][k]["kappa"] for a in AXES),
                "K2_leb26": sum(LEB26[a] * per_axis[a][k]["K2"] for a in AXES),
            }
            ka = avg[k]["kappa_leb26"]
            avg[k]["aniso"] = (per_axis["111"][k]["kappa"] - per_axis["100"][k]["kappa"]) / ka if ka else float("nan")
        R = avg["B_arm4"]["kappa_leb26"] / avg["M_raw"]["kappa_leb26"]
        band = "carries surface stiffness" if R >= 0.5 else ("weak" if R >= 0.1 else "insensitive")
        S0 = per_axis["100"]["S_coul"]["F0"]
        E_C0 = zfac * S0
        d2B = k_conv * avg["B_arm4"]["K2_leb26"]
        d2S = k_conv * avg["S_coul"]["K2_leb26"]
        C2_lat = -d2B + zfac * d2S
        res[A] = {
            "Z": Z, "E_s_prod": E_s, "E_C_site0": E_C0, "per_axis": per_axis, "avg": avg,
            "R": R, "R_band": band,
            "C2_lat_MeV": C2_lat,
            "C2_lat_surface_part": -d2B, "C2_lat_coulomb_part": zfac * d2S,
            "C2_BW_MeV": 0.8 * E_s - 0.4 * E_C0,
            "C2_arm4_dbdef_MeV": max(0.0, 0.4 * E_s - 0.2 * E_C0),
        }

    out = lines + [f"min degree over all clusters: {min_deg_seen}", ""]
    for A, Z in NUCLEI:
        r = res[A]
        out.append(f"A = {A} (Z = {Z}): E_s(prod) = {r['E_s_prod']:.2f} MeV, E_C(site, β=0) = {r['E_C_site0']:.2f} MeV")
        out.append("  functional    κ<100>    κ<110>    κ<111>   κ(Leb26)  κ(Leb14)   Δ aniso   K3/K2(avg axes)")
        for k in FN:
            pa = r["per_axis"]
            k3 = sum(LEB26[a] * pa[a][k]["K3_over_K2"] for a in AXES)
            out.append(
                f"  {k:10s} {pa['100'][k]['kappa']:9.4f} {pa['110'][k]['kappa']:9.4f} {pa['111'][k]['kappa']:9.4f}"
                f" {r['avg'][k]['kappa_leb26']:9.4f} {r['avg'][k]['kappa_leb14']:9.4f} {r['avg'][k]['aniso']:9.3f}"
                f" {k3:9.3f}"
            )
        out.append("  central-difference checks, κ at h = 0.1 / 0.2 (axis <100>, <111>):")
        for k in ("M_raw", "B_arm4", "S_coul"):
            pa = r["per_axis"]
            out.append(
                f"    {k:8s} <100> {pa['100'][k]['kappa_cd0.1']:.4f} / {pa['100'][k]['kappa_cd0.2']:.4f};"
                f" <111> {pa['111'][k]['kappa_cd0.1']:.4f} / {pa['111'][k]['kappa_cd0.2']:.4f}"
            )
        out.append(f"  R = κ_arm4/κ_raw = {r['R']:.4f}  -> {r['R_band']}")
        out.append(
            f"  C2 (d²E/dα₂², MeV): lattice {r['C2_lat_MeV']:.2f} (surface {r['C2_lat_surface_part']:.2f},"
            f" Coulomb {r['C2_lat_coulomb_part']:.2f}); Bohr–Wheeler {r['C2_BW_MeV']:.2f};"
            f" arm_4 db_def {r['C2_arm4_dbdef_MeV']:.2f} (added to binding)"
        )
        out.append("")
    out.append(f"runtime {time.time() - t0:.0f}s")
    txt = "\n".join(out) + "\n"
    print(txt)
    (HERE / f"stiffness{TAG}.out.txt").write_text(txt)
    wit = {
        "probe": "lattice_stiffness_fcc",
        "preregistration": "PREREGISTRATION.md",
        "measured_inputs": [],
        "gate_G0": {"a_vol": str(a_vol), "a_surf": str(a_surf), "pass": g0_ok},
        "betas": BETAS,
        "offsets_canonical": [list(u) for u in offsets],
        "results": {str(A): res[A] for A in res},
    }
    (HERE / f"stiffness{TAG}.witness.json").write_text(json.dumps(wit, indent=1, default=float) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
