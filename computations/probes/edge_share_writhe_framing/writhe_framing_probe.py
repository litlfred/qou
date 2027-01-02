"""Exact sympy check of H1, H2 of PREREGISTRATION.md. Scope (a), nothing wired."""
import os, json, sympy as sp
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
H = os.path.dirname(os.path.abspath(__file__))
q = sp.symbols("q", positive=True); dl = q + 1 / q; Q = dl**2
v = {"s": -dl / q, "S": -dl * q}  # s = sigma, S = sigma^-1
zD = q**3 / (q**2 + 1); te = 1 / dl
ptr_sigma = sp.simplify(q * dl - 1); ptr_sigma_inv = sp.simplify(sp.Rational(1) / q * dl - 1)
def W(p): return sp.simplify(Q + sum(v[c] for c in p))
def closes(p): x = [v[c] for c in p]; return sp.simplify(x[0] * x[1] * x[2] - Q * (Q + sum(x)))
out = {"H1_ptr_sigma_minus_q2": str(sp.simplify(ptr_sigma - q**2)), "H1_ptr_sigmainv_minus_qm2": str(sp.simplify(ptr_sigma_inv - q**-2))}
for nm, p in (("ex1", "ssS"), ("ex2", "sSS")):
    w = W(p); S = sp.simplify(-q / w)
    out[nm] = {"closing_residual": str(closes(p)), "W": str(sp.factor(w)), "S=-q/W": str(sp.factor(S)), "S_minus_zD": str(sp.simplify(S - zD)), "S_minus_tau_e": str(sp.simplify(S - te))}
out["ratio_ex1_over_ex2"] = str(sp.simplify(sp.simplify(-q / W("ssS")) / sp.simplify(-q / W("sSS"))))
assert out["H1_ptr_sigma_minus_q2"] == "0" and out["H1_ptr_sigmainv_minus_qm2"] == "0"
assert out["ex1"]["S_minus_zD"] == "0" and out["ex2"]["S_minus_tau_e"] == "0" and out["ratio_ex1_over_ex2"] == "q**2"
assert out["ex1"]["closing_residual"] == "0" and out["ex2"]["closing_residual"] == "0"
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "independent", "exact sympy identities in the symbol q; no pin is read")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
print(json.dumps(out, indent=1, default=_mpfj)); _awj(os.path.join(H, "writhe-framing.witness.json"), _payload, indent=1)
