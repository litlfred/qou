"""Charge symmetry of the production strong binding term (see PREREGISTRATION.md). mpmath only."""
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

mt = json.load(open(MT)); s = mt["data"]["summary"]
ev = TetrahedralSimplicialEvaluator(q_at(50), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=60)
ame = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000
       for e in json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
       if e.get("binding_energy_total_keV") is not None}
rows, e_prod, e_sym = [], [], []
for A in range(3, 26, 2):
    Zl = (A - 1) // 2
    sa = terms(ev, Zl, A - Zl); sb = terms(ev, A - Zl, Zl)
    Sa, Sb = mp.fsum(sa[:4]), mp.fsum(sb[:4]); Sbar = (Sa + Sb) / 2
    rel = abs(Sa - Sb) / Sbar
    for (Z, N), t in (((Zl, A - Zl), sa), ((A - Zl, Zl), sb)):
        S, C = mp.fsum(t[:4]), t[4]
        Bam = ame[(Z, N)]
        e_prod.append(abs(S - C - Bam) / Bam); e_sym.append(abs(Sbar - C - Bam) / Bam)
    rows.append(dict(A=A, Z_low=Zl, S_low=mp.nstr(Sa, 8), S_high=mp.nstr(Sb, 8), rel_diff=mp.nstr(rel, 5)))
    print(rows[-1], flush=True)
P1 = all(mp.mpf(r["rel_diff"]) < mp.mpf("0.02") for r in rows)
mean = lambda v: mp.fsum(v) / len(v)
res = dict(rows=rows, P1_all_below_2pct=bool(P1), n_pairs_failing_P1=sum(mp.mpf(r["rel_diff"]) >= mp.mpf("0.02") for r in rows),
           mean_abs_rel_err_production=mp.nstr(mean(e_prod), 6), mean_abs_rel_err_mirror_average=mp.nstr(mean(e_sym), 6),
           P2_average_lowers_error=bool(mean(e_sym) < mean(e_prod)), nuclei=len(e_prod),
           scope="diagnostic, scope (a); nothing wired")
print({k: v for k, v in res.items() if k != "rows"})
json.dump(q0_stamped(res, "proton"), open(os.path.join(HERE, "charge-symmetry-strong.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
