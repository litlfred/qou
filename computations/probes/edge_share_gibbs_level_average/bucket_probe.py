"""Arms P, L1, L1E, LE of PREREGISTRATION.md on the 2542-nucleus table. mpmath only, scope (a).
Needs binding_error_budget/rows_cache.json. Splits each nucleus's unshared edge sum by edge class (tetrahedra containing the edge)."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import q0_stamped
import os, sys, json
from collections import defaultdict
from multiprocessing import Pool
import mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.constants import q_at, M_E_MEV
import mass_table_comprehensive as M
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
F = lambda x: mp.mpf(str(x))
q = q_at(30); mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
ev = T(q, F(M_E_MEV), mpp, max_a=430)
cache = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(cache["zD"]); rows = cache["rows"]
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
_c = {}
def prep(a):
    if a not in _c: _c[a] = ev.complex_for_a(a)
    return _c[a]
def split(z, n):
    a = z + n; comp = prep(a); pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[i] = True
    nt = defaultdict(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[:4]
        for x, y in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(x, y), max(x, y))] += 1
    b_like = ev.b_pair_mev * ev.w_like_ratio
    bk = defaultdict(lambda: mp.mpf(0))
    for u, v, _c_ in comp["edge_caps"]:
        w = ev.b_pair_mev if is_p[u] != is_p[v] else b_like
        bk[nt[(min(u, v), max(u, v))]] += w
    return (z, n, {str(k): str(v) for k, v in bk.items()}, None)
def _job(a): return split(*a)
if __name__ == "__main__":
    for r in rows: prep(r["Z"] + r["N"])
    order = sorted(rows, key=lambda r: -(r["Z"] + r["N"]))
    sp = {}
    with Pool(4) as p:
        for z, n, a, b in p.imap_unordered(_job, [(r["Z"], r["N"]) for r in order], chunksize=4): sp[(z, n)] = (a, None)
    half = mp.mpf(1) / 2
    _awj(os.path.join(H, "edge_buckets_cache.json"), {f"{z},{n}": v[0] for (z, n), v in sp.items()})
