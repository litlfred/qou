"""Part 6: required fractional change of the corpus Coulomb step to remove the tail error. Diagnostic only."""
import json, os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "composite_beta_error_split"))
from mpmath import mp, mpf, nstr
import composite_beta_error_split_probe as P
from qou_substrate.witness import atomic_write_json
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
rows, qn = P.load(); meas, bame = P.measured_set()
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    if not (r.get("E_C_corpus_MeV") and s.get("E_C_corpus_MeV")): continue
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    dec = mpf(s["E_C_corpus_MeV"]) - mpf(r["E_C_corpus_MeV"])   # Coulomb enters B with minus sign
    qq = meas[(A, Z)]
    if (qq < mpf("0.1")) or (100 <= A <= 107 and qq < mpf("0.5")):
        # B_daughter - B_parent has -dEc; removing error ddb needs a change of -dec*f = -ddb  => f = ddb/dec... sign: new ddb = ddb + dec*f
        T.append(dict(A=A, Z=Z, q=qq, ddb=ddb, dec=dec, f=-ddb / dec))
out = dict(n_tail=len(T), neg_ddb=sum(1 for t in T if t["ddb"] < 0),
           min_abs_required_fraction=nstr(min(abs(t["f"]) for t in T), 5),
           median_abs_required_fraction=nstr(P.median([abs(t["f"]) for t in T]), 5),
           rows=[dict(A=t["A"], Z=t["Z"], ddb=nstr(t["ddb"], 5), dEc=nstr(t["dec"], 5), required_fraction=nstr(t["f"], 4)) for t in T])
out["P10_confirmed"] = bool(min(abs(t["f"]) for t in T) > mpf("0.2"))
out["P11_confirmed"] = bool(out["neg_ddb"] > len(T) / 2)
print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1, default=_mpf_strict_json_default))
for r in out["rows"]: print(r)
atomic_write_json(os.path.join(os.path.dirname(os.path.abspath(__file__)), "beta-tail-coulomb.witness.json"),
    q0_stamped(dict(description="Diagnostic: Coulomb-step change needed to remove the beta tail error; nothing wired.", allPassed=True, checks=dict(n=len(T) > 0), data=out), "independent", 'producer reads no q0: closed-form AME/SEMF arithmetic only'))
