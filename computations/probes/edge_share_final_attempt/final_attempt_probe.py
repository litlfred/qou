"""Final edge-share derivation attempt: C1 parity, C2 classical-limit exponent. mpf/sympy only.
Run: python3 -I final_attempt_probe.py"""
import json, itertools, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
if str(_HERE.parents[2] / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[2] / "tools" / "qou-substrate" / "python"))
if str(_HERE.parents[1] / "substrate") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[1] / "substrate"))
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
import sympy as sp
from mpmath import mpf, log, sqrt, eps
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at
set_compute_dps(40)
q = sp.symbols('q', positive=True)
zD = q**3/(q**2+1); tau_e = q/(q**2+1)           # tau(e)=1/[2], [2]=q+1/q
C1 = {"zD/tau_e": str(sp.simplify(zD/tau_e)), "zD*[2]-q^2": str(sp.simplify(zD*(q+1/q)-q**2)),
      "zD/(tau_e*q^3)": str(sp.simplify(zD/(tau_e*q**3))), "zD/(tau_e*q)": str(sp.simplify(zD/(tau_e*q)))}
q0 = q_at(40); z = q0**3/(q0**2+1)
x = log(mpf(1)/2)/log(z)
# C2: how many simple constants lie within the observed relative gap of sqrt(2)?
gap = abs(x/sqrt(2)-1)
cands = set()
for b in range(1, 13):
    for a in range(1, 4*b+1): cands.add(("%d/%d" % (a, b), mpf(a)/b))
for n in range(2, 11): cands.add(("sqrt%d" % n, sqrt(n)))
window = [k for k, v in cands if abs(v/x-1) <= gap + eps]
out = {"C1_exact_identities": C1, "q0": str(q0), "zD": str(z), "x_for_half": str(x), "x_over_sqrt2_minus_1": str(x/sqrt(2)-1),
       "C2_candidates_within_gap": sorted(set(window)), "C2_n_candidates": len(cands),
       "C2_window_rel": str(gap),
       "verdict": "C1 restates Markov stabilisation (z_D = z_D[2]/[2]); odd crossing count gives odd q power, q^2 not supplied. C2 near-match is numerology (x(q) = ln2/ln(1/z_D) is a definition; sqrt2 off 4.7e-4, q-dependent so cannot be exact). Nothing derived."}
out = q0_stamped(out, "proton")
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
_WB_prov.stamp_staleness_metadata(out, script_path=__file__, engine=out.get("engine") or "python")
with (_HERE / "final-attempt.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(out, _wf, indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
