"""Coulomb reference comparison columns (preregistered in PREREGISTRATION.md, commit 99555cf). Nothing wired."""
import os, sys, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import atomic_write_json, q0_stamped
import composite_beta_error_split_probe as P
import coulomb_energy as CE
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
trans = [(A, Z) for (A, Z) in rows if rows.get((A, Z + 1)) is not None and (A, Z) in meas and (A, Z) in bame and (A, Z + 1) in bame]
assert len(trans) == 1009
EX = mpf("0.7636")
def ec0(A, Z): return mpf(rows[(A, Z)]["E_C_corpus_MeV"]) if rows[(A, Z)].get("E_C_corpus_MeV") else mpf(0)
def ec1(A, Z): return mpf(str(CE.coulomb_energy_mev(Z, A, "derived", "one")))
def ec2(A, Z): return mpf("0.711") * Z * (Z - 1) / mpf(A) ** (mpf(1) / 3) if Z >= 2 else mpf(0)
def ec3(A, Z):
    if A < 17 or Z < 2: return ec0(A, Z)
    return ec0(A, Z) * (mpf(Z) ** 2 - EX * mpf(Z) ** (mpf(4) / 3)) / (Z * (Z - 1))
COL = {"C0 committed": ec0, "C1 cell one": ec1, "C2 liquid drop": ec2, "C3 exchange (A>=17)": ec3}
# sanity: ec0 reproduces the evaluator formula
for (A, Z) in ((40, 20), (120, 50), (208, 82)):
    assert abs(ec0(A, Z) - mpf(str(CE.coulomb_energy_mev(Z, A, "derived", "q0sq")))) < mpf("1e-5"), (A, Z)
Bp = lambda k: mpf(rows[k]["B_pred_MeV"])
med = lambda x: sorted(x)[len(x) // 2]
out = {}
bands = [(0, 40), (40, 91), (91, 151), (151, 10**6)]
for name, f in COL.items():
    def Ba(k): return Bp(k) + ec0(*k) - f(*k)
    errs = [abs(dqn + (Ba((A, Z + 1)) - bame[(A, Z + 1)]) - (Ba((A, Z)) - bame[(A, Z)])) / meas[(A, Z)] for (A, Z) in trans]
    pe = [abs(Ba(k) - bame[k]) / bame[k] for k in trans]
    pe91 = [x for x, k in zip(pe, trans) if k[0] >= 91]
    st = {f"A {lo}-{hi - 1 if hi < 10**6 else 'max'}": mp.nstr(sum(f(A, Z + 1) - f(A, Z) for (A, Z) in trans if lo <= A < hi) / max(1, sum(1 for (A, Z) in trans if lo <= A < hi)), 5) for lo, hi in bands}
    out[name] = dict(mean_Z_step_all=mp.nstr(sum(f(A, Z + 1) - f(A, Z) for (A, Z) in trans) / len(trans), 5), mean_Z_step_by_band=st,
                     beta_median=mp.nstr(med(errs), 5), beta_mean=mp.nstr(sum(errs) / len(errs), 5),
                     parent_err_all=mp.nstr(sum(pe) / len(pe), 5), parent_err_A_ge_91=mp.nstr(sum(pe91) / len(pe91), 5))
# P62 shape: ratio corpus / LD per nuclide
rat = {}
for (A, Z) in {(A, Z) for (A, Z) in trans if Z >= 3}:
    rat[(A, Z)] = ec0(A, Z) / ec2(A, Z)
def spread(sel):
    v = [x for k, x in rat.items() if sel(k[0])]; m = sum(v) / len(v); sd = mp.sqrt(sum((x - m) ** 2 for x in v) / len(v)); return len(v), mp.nstr(m, 6), mp.nstr(sd / m, 4)
out["ratio_corpus_over_LD"] = dict(A_ge_17=spread(lambda A: A >= 17), A_5_16=spread(lambda A: 5 <= A <= 16))
n17, m17, s17 = out["ratio_corpus_over_LD"]["A_ge_17"]
out["P62"] = mpf(s17) < mpf("0.01") and abs(mpf(m17) - mpf("0.698")) < mpf("0.01") and mpf(out["ratio_corpus_over_LD"]["A_5_16"][2]) > mpf("0.01")
b = {k: mpf(v["beta_median"]) for k, v in out.items() if k.startswith("C")}
out["P63"] = b["C0 committed"] < b["C1 cell one"] < b["C2 liquid drop"] or (b["C0 committed"] < b["C1 cell one"] and b["C0 committed"] < b["C2 liquid drop"])
out["P64"] = mpf(out["C2 liquid drop"]["parent_err_all"]) > mpf("0.0584")
f3 = [ec3(A, Z) / ec0(A, Z) for (A, Z) in trans if A >= 17 and Z >= 2]
out["C3_E_C_reduction_range"] = [mp.nstr(1 - max(f3), 4), mp.nstr(1 - min(f3), 4)]
out["P65"] = (1 - max(f3) >= mpf("0.03") - mpf("1e-9")) and (1 - min(f3) <= mpf("0.12")) and abs(mpf(out["C3 exchange (A>=17)"]["beta_median"]) - b["C0 committed"]) < mpf("0.1")
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-coulomb-reference.witness.json"), dict(q0_stamped(dict(description="Comparison columns: Coulomb references swapped into B_pred; nothing wired.", allPassed=True, checks=dict(n=len(trans) == 1009), data=out), "proton"),
                  q0AnchorReason="B_pred from the proton-pinned mass-table-comprehensive witness; coulomb_energy_mev cell q0sq reads q_parameter.Q_MP, the proton pin (stem not under ideal_muon)"))
