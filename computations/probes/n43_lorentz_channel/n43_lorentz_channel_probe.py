"""N43: Lorentz channel of the well and the spin-orbit factor 2 (see PREREGISTRATION.md).

Exact sympy reduction of H = alpha.(p - i m beta f r) + beta (m + S) + V to the upper component,
S = s r^2/2 (scalar), V = k r^2/2 (vector), f the tensor (Dirac-oscillator / Reeb) coupling.
Extends ../thomas_half_dirac/thomas_half_probe.py with the scalar channel. Never reads q0.
"""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB

x, y, z = sp.symbols('x y z', real=True)
m, eps = sp.symbols('m epsilon', positive=True)
f, k, s, t = sp.symbols('f k s t', real=True)
X = (x, y, z)
R2 = x**2 + y**2 + z**2
sig = [sp.Matrix([[0, 1], [1, 0]]), sp.Matrix([[0, -sp.I], [sp.I, 0]]), sp.Matrix([[1, 0], [0, -1]])]


def sdot(ops, psi):
    out = sp.zeros(2, 1)
    for i in range(3):
        out += sig[i] * ops[i](psi)
    return out


def Lop(i, psi):
    j, l = (i + 1) % 3, (i + 2) % 3
    return (-sp.I) * (X[j] * psi.diff(X[l]) - X[l] * psi.diff(X[j]))


def sL(psi):
    return sum((sig[i] * Lop(i, psi) for i in range(3)), sp.zeros(2, 1))


def coeff(S, V, fv):
    # upper component: sigma.A g sigma.B psi, g = 1/(E + m + S - V), E = m + eps
    g = 1 / (2 * m + eps + S - V)
    A = [lambda p, i=i: -sp.I * p.diff(X[i]) + sp.I * m * fv * X[i] * p for i in range(3)]
    B = [lambda p, i=i: -sp.I * p.diff(X[i]) - sp.I * m * fv * X[i] * p for i in range(3)]
    O = lambda psi: sdot(A, sdot(B, psi) * g)
    psiA = sp.Matrix([x + sp.I * y, 0])        # sigma.L = +1
    psiB = sp.Matrix([z, x + sp.I * y])        # sigma.L = -2
    la = sp.simplify(sL(psiA)[0] / psiA[0])
    lb = sp.simplify(sL(psiB)[0] / psiB[0])
    assert sp.simplify(sL(psiA) - la * psiA) == sp.zeros(2, 1)
    assert sp.simplify(sL(psiB) - lb * psiB) == sp.zeros(2, 1)
    ra = sp.simplify(O(psiA)[0] / psiA[0])
    rb = sp.simplify(O(psiB)[0] / psiB[0])
    return sp.simplify((ra - rb) / (la - lb))


def lead(c, order=3):
    return sp.simplify(sp.series(c.subs(m, 1 / t), t, 0, order).removeO())


S, V = s * R2 / 2, k * R2 / 2
c_gen = coeff(S, V, f)
c_vec = coeff(0, V, 0)
c_sca = coeff(S, 0, 0)
c_bal = coeff(-V, V, 0)
c_vec2k = c_vec.subs(k, 2 * k)

d = sp.symbols('d', real=True)
P1 = sp.simplify(c_gen.subs(k, s + d)).free_symbols.isdisjoint({s})  # depends on k - s only
P2 = sp.simplify(c_sca - c_vec.subs(k, -s)) == 0
P3_exact = sp.simplify(c_bal - c_vec2k) == 0
P3_lead = sp.simplify(lead(c_bal) - 2 * lead(c_vec)) == 0
lead_gen = sp.expand(lead(c_gen))
P4 = sp.simplify(lead_gen - (-f + (k - s) / 4 * t**2)) == 0 if False else None
# P4: leading terms at order t^0 and t^2 (t = 1/m)
o0 = sp.simplify(lead_gen.coeff(t, 0))
o2_f0 = sp.simplify(lead_gen.coeff(t, 2).subs(f, 0))
P4 = (sp.simplify(o0 + f) == 0) and (sp.simplify(o2_f0 - (k - s) / 4) == 0)

res = {
    "c_general_exact": str(c_gen),
    "c_vector_only": str(c_vec), "c_scalar_only": str(c_sca), "c_balanced_s_eq_minus_k": str(c_bal),
    "leading_general_in_t_eq_1_over_m": str(lead_gen),
    "leading_vector_only": str(lead(c_vec)), "leading_balanced": str(lead(c_bal)),
    "P1_depends_on_k_minus_s_only": bool(P1), "P2_scalar_eq_vector_at_minus_s": bool(P2),
    "P3_balanced_eq_vector_at_2k_exact": bool(P3_exact), "P3_leading_factor_2": bool(P3_lead),
    "P4_tensor_leading_minus_f_and_well_(k-s)/4m2": bool(P4),
}
for kk, vv in res.items():
    print(kk, ":", vv)
assert all(res[kk] for kk in res if kk.startswith("P")), "a preregistered claim failed"
json.dump(_WB.stamp_staleness_metadata(q0_stamped(res, 'independent', 'exact sympy Dirac reduction with scalar, vector and tensor channels; never reads q0'), script_path=__file__, engine="sympy", q0_anchor=False),
          open(Path(__file__).parent / "n43-lorentz-channel.witness.json", "w"), indent=1)
