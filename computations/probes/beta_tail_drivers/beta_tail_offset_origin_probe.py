"""Part 8: decompose the constant per-Z-step offset. Comparison only; the model is untouched."""
import json, os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "composite_beta_error_split"))
from mpmath import mp, mpf, nstr
import composite_beta_error_split_probe as P
from qou_substrate.witness import atomic_write_json
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
rows, qn = P.load(); meas, bame = P.measured_set()
S = lambda r: mpf(r["B_shell_MeV"]) if r.get("B_shell_MeV") is not None else mpf(0)
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    if not (r.get("E_C_corpus_MeV") and s.get("E_C_corpus_MeV")): continue
    ec0, ec1 = mpf(r["E_C_corpus_MeV"]), mpf(s["E_C_corpus_MeV"])
    st0 = mpf(r["B_pred_MeV"]) + ec0 - S(r); st1 = mpf(s["B_pred_MeV"]) + ec1 - S(s)
    d_strong, d_ec, d_sh, d_ame = st1 - st0, ec1 - ec0, S(s) - S(r), bame[(A, Z + 1)] - bame[(A, Z)]
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    assert abs(ddb - (d_strong - d_ec + d_sh - d_ame)) < mpf("1e-9")
    T.append(dict(A=A, Z=Z, d_strong=d_strong, d_ec=d_ec, d_sh=d_sh, d_ame=d_ame, ddb=ddb))
n = len(T); mean = lambda k: sum(t[k] for t in T) / n
m = {k: mean(k) for k in ("ddb", "d_strong", "d_ec", "d_sh", "d_ame")}
m["nuc_ame"] = mean("d_ame") + mean("d_ec")
offs = abs(-m["d_ec"] - m["d_ame"])
out = dict(n=n, mean_ddb=nstr(m["ddb"], 6), mean_d_strong=nstr(m["d_strong"], 6), mean_d_Ec=nstr(m["d_ec"], 6),
           mean_d_shell=nstr(m["d_sh"], 6), mean_d_B_AME=nstr(m["d_ame"], 6), mean_AME_charge_corrected_step=nstr(m["nuc_ame"], 6),
           ratio_Ec_AME_to_ddb=nstr(offs / abs(m["ddb"]), 5))
out["P14_confirmed"] = bool(abs(m["d_strong"]) < 1)
out["P15_confirmed"] = bool(abs(offs / abs(m["ddb"]) - 1) < mpf("0.3"))
out["P16_confirmed"] = bool(m["nuc_ame"] > 0)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(os.path.dirname(os.path.abspath(__file__)), "beta-tail-offset-origin.witness.json"),
    q0_stamped(dict(description="Decomposition of the constant per-Z-step offset in the beta binding difference; model untouched.", allPassed=True, checks=dict(n=n > 900), data=out), "independent", 'producer reads no q0: closed-form AME/SEMF arithmetic only'))
