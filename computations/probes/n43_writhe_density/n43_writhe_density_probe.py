"""N43 F3: a radial writhe density as the vector carrier (see PREREGISTRATION.md).

Exact sympy, symbolic q, never reads q0. W1: the ribbon twist on the Podles spinor blocks
l = 1/2, 3/2 (Dabrowski-Sitarz D) is block-scalar and commutes with D and Gamma. W2: a phase chi(t, x)
gives potentials with zero field strength.
"""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped

q = sp.symbols('q', positive=True)
H = Path(__file__).resolve().parent


def qint(n):
    return sp.cancel((q**n - q**(-n)) / (q - 1 / q))


res = {}
# W1: S = (V_{1/2} (x) C^2) + (V_{3/2} (x) C^2); D maps |l,m>+ <-> |l,m>- with [l+1/2]
blocks = []
for l2 in (1, 3):
    d = l2 + 1
    l = sp.Rational(l2, 2)
    Dl = sp.kronecker_product(sp.eye(d), sp.Matrix([[0, 1], [1, 0]])) * qint(l + sp.Rational(1, 2))
    Gl = sp.kronecker_product(sp.eye(d), sp.diag(1, -1))
    Tl = q**(2 * l * (l + 1)) * sp.eye(2 * d)
    blocks.append((Dl, Gl, Tl, l))
D = sp.diag(*[b[0] for b in blocks])
G = sp.diag(*[b[1] for b in blocks])
T = sp.diag(*[b[2] for b in blocks])
f = sp.Function('f')
fT = sp.diag(*[f(b[2][0, 0]) * sp.eye(b[2].shape[0]) for b in blocks])  # any function of the twist
n = D.shape[0]
Z = sp.zeros(n, n)
res["W1"] = {
    "twist_commutes_with_D": bool(sp.simplify(T * D - D * T) == Z),
    "twist_commutes_with_Gamma": bool(sp.simplify(T * G - G * T) == Z),
    "f_twist_commutes_with_D": bool(sp.simplify(fT * D - D * fT) == Z),
    "block_values": {str(b[3]): str(b[2][0, 0]) for b in blocks},
}
# cross term of (aD + X)^2 with X = f(theta): commutator [D, X] = 0, so no spin-orbit source
a = sp.symbols('a')
sq = sp.expand((a * D + fT) ** 2)
res["W1"]["commutator_D_X_zero"] = bool(sp.simplify(D * fT - fT * D) == Z)
res["W1"]["holds"] = all(res["W1"][k] for k in ("twist_commutes_with_D", "twist_commutes_with_Gamma",
                                                  "f_twist_commutes_with_D", "commutator_D_X_zero"))

# W2: chi(t, x, y, z) general and chi = t * w(r)
t, x, y, z = sp.symbols('t x y z', real=True)
chi = sp.Function('chi')(t, x, y, z)
w = sp.Function('w')
r = sp.sqrt(x**2 + y**2 + z**2)


def field(chi_):
    V0 = sp.diff(chi_, t)
    A = [-sp.diff(chi_, c) for c in (x, y, z)]
    E = [sp.simplify(-sp.diff(V0, c) - sp.diff(Ai, t)) for c, Ai in zip((x, y, z), A)]
    return V0, E


V0g, Eg = field(chi)
V0w, Ew = field(t * w(r))
res["W2"] = {"E_general_chi": [str(e) for e in Eg], "V0_writhe_rate": str(V0w), "E_writhe_rate": [str(e) for e in Ew],
             "holds": all(e == 0 for e in Eg + Ew)}
res["W3"] = {"holds": res["W1"]["holds"] and res["W2"]["holds"],
             "statement": "neither the twist (natural, block-constant) nor a writhe phase (exact, F=0) gives a non-gauge V0 with gradient"}
res["W4"] = {"twist_on_block_l": "q^(2 l (l+1)) * 1 (vector channel, l(l+1) type, not l.s)"}
res["all_hold"] = res["W1"]["holds"] and res["W2"]["holds"]
print(json.dumps(res, indent=1))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"description": "N43 F3: writhe density as vector carrier; exact sympy; preregistered W1-W4", **res}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="proton")
(H / "n43-writhe-density.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
