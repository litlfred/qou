from qou_substrate.witness import _mpf_strict_json_default
import sys, os, json, inspect, itertools
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP); sys.path.insert(0, os.path.join(COMP, "substrate"))
sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp
set_compute_dps(85)
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
ORIG = TB.precompute_complex_for_a; SRC = inspect.getsource(ORIG)
A1 = "mk = (k, *sorted(eff[ix] for ix in idxs))"; A2 = "radical_id(k, CAP_PORTS ** len(idxs), den)"
assert SRC.count(A1) == 1 and SRC.count(A2) == 1
def patched(PK):
    ns = dict(TB.__dict__); ns["PK"] = PK
    s = SRC.replace(A1, "mk = (k, *sorted(max(PK[k], deg[ix]) for ix in idxs))").replace(A2, "radical_id(k, PK[k] ** len(idxs), den)")
    exec(s, ns); return ns["precompute_complex_for_a"]
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json"))); s = mt["data"]["summary"]
ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
rows = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["binding_energy_total_keV"]))/1000) for e in ame
        if int(e["A"]) >= 5 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None]
from q_parameter import q_at
from codata_constants import M_E_MEV
def score(PK):
    TB.precompute_complex_for_a = patched(PK)
    ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=430)
    out = []
    for Z, N, B in rows:
        A = Z+N; st = ev.evaluate(Z, N)["b_strong_MeV"]; C = mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
        out.append((A, (st-C-B)/B))
    TB.precompute_complex_for_a = ORIG
    res = {}
    for name, lo, hi in (("all", 5, 400), ("5-16", 5, 16), ("17-56", 17, 56), ("57-150", 57, 150), ("151-400", 151, 400)):
        e = [x for a, x in out if lo <= a <= hi]
        res[name] = (mp.nstr(100*mp.fsum(abs(v) for v in e)/len(e), 5), mp.nstr(100*mp.fsum(e)/len(e), 5))
    return res
combos = [(3, 3, 3), (6, 6, 6), (3, 6, 3)] + [c for c in itertools.product((3, 6), repeat=3) if c not in ((3, 3, 3), (6, 6, 6), (3, 6, 3))]
for c in combos:
    r = score({2: c[0], 3: c[1], 4: c[2]}); print(c, json.dumps(r, default=_mpf_strict_json_default), flush=True)
