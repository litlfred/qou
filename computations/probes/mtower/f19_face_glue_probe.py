"""PREREGISTERED (written before running), 2026-12-03.
P1  tau_D(P-) = 1/[2]^2 exactly, P- = (q - s)/[2].            expect: exact
P2  Jones multiplicativity: tau(p0 p1 p0) = tau(p0)/[2]^2, tau(p0 p1) = 1/[2]^4
    -> in the log chart, chained face projectors are exactly additive
       (zero connected 3-body term).                           expect: exact
P3  any per-face-constant energy: B(4He)/B(2H) <= C(4,2) = 6 < 12.72 (AME).
    combinatorial; expect: refuted-(a) for face counting at A <= 4.
P4  per-projector energy in the cal1_unique log chart,
    Phi(x) = m_e ln tau(x) / ln tau_e, tau_e = q^3 y_(3). No expectation; both
    '1 projector per face' and '3 per face' reported, NEITHER selected.
"""
import sympy as sp, mpmath as mp, sys
import pathlib; sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2]))
from _li_2_q_util import load_q_50dps
import _path_bridge  # noqa: E402, F401
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION  # noqa: E402
q = sp.symbols('q', positive=True)
two = q + 1/q
t = q**-2
B0 = sp.Matrix([[-t, 1], [0, 1]]); B1 = sp.Matrix([[1, 0], [t, -t]])
s0, s1 = q*B0, q*B1
assert sp.simplify(s0*s1*s0 - s1*s0*s1) == sp.zeros(2)
z = q**3/(q**2+1)
y21 = q**2/(q**2+1)**2          # conv D, y_111 = 0
y3 = 1 - 2*y21
I2 = sp.eye(2)
p0, p1 = (q*I2 - s0)/two, (q*I2 - s1)/two
def tau(M21, val3):  # P- vanishes on [3]
    return sp.simplify(y3*val3 + y21*M21.trace())
# Markov check: tau(s0) = z
print("tau(s0) - z =", sp.simplify(tau(s0, q) - z))
tp = tau(p0, 0); print("P1 tau(P-) * [2]^2 =", sp.simplify(tp*two**2))
print("P2 tau(p0 p1 p0)/(tau(p0)/[2]^2) =", sp.simplify(tau(p0*p1*p0, 0)/(tp/two**2)))
print("P2 tau(p0 p1)*[2]^4 =", sp.simplify(tau(p0*p1, 0)*two**4))
with mp.workdps(max(50, mp.mp.dps)):
    Q, Qi, Z = load_q_50dps()
    f = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(Q), 50)), 50)))
    me = mp.mpf('0.51099895069')
    tau_e = Q**3*f(y3)
    unit = me/mp.log(tau_e)
    eps = unit*mp.log(f(tp))
    print("P4 tau_e =", mp.nstr(tau_e, 15), " -ln[2]^2 per projector =", mp.nstr(-mp.log(f(tp)), 15))
    print("P4 energy per projector Phi(P-) =", mp.nstr(eps, 12), "MeV")
    AME = {'2H': AME_B_DEUTERON_MEV_VALIDATION, '4He': AME_B_HE4_MEV_VALIDATION}
    for k in (1, 3):
        for faces4 in (4, 6):
            print(f"   k={k} proj/face: 2H(1 face)={mp.nstr(k*eps,6)}  4He({faces4} faces)={mp.nstr(k*faces4*eps,6)}  ratio={faces4}")
    print("P3 AME ratio 4He/2H =", mp.nstr(AME['4He']/AME['2H'], 6), "  max face ratio = 6")
