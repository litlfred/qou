"""qou-zf3d comparison script (measured values only here)."""
from math import sqrt, cos, acos, radians, degrees
m = dict(H=1.00782503, D=2.01410178, O=15.99491462, C12=12.0, C13=13.00335484)
mu = {k: 1/v for k, v in m.items()}
def rep(name, pred, obs, tol):
    miss = 100*(obs/pred - 1)
    print(f"{name}: pred {pred:.5f} obs {obs:.5f} miss {miss:+.3f} % -> {'PASS' if abs(miss) < tol else 'FAIL'} (tol {tol} %)")
# H1  CO2 band centres (cm^-1): 12C16O2 nu3 2349.143, nu2 667.380; 13C16O2 nu3 2283.488, nu2 648.478
r = sqrt((mu['O'] + 2*mu['C13'])/(mu['O'] + 2*mu['C12']))
rep("H1 nu3 13C/12C", r, 2283.488/2349.143, 0.3)
rep("H1 nu2 13C/12C", r, 648.478/667.380, 0.3)
# H2/H3 water fundamentals: H2O nu1 3657.05 nu2 1594.75 nu3 3755.93; D2O nu1 2671.65 nu2 1178.38 nu3 2787.72
obsH = dict(n1=3657.05, n2=1594.75, n3=3755.93); obsD = dict(n1=2671.65, n2=1178.38, n3=2787.72)
for tag, a in (("H2a/H3a QOU 104.7195", radians(104.7195)), ("H2b/H3b tetrahedral 109.47", acos(-1/3))):
    g3 = lambda y: mu[y] + mu['O']*(1 - cos(a))
    rep(f"{tag}: nu3 D/H", sqrt(g3('D')/g3('H')), obsD['n3']/obsH['n3'], 2)
    def detA1(y):  # r = 1 (cancels in the ratio)
        g11 = mu[y] + mu['O']*(1 + cos(a)); g22 = 2*(mu[y] + mu['O']*(1 - cos(a))); g12 = -sqrt(2)*mu['O']*__import__('math').sin(a)
        return g11*g22 - g12*g12
    rep(f"{tag}: (nu1 nu2) D/H", sqrt(detA1('D')/detA1('H')), obsD['n1']*obsD['n2']/(obsH['n1']*obsH['n2']), 2)
# H4 bare spring chain
pred = sqrt(1 + 2*m['O']/m['C12'])
print(f"H4 CO2 nu3/nu1 bare chain: pred {pred:.4f} obs(unperturbed nu1 1337) {2349.143/1337:.4f} miss {100*(2349.143/1337/pred-1):+.2f} %")
