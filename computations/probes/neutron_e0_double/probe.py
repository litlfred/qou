#!/usr/bin/env python3
"""Pass 13 (preregistered): does canonical E0 already carry the transition q^-2? Exact sympy."""
import json
from pathlib import Path
import sympy as sp
HERE = Path(__file__).resolve().parent
a, h, z, d, q = sp.symbols("a h z d q", positive=True)
f_lift = sp.simplify((d * a * h) / (d * a * h + d * a / z))
D1 = {"f_in_lift": str(f_lift), "df_da": str(sp.simplify(sp.diff(f_lift, a))),
      "specialised_matches": sp.simplify(f_lift.subs({h: q - 1 / q, z: q**3 / (q**2 + 1)}) - q**2 * (q**2 - 1) / (q**4 + 1)) == 0}
hb = 1 - 1 / q
T = 1 / (1 - hb**2)
ratio_T = sp.factor(sp.simplify(T / T.subs(q, 1 / q)))
mono = sp.simplify(ratio_T / q**sp.degree(sp.numer(ratio_T), q))
D2 = {"T": str(sp.factor(T)), "bar_ratio_T": str(ratio_T),
      "is_monomial": bool(sp.simplify(ratio_T).is_Pow or sp.simplify(ratio_T).is_Symbol or (sp.simplify(ratio_T).as_numer_denom()[1] == 1 and len(sp.Poly(sp.numer(ratio_T), q).terms()) == 1))}
f = q**2 * (q**2 - 1) / (q**4 + 1)
D3 = {"bar_ratio_class_unit": str(sp.simplify((1 / f) / (1 / f).subs(q, 1 / q)))}
D4 = {"note": "([2]/2)^3 alone (f=0 row of pass 10): +23.2 %; q^-2([2]/2)^3: +0.0056 %"}
res = {"D1": D1, "D2": D2, "D3": D3, "D4": D4}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
