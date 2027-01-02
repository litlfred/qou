"""Probe for PREREGISTRATION.md. Run: python3 -I probe.py ; writes witness json.

Exact throughout: q0 enters as the exact rational of its decimal pin, P1-P3 are
exact rational arithmetic (Fraction), P5-P6 are exact sympy expressions (pi, log,
q**(i kappa)) evaluated only for printing / integer rounding at 60 digits.
"""
import json, sys
from fractions import Fraction as Fr
import sympy as sp

# Named inputs: exact decimal strings, never float literals.
INPUTS = {
    # proton pin (package constant), data-free use; corpus Q0_PROTON_PIN to 17 digits
    "q0": "1.1099785827513808",
}
# P6 control only (comparison text, never inside a computed claim).
MEASURED = {
    # m_pi+/m_e, CODATA-era ratio 139.57039 MeV / 0.51099895 MeV (PDG 2022 / CODATA 2018)
    "m_pi/m_e": "273.13207",
    # m_mu/m_e, CODATA 2018 206.7682830(46); value as preregistered
    "m_mu/m_e": "206.7682827",
    # m_p/m_e, CODATA 2018 1836.15267343(11); value as preregistered
    "m_p/m_e": "1836.152673",
}


def nstr(x, k):
    """Print an exact value to k significant digits (formatting only)."""
    if isinstance(x, Fr):
        x = sp.Rational(x.numerator, x.denominator)
    # mp.nstr layout (trailing zeros stripped, "1.0" for integers), but rounded
    # by sympy from the exact value, so all k printed digits are correct
    # (mpmath at its default 53-bit precision would garble digits past ~16).
    s = str(sp.N(x, k))
    if "e" in s or "E" in s:
        return s
    if "." in s:
        s = s.rstrip("0")
        if s.endswith("."):
            s += "0"
    else:
        s += ".0"
    return s


q = Fr(INPUTS["q0"]); h = q - 1/q
def qn(k, q=q): return (q**k - q**-k)/(q - 1/q)
res = {}
# P1 (exact rational identity at q = q0)
err = max(abs((q**k-q**-k)**2 - (h**2*qn(k))*qn(k)*1) for k in range(1,13))
vk = [((q**k-q**-k)**2)/qn(k) for k in range(1,13)]
res["P1_max_abs_err"] = nstr(err,5)
res["P1_v_over_p_is_h2"] = all(vk[k-1]/qn(k) == h**2 for k in range(1,13))
# P2: D_q x^k = [k]_q-type with scale lam; check D(lam)=D/lam by definition on x^k and exchange R
def Dq(f, x, q=q): return (f(x)-f(q*x))/((1-q)*x)   # Jackson
x0 = Fr("0.7"); k = 5; lam = Fr("3.3")
f = lambda x: x**k
lhs = Dq(lambda y: f(lam*y), x0)          # derivative wrt rescaled variable
rhs = lam*Dq(f, lam*x0)
res["P2_dilation_covariance"] = lhs == rhs
# commutation Dx - qxD = 1 on test function (convention-dependent; check D(xf) - q x D f ... with f=x^k)
x = x0
comm = Dq(lambda y: y*f(y), x) - q*x*Dq(f, x)  # should equal f(x)*? ; compute ratio
res["P2_comm_value_over_f"] = nstr(comm/f(x),20)
R = lambda z,w: (z - q**2*w)/(w - q**2*z)
res["P2_R_scale_invariant"] = R(Fr(2),Fr(5)) == R(lam*2, lam*5)
# P3: e_q(-s x) = prod 1/(1+(1-q)... use q0>1 form: E_q(x)=prod(1+(1-q^-1) q^-n x); zeros/poles lattice ratios
poles = [ q**n/(1-1/q) for n in range(1,8)]  # lattice x_n = q^n/(1-1/q) for 1/(...) denominators of e_{1/q}
ratios = [poles[i+1]/poles[i] for i in range(len(poles)-1)]
res["P3_lattice_ratio_equals_q"] = all(r == q for r in ratios)
res["P3_R_pole_ratio_q2"] = nstr(q**2,20)
# P5: imaginary-k momentum, exact: q^(i kap) = exp(i kap log q)
Q = sp.Rational(q.numerator, q.denominator); H = Q - 1/Q
kap = sp.Rational(1, 2)
pk = (Q**(sp.I*kap) - Q**(-sp.I*kap))/H
res["P5_p_is_imag"] = sp.simplify(sp.re(pk.rewrite(sp.exp))) == 0   # exact: = 2i sin(kap log q)/h
res["P5_first_zero_kappa"] = nstr(sp.pi/sp.log(Q),20)
# P6 (control; measured ratios, exact rationals of their decimal strings)
for name, key in [("pi", "m_pi/m_e"), ("mu(circular)", "m_mu/m_e"), ("p(circular)", "m_p/m_e")]:
    t = sp.log(sp.Rational(MEASURED[key]))/sp.log(Q)
    n = sp.floor(t + sp.Rational(1, 2))       # nearest integer (certified by sympy)
    res["P6_"+name] = (nstr(t,8), nstr(abs(t-n),4))
from pathlib import Path
_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
if str(_ROOT / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import atomic_write_json, q0_stamped, WitnessBuilder as _WB

stamped = _WB.stamp_staleness_metadata(q0_stamped(res, "proton"), script_path=__file__, engine="sympy", q0_anchor="proton")
print(json.dumps(res, indent=1, default=str))
out_path = Path(sys.argv[1]) if len(sys.argv) > 1 else (_HERE / "q-momentum-laplace.witness.json")
atomic_write_json(out_path, stamped, indent=1)
