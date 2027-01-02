"""One grading? Framing theta, full twist, chiral step, Bratteli q-tower, and the three framing-weight choices.
Scope (a). Exact identities by sympy/Fraction; numerics mpf only (q0 from qou_substrate). Nothing wired."""
import os, sys, json
from fractions import Fraction
import sympy as sp, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
out = {}

# 1. content identity: 2 c(lambda) = n(n-1)/2 + t(m) - n t(1), t(m)=m(m+2)/2, m=n-2k  (two-row shapes)
def c2(n, k):  # sum of contents of (n-k,k)
    return sum(j for j in range(n - k)) + sum(j - 1 for j in range(k))
t = lambda m: Fraction(m * (m + 2), 2)
bad = []; cnt = 0
for n in range(2, 41):
    for k in range(0, n // 2 + 1):
        m = n - 2 * k; cnt += 1
        if 2 * c2(n, k) != Fraction(n * (n - 1), 2) + t(m) - n * t(1): bad.append((n, k))
out["content_identity"] = {"cases": cnt, "failures": bad}
assert not bad

# 2. explicit H_3: full twist is q^{2c} on each irrep; chiral step = bar involution
q = sp.symbols("q", positive=True)
S1 = sp.Matrix([[q, 1], [0, -1 / q]]); x = sp.symbols("x")
S2 = sp.Matrix([[-1 / q, 0], [x, q]])
sol = sp.solve(list((S1 * S2 * S1 - S2 * S1 * S2).applyfunc(sp.simplify)), x, dict=True)
S2 = S2.subs(sol[0]); assert sp.simplify(S1 * S2 * S1 - S2 * S1 * S2) == sp.zeros(2)
D2 = sp.simplify((S1 * S2) ** 3)
assert sp.simplify(D2 - sp.eye(2)) == sp.zeros(2)  # c(2,1)=0 -> q^0
inv = lambda M: sp.simplify(M.inv())
assert sp.simplify(S1 * S1 - (q - 1 / q) * S1 - sp.eye(2)) == sp.zeros(2)
# sigma^-1 satisfies the Hecke relation with q -> 1/q
Si = inv(S1); assert sp.simplify(Si * Si - (1 / q - q) * Si - sp.eye(2)) == sp.zeros(2)
out["H3"] = {"twist_on_21": "1 (=q^{2c}, c=0)", "sigma_inv_is_Hecke_generator_at_1_over_q": True}
ch = {"(3)": (q, q**2, q**6), "(21)": None, "(111)": (-1 / q, q**-2, q**-6)}  # sigma, sigma1sigma2, Delta^2

# 3. Ocneanu weights on H_3: y_(1^3) as function of z
y3, y21, y111, z = sp.symbols("y3 y21 y111 z")
chi21_s = S1.trace(); chi21_c = (S1 * S2).trace()
eqs = [y3 + 2 * y21 + y111 - 1, q * y3 + chi21_s * y21 - y111 / q - z, q**2 * y3 + chi21_c * y21 + y111 / q**2 - z**2]
# note chi_111(s1 s2) = q^-2, chi_3(s1s2)=q^2
sol = sp.solve(eqs, [y3, y21, y111], dict=True)[0]
y111z = sp.factor(sp.simplify(sol[y111]))
zD = q**3 / (q**2 + 1); br2 = q + 1 / q
cands = {"z_D=q^3/(q^2+1)": zD, "1/[2]": 1 / br2, "q": q, "1": sp.Integer(1)}
out["y111_at"] = {k: str(sp.factor(sp.simplify(y111z.subs(z, v)))) for k, v in cands.items()}
assert sp.simplify(y111z.subs(z, zD)) == 0
assert sp.simplify(y111z.subs(z, 1 / br2)) != 0
# TL-quotient weights at z_D are dimension weights: y21 and y3
out["y_at_zD"] = {"y3": str(sp.factor(sp.simplify(sol[y3].subs(z, zD)))), "y21": str(sp.factor(sp.simplify(sol[y21].subs(z, zD))))}
# 4. framing decomposition of z_D and bar covariance
assert sp.simplify(zD - q**sp.Rational(1, 2) * q**sp.Rational(3, 2) / br2) == 0   # q^{1/2} theta_{1/2} / [2]
assert sp.simplify((zD - (q - 1 / q)) - zD.subs(q, 1 / q)) == 0  # tr(sigma^-1)=tr(sigma)-h=z_D(1/q)
assert sp.simplify(zD / zD.subs(q, 1 / q) - q**4) == 0
out["zD_decomposition"] = "z_D = q^{1/2}*theta_{1/2}/[2], theta_{1/2}=q^{3/2}; tr(sigma^-1)=z_D(1/q); z_D(q)/z_D(1/q)=q^4"

# 5. Jackson / symmetric / classical ball moments, spin-orbit and edge-share candidates at q0
q0 = Q_MP  # proton-pin q0, display only
lam = mp.log(q0)
lam = mp.log(q0)
br = lambda n: (q0**n - q0**-n) / (q0 - 1 / q0)
p = q0**2
jack = lambda n: (1 - p) / (1 - p ** (n + 1))
mom = {"classical 3/5": mp.mpf(3) / 5, "symmetric [3]/[5]": br(3) / br(5), "Jackson base q^2": jack(4) / jack(2)}
assert abs(mom["Jackson base q^2"] - q0**-2 * br(3) / br(5)) < mp.mpf(10) ** -25
out["ball_moment"] = {k: mp.nstr(v, 12) for k, v in mom.items()}
out["ball_moment_rel_to_classical"] = {k: mp.nstr(v / mom["classical 3/5"] - 1, 6) for k, v in mom.items()}
sq = {"1/2": mp.mpf(1) / 2, "q-1": q0 - 1, "1/[2]": 1 / (q0 + 1 / q0), "tanh(lam/2)": mp.tanh(lam / 2), "(q-1/q)/4": (q0 - 1 / q0) / 4}
bar = lambda f: None
out["spin_orbit_candidates"] = {k: mp.nstr(v, 10) for k, v in sq.items()}
sym = {  # bar parity f(1/q) vs f(q): +1 even, -1 odd, 0 neither
 "1/2": 0 if False else "even", "1/[2]": "even", "tanh(lam/2)": "odd", "(q-1/q)/4": "odd", "q-1": "neither (odd only up to factor q)"}
out["bar_parity"] = sym
out["edge_share"] = {"1/2": "0.5", "1/[2]": mp.nstr(1 / (q0 + 1 / q0), 10), "z_D": mp.nstr(q0**3 / (q0**2 + 1), 10),
                     "z_D/(1/2)-1": mp.nstr(2 * q0**3 / (q0**2 + 1) - 1, 6), "z_D*[2]=q^2": mp.nstr(q0**2, 10)}
# 6. twist ratio for l.s (spin-orbit): theta_J/(theta_l theta_s) = q^{4 l.s}, l.s=(J(J+1)-l(l+1)-s(s+1))/2
ratio_ok = True
for l2 in range(0, 9):
    for s2 in (1,):
        for J2 in range(abs(l2 - s2), l2 + s2 + 1, 2):
            e = lambda m: Fraction(m * (m + 2), 2)  # exponent of q for theta_m (m = 2*spin)
            ls = Fraction(J2 * (J2 + 2) - l2 * (l2 + 2) - s2 * (s2 + 2), 8)  # l.s with spins = m/2
            ratio_ok &= (e(J2) - e(l2) - e(s2) == 4 * ls)
out["twist_ratio_exponent_is_4_l_dot_s"] = ratio_ok; assert ratio_ok
_awj(os.path.join(H, "framing-grading.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
