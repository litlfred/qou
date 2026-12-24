"""qou-zf3d comparison script (measured values only here, via the labelled table in exact_inputs.py).
Exact (sympy): masses are exact rationals, angles enter through exact cos/sin."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, cos, sin, pi
from exact_inputs import MEAS, PRIOR, fl
m = dict(H=MEAS["m_H"], D=MEAS["m_D"], O=MEAS["m_O"], C12=sp.Integer(12), C13=MEAS["m_C13"])
mu = {k: 1/v for k, v in m.items()}
def rep(name, pred, obs, tol):
    miss = fl(100*(obs/pred - 1))
    print(f"{name}: pred {fl(pred):.5f} obs {fl(obs):.5f} miss {miss:+.3f} % -> {'PASS' if abs(miss) < tol else 'FAIL'} (tol {fl(tol):g} %)")
# H1  CO2 band centres (cm^-1)
r = sqrt((mu['O'] + 2*mu['C13'])/(mu['O'] + 2*mu['C12']))
rep("H1 nu3 13C/12C", r, MEAS["CO2_13_nu3"]/MEAS["CO2_12_nu3"], sp.Rational(3, 10))
rep("H1 nu2 13C/12C", r, MEAS["CO2_13_nu2"]/MEAS["CO2_12_nu2"], sp.Rational(3, 10))
# H2/H3 water fundamentals
obsH = dict(n1=MEAS["H2O_nu1"], n2=MEAS["H2O_nu2"], n3=MEAS["H2O_nu3"]); obsD = dict(n1=MEAS["D2O_nu1"], n2=MEAS["D2O_nu2"], n3=MEAS["D2O_nu3"])
ang = PRIOR["HOH_angle_deg"]*pi/180
ct = PRIOR["tetra_cos"]
for tag, ca, sa in (("H2a/H3a QOU 104.7195", cos(ang), sin(ang)), ("H2b/H3b tetrahedral 109.47", ct, sqrt(1 - ct**2))):
    g3 = lambda y: mu[y] + mu['O']*(1 - ca)
    rep(f"{tag}: nu3 D/H", sqrt(g3('D')/g3('H')), obsD['n3']/obsH['n3'], 2)
    def detA1(y):  # r = 1 (cancels in the ratio)
        g11 = mu[y] + mu['O']*(1 + ca); g22 = 2*(mu[y] + mu['O']*(1 - ca)); g12 = -sqrt(2)*mu['O']*sa
        return g11*g22 - g12*g12
    rep(f"{tag}: (nu1 nu2) D/H", sqrt(detA1('D')/detA1('H')), obsD['n1']*obsD['n2']/(obsH['n1']*obsH['n2']), 2)
# H4 bare spring chain
pred = sqrt(1 + 2*m['O']/m['C12']); o = MEAS["CO2_12_nu3"]/MEAS["CO2_nu1_unpert"]
print(f"H4 CO2 nu3/nu1 bare chain: pred {fl(pred):.4f} obs(unperturbed nu1 1337) {fl(o):.4f} miss {fl(100*(o/pred-1)):+.2f} %")
