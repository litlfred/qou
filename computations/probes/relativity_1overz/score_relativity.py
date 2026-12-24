"""Score IP_third + alpha^2 (R0 Z^4 - R1c Z^3) against NIST for the lithium-like and
sodium-like sequences. Stage 1: R1c is the Dirac-Coulomb part only (Breit not
included). alpha: CODATA 2022 1/alpha, a measured input (owner card 2026-12-19).
Arithmetic exact: rationals, plus the closed form of R1c in ln 2, ln 3, ln 5
(sympy); only the printed percentages are rounded for display."""
import json
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
import os
import sys
from fractions import Fraction as F

import sympy as sp
from qou_substrate.codata import value_str

HERE = os.path.dirname(os.path.abspath(__file__))
P = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from r0_dirac import r0  # noqa: E402

ALPHA = 1 / F(value_str("inverse fine-structure constant"))
R1 = json.load(open(os.path.join(HERE, "r1_coulomb.witness.json")))
RC = json.load(open(os.path.join(HERE, "r1_contact.witness.json")))
SEQ = {"lithium_like": ("third_order_1overz/lithium-third-order.witness.json", 2),
       "sodium_like": ("sodium_like_third_order/sodium-like-third-order.witness.json", 3)}


def pct(x):
    return str(sp.N(x, 4))


out = {"alpha": "CODATA 2022 1/alpha = " + value_str("inverse fine-structure constant") + " (measured input)",
       "stage": "R1 = Dirac-Coulomb + Breit-Pauli contact; orbit-orbit not included", "rows": []}
for seq, (path, n) in SEQ.items():
    for r in json.load(open(os.path.join(P, path)))["comparison"]:
        lv = r["level"]
        l = "spdf".index(lv[1])
        Z = F(r["Z"])
        obs, ip3 = F(r["IP_obs"]), F(r["IP_third_order"])
        rel0 = ALPHA ** 2 * r0(n, l) * Z ** 4
        rel1 = -sp.Rational(ALPHA ** 2 * Z ** 3) * sp.sympify(R1[seq][lv]["R1_coulomb"])
        e3 = (ip3 - obs) / obs * 100
        eR0 = (ip3 + rel0 - obs) / obs * 100
        relc = -ALPHA ** 2 * F(RC[seq][lv]) * Z ** 3
        eR = (ip3 + rel0 + rel1 - obs) / obs * 100
        eRc = (ip3 + rel0 + rel1 + relc - obs) / obs * 100
        out["rows"].append({"seq": seq, "spectrum": r["spectrum"], "Z": int(Z), "level": lv,
                            "err_third_pct": pct(e3), "err_R0_pct": pct(eR0), "err_R0_R1c_pct": pct(eR), "err_R0_R1c_contact_pct": pct(eRc),
                            "Z2_resid_third": pct(Z ** 2 * (obs - ip3)),
                            "Z2_resid_rel": pct(Z ** 2 * (obs - ip3 - rel0 - rel1)),
                            "Z2_resid_rel_contact": pct(Z ** 2 * (obs - ip3 - rel0 - rel1 - relc))})
json.dump(q0_stamped(out, "independent",
    reason="reads no value of q0: 1/Z + alpha^2 relativistic IP scoring using CODATA 2022 alpha against NIST ASD"), sys.stdout, indent=1)
