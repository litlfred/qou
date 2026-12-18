"""Heisenberg isospin lift of the mixed-pair (edge) count: isospin step for beta-minus, A <= 12.

Preregistration: PREREGISTRATION.md beside this file (committed before any number). Comparison only;
nothing fitted or wired; AME2020 is the comparison target only. Eigenvalues are float64 (numpy) on exact
rational matrices; E1/E2 are exact (Fractions).
Run from the repo root: python3 computations/probes/beta_isospin_heisenberg_lift/probe.py
"""
from __future__ import annotations
import itertools, json, statistics as st, sys
from fractions import Fraction
from math import comb
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from pauli_ladder_conditional import ladder_shift  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

AMAX = 12
W = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text())
EPS_F = mp.mpf(json.loads((ROOT / "computations/pauli-ladder-conditional.witness.json").read_text())["data"]["inputs"]["eps_F_MeV"])
M_P = mp.mpf(W["data"]["summary"]["m_p_pred_MeV"])
rows = {(int(r["Z"]), int(r["N"])): r for r in W["data"]["rows"]}
B = {}
for e in json.loads((ROOT / "computations/data/ame2020.json").read_text())["entries"]:
    z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
    if a < 2 or a > AMAX + 1 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    r = rows.get((z, n))
    if r and r["B_pred_MeV"] is not None:
        B[(z, n)] = (float(e["binding_energy_total_keV"]) / 1000, float(r["E_C_corpus_MeV"] or 0))
ev = TetrahedralSimplicialEvaluator(q_at(30), mp.mpf(str(M_E_MEV)), M_P, max_a=AMAX + 2)
WEDGE = float(ev.b_pair_mev - ev.b_pair_mev * ev.w_like_ratio)


def ff(x, k):
    o = 1
    for i in range(k):
        o *= x - i
    return o


def prob(z, n, j, k):
    d = ff(z + n, k)
    return Fraction(ff(z, j) * ff(n, k - j), d) if d else Fraction(0)


def hinge_prob(z, n, shape):
    n1, n2, m = shape
    k = n1 + n2 - m
    t = Fraction(0)
    for lab in itertools.product((0, 1), repeat=k):
        if sum(lab[:n1]) == 2 and sum(lab[:m]) + sum(lab[n1:]) == 2:
            t += prob(z, n, sum(lab), k)
    return t


def edges(a):
    return [(u, v, float(c)) for u, v, c in ev.complex_for_a(a)["edge_caps"]]


def sym_parts(z, n):
    """S_A-averaged edge and non-edge (face, tet, hinge) strong parts, as in PR #12867."""
    a = z + n
    comp = ev.complex_for_a(a)
    se = mp.fsum(c for _u, _v, c in comp["edge_caps"])
    st_ = mp.fsum(c for *_x, c in comp["tri_caps"])
    stt = mp.fsum(c for *_x, c in comp["tet_caps"])
    hs = {}
    for _u, _v, t1, t2, c in comp["hinge_caps"]:
        k = (len(set(t1)), len(set(t2)), len(set(t1) & set(t2)))
        hs[k] = hs.get(k, 0) + c
    fr = lambda x: mp.mpf(x.numerator) / x.denominator  # noqa: E731
    edge = WEDGE * float(se * fr(2 * prob(z, n, 1, 2)))
    rest = (ev.b_pair_mev * ev.rho_q1 * st_ * fr(3 * prob(z, n, 1, 3) + 3 * prob(z, n, 2, 3))
            + ev.b_pair_mev * ev.rho_q1**2 * stt * fr(6 * prob(z, n, 2, 4))
            + mp.fsum(ev.w_hinge * c * fr(hinge_prob(z, n, k)) for k, c in hs.items()))
    return edge, float(rest)


def pref_edge(z, n):
    a = z + n
    comp = ev.complex_for_a(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
        is_p[idx] = True
    return WEDGE * float(mp.fsum(c for u, v, c in comp["edge_caps"] if is_p[u] != is_p[v]))


def sector(a, z):
    states = [frozenset(s) for s in itertools.combinations(range(a), z)]
    return states, {s: i for i, s in enumerate(states)}


def lift_matrix(a, z, eds, exact=False):
    """Binding operator sum_e c_e (1 - P_e) on the sector with proton set of size z."""
    states, idx = sector(a, z)
    d = len(states)
    M = [[Fraction(0)] * d for _ in range(d)] if exact else np.zeros((d, d))
    for i, s in enumerate(states):
        for u, v, c in eds:
            cc = c
            if (u in s) != (v in s):
                M[i][i] += cc
                t = s ^ {u, v}
                M[idx[t]][i] -= cc
    return M, states, idx


def lower(a, z):
    """T_minus: proton -> neutron at one site, sector z -> z - 1 (sum over sites)."""
    s1, _ = sector(a, z)
    s0, i0 = sector(a, z - 1)
    L = np.zeros((len(s0), len(s1)))
    for j, s in enumerate(s1):
        for p in s:
            L[i0[s - {p}], j] += 1
    return L


def bmax_T(a, t2):
    """Largest binding eigenvalue of the lift in isospin T = t2/2 (highest weight: Z = (A - t2)/2 protons,
    kernel of the map to Z - 1, i.e. not reachable from the T + 1 multiplet)."""
    z = (a - t2) // 2
    eds = edges(a)
    M, _s, _i = lift_matrix(a, z, eds)
    if z == 0:
        return float(np.linalg.eigvalsh(M).max())
    L = lower(a, z)
    # highest weight of T: annihilated by moving a proton to a neutron? T_z = (N - Z)/2 = T is max for
    # the multiplet, so the highest-weight vectors are killed by the operator that raises N - Z.
    _u, sv, vt = np.linalg.svd(L)
    rank = int((sv > 1e-9).sum())
    K = vt[rank:].T  # kernel basis
    if K.shape[1] == 0:
        return None
    H = K.T @ M @ K
    return float(np.linalg.eigvalsh((H + H.T) / 2).max())


# E1: sector average of the lift diagonal = S_A average (exact), A <= 10
e1 = True
for a in range(2, 11):
    eds = [(u, v, Fraction(1)) for u, v, _c in edges(a)]
    for z in range(a + 1):
        states, _ = sector(a, z)
        diag = sum(sum(1 for u, v, _c in eds if (u in s) != (v in s)) for s in states)
        if Fraction(diag, len(states)) != len(eds) * 2 * prob(z, a - z, 1, 2):
            e1 = False
# E2: lift commutes with T_minus, A <= 8 (exact integer caps)
e2 = True
for a in range(2, 9):
    eds = [(u, v, 1) for u, v, _c in edges(a)]
    for z in range(1, a + 1):
        Mz, _, _ = lift_matrix(a, z, eds)
        Mz1, _, _ = lift_matrix(a, z - 1, eds)
        L = lower(a, z)
        if not np.array_equal(L @ Mz, Mz1 @ L):
            e2 = False

QN = float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION) - float(M_E_MEV)
WEDGE_SCALE = WEDGE
_bm = {}


def bm(a, t2):
    if (a, t2) not in _bm:
        v = bmax_T(a, t2)
        _bm[(a, t2)] = None if v is None else WEDGE_SCALE * v
    return _bm[(a, t2)]


out = []
for (z, n), (bp, cp) in sorted(B.items()):
    d = B.get((z + 1, n - 1))
    a = z + n
    if not d or a > AMAX or QN - bp + d[0] <= 0.01:
        continue
    q_ame = QN + d[0] - bp
    need = (d[0] - bp) + (d[1] - cp)
    lad = float(ladder_shift(n, z, EPS_F) - ladder_shift(n - 1, z + 1, EPS_F))
    e_p, r_p = sym_parts(z, n)
    e_d, r_d = sym_parts(z + 1, n - 1)
    rest = (r_d - r_p) + lad
    lp, ld = bm(a, abs(n - z)), bm(a, abs(n - z - 2))
    steps = {"a_pref": pref_edge(z + 1, n - 1) - pref_edge(z, n) + rest,
             "b_sym": e_d - e_p + rest,
             "c_lift": (ld - lp) + rest if lp is not None and ld is not None else None}
    rec = {"Z": z, "N": n, "A": a, "Q_AME": q_ame, "need": need, **steps}
    for k, s in steps.items():
        rec[k + "_relerr"] = None if s is None else abs((QN + s - (d[1] - cp)) - q_ame) / q_ame
    out.append(rec)

res = {"description": "Heisenberg isospin lift of the edge term: beta-minus isospin step, A <= 12, comparison only",
       "checks": {"E1_sector_average_equals_SA_average_A_le_10": e1, "E2_lift_commutes_with_T_minus_A_le_8": e2},
       "n": len(out)}
for k in ("a_pref", "b_sym", "c_lift"):
    rs = [o for o in out if o[k] is not None]
    res[k] = {"n": len(rs), "step_mean": round(st.mean(o[k] for o in rs), 3),
              "rms_need_minus_step": round(st.mean((o["need"] - o[k]) ** 2 for o in rs) ** 0.5, 3),
              "median_relerr_pct": round(100 * st.median(o[k + "_relerr"] for o in rs), 2)}
res["need_mean"] = round(st.mean(o["need"] for o in out), 3)
res["checks"]["T1_lift_rms_below_both"] = res["c_lift"]["rms_need_minus_step"] < min(res["a_pref"]["rms_need_minus_step"], res["b_sym"]["rms_need_minus_step"])
here = Path(__file__).parent
here.joinpath("result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")
here.joinpath("per_transition.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
