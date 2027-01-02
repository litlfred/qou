"""Surface-quartet shape test of PREREGISTRATION-surface.md. Geometry from production complexes; R from the rows cache."""
import json, os, sys
from fractions import Fraction as Fr
from collections import Counter
from multiprocessing import Pool
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at, M_E_MEV
import mass_table_comprehensive as M
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)


def _median(xs):
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    return s[mid] if n % 2 else (s[mid - 1] + s[mid]) / 2


def _fr_to_mpf(x):
    return mp.mpf(x.numerator) / x.denominator
q = q_at(30); ev = T(q, mp.mpf(str(M_E_MEV)), M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"], max_a=430)
c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
def geom(zn):
    z, n = zn; a = z + n; comp = ev.complex_for_a(a); pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[i] = True
    deg = Counter()
    for u, v, _ in comp["edge_caps"]: deg[u] += 1; deg[v] += 1
    nT = nS = nS4 = 0
    for t in comp["tet_caps"]:
        vs = t[:4]
        if sum(is_p[x] for x in vs) != 2: continue
        nT += 1
        k = sum(deg[x] < 12 for x in vs)
        nS += k >= 1; nS4 += k == 4
    return z, n, nT, nS, nS4
if __name__ == "__main__":
    rows = [r for r in c["rows"] if r["Z"] + r["N"] >= 21]
    with Pool(4) as p: G = {(z, n): (t, s, s4) for z, n, t, s, s4 in p.imap_unordered(geom, [(r["Z"], r["N"]) for r in rows], chunksize=8)}
    bands = [(21, 40), (41, 60), (61, 100), (101, 150), (151, 300)]
    out = {"bands": {}}
    for lo, hi in bands:
        a1, a2, a3, fs = [], [], [], []
        for r in rows:
            Z, N = r["Z"], r["N"]; A = Z + N
            if not (lo <= A <= hi): continue
            e, f, t, h, C, sh, B = (Fr(r[k]) for k in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
            R = B - (e / 2 + f + t + h - C + sh); nq = min(Z // 2, N // 2)
            nT, nS, nS4 = G[(Z, N)]
            f1 = Fr(nS, nT) if nT else Fr(1); f4 = Fr(nS4, nT) if nT else Fr(1)
            fs.append(_fr_to_mpf(f1))
            if nq > 0:
                a1.append(R / nq)
                if f1 > 0: a2.append(R / (nq * f1))
                if f4 > 0: a3.append(R / (nq * f4))
        out["bands"][f"{lo}-{hi}"] = {"n": len(a1), "f_s_median": _median(fs), "R_per_nq": _fr_to_mpf(_median(a1)), "R_per_nqs": _fr_to_mpf(_median(a2)), "R_per_nqs_all4_secondary": _fr_to_mpf(_median(a3)) if a3 else None}
    for k in ("R_per_nq", "R_per_nqs", "R_per_nqs_all4_secondary"):
        v = [b[k] for b in out["bands"].values() if b[k] is not None]
        out[f"spread_{k}"] = max(v) / min(v) - 1
    from qou_substrate.constants import q_at as _q_at_stamp
    out["q0Anchor"] = "proton"
    out["q0Value"] = str(_q_at_stamp(50))
    def _str_f64(o):
        if isinstance(o, bool): return o
        if isinstance(o, float): return str(o)
        if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
        if isinstance(o, list): return [_str_f64(v) for v in o]
        return o
    atomic_write_json(os.path.join(H, "surface-quartet-shape.witness.json"), _str_f64(out), indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
