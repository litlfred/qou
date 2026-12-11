"""Preregistered (written before running). Scope (a), mpmath only, no float().

Quantities:
  M  = 2.2360116  needed Markov multiplier (docs/audits/2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md)
  S  = 11.4/1.78 cusp ratio, model/AME (PR 12127 via PR 12144 audit) -> isospin-slope shape error
  Markov(V^3) at x=q^2:  m(x) = (x-1) P(x) /((x+1)^3 q^4),  P = x^3 (x-1)^3 - (4x^3-3x^2+3x-1)
  per-state ps(x) = m * [2]^3/3 .
Preregistered predictions (negative if false):
  P1  At proton q0, |m| = 0.0769805346 (reproduces the flag audit; sanity, not a result).
  P2  At q^2 = zeta5^k (q = x^3, q^7 = x), the Z/4-orbit sum of m has an odd (sqrt5) component s and rational part r.
      Hit criterion for M: |s_ratio - M| < 2.5e-5 for any of  |s/r|, |r/s|, |s|, |r|, |m(zeta)|.
  P3  Hit criterion for S: same list within 1e-3 relative.
  P4  Real-q0 q-deformations of sqrt5 (family fixed now): 2[2]-1, sqrt([5]_q), [2]+[2]^-1... precisely:
        c1=2[2]-1, c2=sqrt([5]_q), c3=sqrt(1+[2][3]), c4=[3]-... excluded; c4=[2][3]/[2]... excluded.
      Family = {c1,c2,c3}.  Hit: within 2.5e-5 of M (flag only; family chosen before running, 3 items).
Any hit is a flag (selection), not a derivation.
"""
from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf, mpc, sqrt, exp, pi, nstr, fabs
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
def qn(n, q): return (q**n - q**(-n))/(q - 1/q)
def m_of(q):
    x = q*q
    P = x**3*(x-1)**3 - (4*x**3 - 3*x**2 + 3*x - 1)
    return (x-1)*P/((x+1)**3*q**4)
q0 = Q_MP
M = mpf('2.2360116'); S = mpf('11.4')/mpf('1.78')
print("P1 |m(q0)| =", nstr(m_of(q0), 12), " per-state:", nstr(m_of(q0)*(q0+1/q0)**3/3, 12))
z = exp(2j*pi/5)
V = []
for k in (1, 2, 3, 4):
    x = z**k; q = x**3
    assert fabs(q*q - x) < mpf(10)**-45
    V.append(m_of(q))
    print("k", k, nstr(V[-1], 15))
r = sum(V)/4
s = (V[0] + V[3] - V[1] - V[2])/4
print("rational part r =", nstr(r, 15), " odd (sqrt5) comp s =", nstr(s, 15), "  (s should be real*sqrt5-type: s/sqrt5 =", nstr(s/sqrt(5), 15), ")")
cands = {"|s/r|": fabs(s/r), "|r/s|": fabs(r/s), "|s|": fabs(s), "|r|": fabs(r), "|m(zeta)|": fabs(V[0]),
         "|V1/V2|": fabs(V[0]/V[1]), "|V1/V3|": fabs(V[0]/V[2])}
for name, v in cands.items():
    print(f"  {name:10s} = {nstr(v, 12):>16s}   |v-M|={nstr(fabs(v-M),4):>10s}   |v-S|/S={nstr(fabs(v-S)/S,4):>10s}")
two = q0 + 1/q0
c = {"2[2]-1": 2*two-1, "sqrt[5]_q": sqrt(qn(5, q0)), "sqrt(1+[2][3])": sqrt(1+two*qn(3, q0))}
for name, v in c.items():
    print(f"P4 {name:16s} = {nstr(v,12):>14s}   |v-M|={nstr(fabs(v-M),4):>10s}   |v-S|/S={nstr(fabs(v-S)/S,4)}")
print("sqrt5 =", nstr(sqrt(5), 12), " M =", M, " S =", nstr(S, 8))
# Exploratory (NOT preregistered): full Z/4 character decomposition along the orbit V1->V2->V4->V3 (generator zeta->zeta^2).
t = [V[0], V[1], V[3], V[2]]
I = mpc(0, 1)
comp = [sum(t[j]*I**(-a*j) for j in range(4))/4 for a in range(4)]
for a in range(4):
    print("char", a, nstr(comp[a], 12), "|.|=", nstr(fabs(comp[a]), 12))
print("ratios |c1/c3|,|c1/c0|:", nstr(fabs(comp[1]/comp[3]), 12), nstr(fabs(comp[1]/comp[0]) if fabs(comp[0])>mpf(10)**-30 else mpf('nan'), 12))
