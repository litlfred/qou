"""Charge-symmetric placement rules R0/R1/R2 (see PREREGISTRATION.md). mpmath only."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
import sys, json, os
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
for p in (COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python"),
          os.path.join(COMP, "probes", "binding_error_anatomy")):
    sys.path.insert(0, p)
import mpmath as mp
set_compute_dps(50)
from binding_error_anatomy_probe import terms, MT
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from q_parameter import q_at
from codata_constants import M_E_MEV
s = json.load(open(MT))["data"]["summary"]
ev = TetrahedralSimplicialEvaluator(q_at(50), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=60)
ame = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000
       for e in json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
       if e.get("binding_energy_total_keV") is not None}
cache = {}
def S(Z, N):
    if (Z, N) not in cache:
        t = terms(ev, Z, N); cache[(Z, N)] = (mp.fsum(t[:4]), t[4])
    return cache[(Z, N)][0]
MODE = os.environ.get("COULOMB", "lattice")
if MODE == "corpus":
    from coulomb_energy import coulomb_energy_mev
def C(Z, N):
    S(Z, N)
    return mp.mpf(str(coulomb_energy_mev(Z, Z + N))) if MODE == "corpus" else cache[(Z, N)][1]
rows = []
for (Z, N), B in sorted(ame.items()):
    A = Z + N
    if not (5 <= A <= 60 and Z >= 1 and N >= 1): continue
    s0 = S(Z, N); s1 = S(min(Z, N), max(Z, N)); s2 = (S(Z, N) + S(N, Z)) / 2
    c = C(Z, N)
    rows.append((Z, N, [abs(x - c - B) / B for x in (s0, s1, s2)], [(x - c - B) / B for x in (s0, s1, s2)]))
n = len(rows)
mean = lambda k: mp.fsum(r[2][k] for r in rows) / n
res = dict(nuclei=n, mean_abs_rel_err={"R0": mp.nstr(mean(0), 6), "R1": mp.nstr(mean(1), 6), "R2": mp.nstr(mean(2), 6)})
for name, cond in (("N>Z", lambda r: r[1] > r[0]), ("N<Z", lambda r: r[1] < r[0]), ("N=Z", lambda r: r[1] == r[0])):
    sub = [r for r in rows if cond(r)]
    if sub:
        res["by_" + name] = dict(n=len(sub), **{f"R{k}": mp.nstr(mp.fsum(r[2][k] for r in sub) / len(sub), 6) for k in range(3)},
                                  signed_R0=mp.nstr(mp.fsum(r[3][0] for r in sub) / len(sub), 5))
bands = {}
for lo, hi in ((5, 16), (17, 56), (57, 60)):
    sub = [r for r in rows if lo <= r[0] + r[1] <= hi]
    if sub: bands[f"A{lo}-{hi}"] = {f"R{k}": mp.nstr(mp.fsum(r[2][k] for r in sub) / len(sub), 6) for k in range(3)}
res["bands"] = bands
# binding-weighted metric (robust to weakly bound nuclei): sum|dB| / sum B
def wmean(sub):
    num=[mp.mpf(0)]*3; den=mp.mpf(0)
    for Z,N,e,_ in sub:
        B=ame[(Z,N)]; den+=B
        for k in range(3): num[k]+=e[k]*B
    return {f"R{k}": mp.nstr(num[k]/den,6) for k in range(3)}
res["weighted_all"]=wmean(rows)
res["weighted_A17plus"]=wmean([r for r in rows if r[0]+r[1]>=17])
# Coulomb displacement test: mirror difference B(Zlow)-B(Zhigh) with symmetric S equals C_high-C_low
disp=[]
for (Z,N),B in sorted(ame.items()):
    A=Z+N
    if 5<=A<=60 and A%2==1 and Z<N and (N,Z) in ame:
        dame=B-ame[(N,Z)]            # AME mirror difference (Zlow more bound)
        dmod_sym=C(N,Z)-C(Z,N)       # symmetric strong part: only Coulomb differs
        dmod_prod=(S(Z,N)-C(Z,N))-(S(N,Z)-C(N,Z))
        disp.append((A,mp.nstr(dame,5),mp.nstr(dmod_sym,5),mp.nstr(dmod_prod,5)))
res["mirror_displacement_A_AME_symmetricS_productionS"]=disp
res["mirror_displacement_mean_abs_err"]={"symmetricS":mp.nstr(mp.fsum(abs(mp.mpf(d[2])-mp.mpf(d[1])) for d in disp)/len(disp),5),
  "productionS":mp.nstr(mp.fsum(abs(mp.mpf(d[3])-mp.mpf(d[1])) for d in disp)/len(disp),5),"n_pairs":len(disp)}
res["P2_within_1pt"] = bool(abs(mean(1) - mean(0)) < mp.mpf("0.01") and abs(mean(2) - mean(0)) < mp.mpf("0.01"))
res["coulomb_column"] = MODE
res["scope"] = "diagnostic scope (a); nothing wired"
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
json.dump(q0_stamped(res, "proton"), open(os.path.join(HERE, ("charge-symmetry-rules.witness.json" if MODE=="lattice" else "charge-symmetry-rules-corpus-coulomb.witness.json")), "w"), indent=1, default=_mpf_strict_json_default)
