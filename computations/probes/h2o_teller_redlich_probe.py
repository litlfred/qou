#!/usr/bin/env python3
"""H2O/D2O Teller-Redlich product-rule probe (issue 13793). Prereg:
docs/audits/diatomic/2026-12-12-h2o-modes-preregistration.md. Measured data recalled, unverified."""
import json
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
from mpmath import mp, mpf, cos, sin, pi, sqrt, matrix
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # sets mp.dps from the precision module
mH, mD, mO = mpf("1.00782503"), mpf("2.01410178"), mpf("15.9949146")
def dets(my, a_deg, r=mpf(1)):
    a = a_deg*pi/180
    uy, ux = 1/my, 1/mO
    G11 = uy + ux*(1+cos(a)); G12 = -sqrt(2)*ux*sin(a)/r
    G22 = 2*uy/r**2 + 2*ux*(1-cos(a))/r**2
    G33 = uy + ux*(1-cos(a))
    return G11*G22-G12**2, G33
obs = dict(H=(mpf("3657.05"), mpf("1594.75"), mpf("3755.93")), D=(mpf("2671.46"), mpf("1178.38"), mpf("2788.05")))
obsA = obs["H"][0]*obs["H"][1]/(obs["D"][0]*obs["D"][1]); obsB = obs["H"][2]/obs["D"][2]
res = {"obs_A1_product_ratio": mp.nstr(obsA, 8), "obs_B2_ratio": mp.nstr(obsB, 8)}
A = {}
for ang in (mpf("107.19"), mpf("104.5")):
    dH, gH = dets(mH, ang); dD, gD = dets(mD, ang)
    pA = sqrt(dH/dD); pB = sqrt(gH/gD)
    A[ang] = pA
    res[f"angle_{ang}"] = dict(A1=mp.nstr(pA, 8), B2=mp.nstr(pB, 8),
        A1_vs_obs_pct=mp.nstr((pA/obsA-1)*100, 4), B2_vs_obs_pct=mp.nstr((pB/obsB-1)*100, 4))
res["H3_A1_change_pct"] = mp.nstr((A[mpf("107.19")]/A[mpf("104.5")]-1)*100, 4)
print(json.dumps(res, indent=1, default=_J))
