# R28 driver: H2 BO curve with a fixed ECG basis (centres scale with R) and ladders; see preregistration-R28-operator-balance-h2.md
# Usage: python3 r28_operator_balance_h2.py r28_basis_N250.pkl
# What is exact and what is not (stated, bean qou-zf3c):
# - The electronic energy E(R) at each node is the lowest generalized eigenvalue of the 250-function ECG pencil
#   built by r28_ecg.py. Its float64 value is now CERTIFIED by r28_ecg_certify.py (python-flint ball arithmetic,
#   320 bits): every node lies in [sigma, theta] with theta - sigma = 1e-25 (Rayleigh-quotient upper bound,
#   Sylvester-inertia lower bound), and |theta - float64| <= 4.8e-14 E_h over the 49 nodes. Run with
#   R28_CERTIFIED=r28_ecg_certified.json (R28_CERT_END=upper|lower) to build the ladder from either end of the
#   brackets; both ends and the float64 run print identical tables (R28-output-certified.txt).
# - Exact from there on (exact_ladder.py): the curve U(R) = E(R) + 1/R is the rational polynomial
#   interpolating the 48 node values (Chebyshev points of [45/64, 115/32] rounded to dyadic
#   rationals, so each node R is exactly the float the ECG code receives); R_e is a rational cut
#   of U'(R); the J = 0 levels are Rayleigh-Ritz on (1 - t^2) t^n, n < 40, with Dirichlet ends,
#   located as roots of the exact characteristic polynomial. Masses and Komasa levels come from
#   the labelled table in exact_inputs.py.
# - The H2 ladder depends on the inner Dirichlet end (the ECG curve stops at 0.70 a0): with the
#   same curve, an end at 0.75 a0 (the earlier finite-difference grid) gives nu1 = 4164.43 and
#   -D2(0)/2 = 116.81; the end at 45/64 a0 gives 4163.80 and 117.54. Every test passes either way.
import sys, os, pickle
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from multiprocessing import Pool
import sympy as sp
from sympy.polys.domains import QQ
from exact_inputs import MEAS, fl, rational_cut
from exact_ladder import toS, toQ, interp, pval, pder, ritz_matrices, levels as ritz_levels
from r28_ecg import matrices, energy

basis = pickle.load(open(sys.argv[1], 'rb'))
a, b = QQ(45, 64), QQ(115, 32)                       # inside the ECG range [0.70, 3.60]
c, h = (a + b)/2, (b - a)/2                          # 275/128, 185/128: dyadic
NODES = 48
tn = []
for k in range(NODES):
    x = sp.N(sp.cos(sp.pi*(2*k + 1)/(2*NODES)), 30)
    tn.append(QQ(int(sp.floor(x*2**14 + sp.Rational(1, 2))), 2**14))
Rn = [c + h*t for t in tn]


CERT = os.environ.get('R28_CERTIFIED')          # r28_ecg_certified.json from r28_ecg_certify.py
CERT_END = os.environ.get('R28_CERT_END', 'upper')
if CERT:
    import json
    _c = {n['R']: n for n in json.load(open(CERT))['nodes']}


def E_node(R):
    """ECG energy at the dyadic R. With R28_CERTIFIED set: an end of the certified bracket (exact decimal, read
    as a rational); otherwise the float64 ECG value, read as the exact rational of its binary value."""
    if CERT:
        n = _c['%d/%d' % (int(R.numerator), int(R.denominator))]
        assert n['bracket_ok'], n
        return sp.Rational(n['theta_upper'] if CERT_END == 'upper' else n['sigma_lower'])
    return sp.Rational(float(energy(*matrices(basis, float(toS(R))))))


if __name__ == '__main__':
    with Pool(4) as pool:
        En = pool.map(E_node, Rn + [QQ(7, 5)])
    Un = [toQ(e) + 1/R for e, R in zip(En, Rn)]
    E14 = fl(En[-1] + sp.Rational(5, 7)); ref = MEAS["E_BO_H2_1p4"]
    print('implementation check: E(1.4) = %.7f vs BO %s: diff %.2e %s'
          % (E14, format(fl(ref), '.7f'), E14 - fl(ref), 'OK' if abs(E14 - fl(ref)) < 2e-5 else 'NOT OK'))
    u = interp(tn, Un)
    u1, u2 = pder(u), pder(pder(u))
    tof = lambda R: (toQ(R) - c)/h
    Rlo, Rhi = rational_cut(lambda R: toS(pval(u1, tof(R))), sp.Rational(13, 10), sp.Rational(3, 2), 60)
    te = tof((Rlo + Rhi)/2)
    Re, Ue = c + h*te, pval(u, te); De = -1 - Ue
    print('R_e = %.4f a0, E(R_e) = %.7f, D_e = %.7f E_h' % (fl(toS(Re)), fl(toS(Ue)), fl(toS(De))))
    Eh = MEAS["Eh_cm"]; me_mp = MEAS["mp_me"]; md_mp = MEAS["md_u"]/MEAS["mp_u"]
    mus = {'H2': me_mp/2, 'D2': me_mp*md_mp/2}
    obs = {'H2': MEAS["D0_H2"][:3], 'D2': MEAS["D0_D2"][:3]}

    def rep(tag, p, o, band):
        m = fl((p - o)/o*100)
        print('  %s: pred %.3f obs %.3f miss %+.3f %% %s' % (tag, fl(p), fl(o), m, 'PASS' if abs(m) < band else 'FAIL'))
    S, V, K1 = ritz_matrices(u, h, 40)
    nu = {}
    for m, mu in mus.items():
        ev = [toS(e) for e in ritz_levels(S, V, K1, toQ(mu), 4)]
        G = [(e - ev[0])*Eh for e in ev]; E = [obs[m][0] - t for t in obs[m]]
        nu[m] = (G[1], E[1] - E[0])
        print(m)
        rep('(T1) nu1', G[1], E[1] - E[0], sp.Rational(1, 2))
        rep('(T2) omega x = -D2(0)/2', -(G[2] - 2*G[1] + G[0])/2, -(E[2] - 2*E[1] + E[0])/2, 5)
        rep('(T4) D0', (-1 - ev[0])*Eh, obs[m][0], sp.Rational(1, 2))
        print('  info: S = D2(1)/D2(0) = %.4f' % fl((G[3] - 2*G[2] + G[1])/(G[2] - 2*G[1] + G[0])))
    rep('(T3) nu1(D2)/nu1(H2)', nu['D2'][0]/nu['H2'][0], nu['D2'][1]/nu['H2'][1], sp.Rational(1, 2))
    k = toS(pval(u2, te)/(h*h)); Delta = k*toS(Re)**2/(2*toS(De))
    print('info: Morse read-off Delta = k R_e^2/(2 D_e) = %.4f (vs omega_e x_e/B_e 1.994)' % fl(Delta))
