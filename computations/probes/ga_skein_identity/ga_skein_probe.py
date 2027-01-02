import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 3))
import sys, json
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, _os_rr.path.join(_REPO, "tools/qou-substrate/python"))
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps; set_compute_dps()
q = sp.symbols("q", positive=True)
n = lambda k: (q**k - q**-k)/(q - 1/q)
h2 = (q - 1/q)**2
den, num = n(2)**2, 3*n(3) - 4
a, b, c = sp.symbols("a b c")
eq = sp.expand(sp.simplify((a*num - b*den - c*h2)*q**2))
sol = sp.solve(sp.Poly(eq, q).all_coeffs(), [a, b], dict=True)[0]
out = {"I1_solution_in_terms_of_c": {str(k): str(v) for k, v in sol.items()}}
ints = {k: v.subs(c, 7) for k, v in sol.items()}; out["I1_integer_form_c7"] = {str(k): str(v) for k, v in ints.items()}
u = h2/den
g53 = 5*n(3)/(3*den); gsg = num/den
out["I2_k_53"] = str(sp.simplify((g53 - sp.Rational(5, 4))/u)); out["I2_k_sG"] = str(sp.simplify((gsg - sp.Rational(5, 4))/u))
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q0 = q_at()
nn = lambda k, x: (x**k - x**-k)/(x - 1/x)
h2n = (q0 - 1/q0)**2; V2n = nn(2, q0)**2/(nn(2, q0)**2 + 4*h2n)
for name, k, ref in (("53", sp.Rational(5, 12), "1.254504"), ("sG", sp.Rational(7, 4), "1.268915")):
    g = mp.mpf(5)/4 + mp.mpf(k.p)/k.q*(1/V2n - 1)/4
    out[f"I3_{name}_g_at_q0"] = mp.nstr(g, 10); out[f"I3_{name}_rel_vs_recorded"] = mp.nstr(abs(g - mp.mpf(ref))/mp.mpf(ref), 4)
out["I3_pass"] = bool(all(mp.mpf(out[f"I3_{x}_rel_vs_recorded"]) < mp.mpf("1e-6") for x in ("53", "sG")))
out["seen_after_the_fact_k_for_PDG_1.2754"] = mp.nstr((mp.mpf("1.2754") - mp.mpf(5)/4)/((1/V2n - 1)/4), 6)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"scriptFile": Path(__file__).name, **out}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / "ga_skein.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
