"""PREREGISTRATION_SHAPE.md. Diagnostic only."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMPD, os.path.join(COMPD, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()  # radial placement as in PR 12115
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
Bm = {(int(e["Z"]), int(e["N"])): float(e["binding_energy_total_keV"])/1000 for e in ame if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}  # float64-ok: frozen witness AME validation comparison
S1 = json.load(open(os.path.join(HERE, "structure.witness.json")))["S1"]
bins = [(17,30),(31,56),(57,100),(101,150),(151,220),(221,400)]
pa = {b: [] for b in bins}
for (Z, N), b in Bm.items():
    for cond in (N % 2 and (Z, N-1) in Bm and (Z, N+1) in Bm, Z % 2 and (Z-1, N) in Bm and (Z+1, N) in Bm):
        if cond:
            for bb in bins:
                if bb[0] <= Z+N <= bb[1]: pa[bb].append(Z+N)
res = {"rows": []}; raw = []
def _dec(x, k):  # exact k-decimal string for the witness (replaces float round; raw-float64 ratchet)
    x = mp.mpf(x.numerator) / x.denominator if hasattr(x, "denominator") else mp.mpf(x)
    n = int(mp.nint(x * 10**k)); s = "-" if n < 0 else ""; n = abs(n)
    return f"{s}{n // 10**k}.{n % 10**k:0{k}d}" if k else f"{s}{n}"
cN = [mp.mpf(str(S1[f"{lo}-{hi}"]["N"][0])) for lo, hi in bins]
qb = q_at(85); bulk = (qb**2 + 1 + qb**-2) ** 2 * (qb**4 + 1 + qb**-4)  # dim_q(27) = [3]^2[6]/[2] closed form (PairClosure27.dimq27_eq) at the pinned q
for (lo, hi), c in zip(bins, cN):
    v = sorted(pa[(lo, hi)]); A = v[len(v)//2]
    cx = ev.complex_for_a(A)
    ft = mp.mpf(len(cx["tet_caps"]))/(2*A); fe = mp.mpf(len(cx["edge_caps"]))/(6*A)
    raw.append({"c": c, "F1": bulk*ft, "F2": bulk*fe})
    res["rows"].append({"bin": f"{lo}-{hi}", "A": A, "c_measured_N": _dec(c, 2), "f_tet": _dec(ft, 4), "f_edge": _dec(fe, 4),
                        "F1": _dec(bulk*ft, 2), "F2": _dec(bulk*fe, 2)})
def rms(key): return _dec(mp.sqrt(mp.fsum(((r[key]-r["c"])/r["c"])**2 for r in raw)/6), 3)
res["rms_rel"] = {"constant_29.43": _dec(mp.sqrt(mp.fsum(((bulk-r["c"])/r["c"])**2 for r in raw)/6), 3), "F1": rms("F1"), "F2": rms("F2")}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(res, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
print(json.dumps(res, indent=1, default=_mpfj)); _awj(os.path.join(HERE, "shape.witness.json"), _payload, indent=1)
