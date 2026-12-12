#!/usr/bin/env python3
"""H2 Bohr-1913 ring baseline (issue 13793). Atomic units. Prereg:
docs/audits/diatomic/2026-12-12-bohr-ring-baseline-preregistration.md.
Measured (NIST WebBook, Huber-Herzberg; library/nist-webbook-h2/constants.json) in comparison columns only."""
import json
_J = lambda x: __import__("mpmath").nstr(x, 15)
from mpmath import mp, mpf, sqrt, findroot, diff
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # sets mp.dps from the precision module
E = lambda r, z: 1/r**2 - 4/sqrt(r**2+z**2) + 1/(2*z) + 1/(2*r)
g = lambda r, z: (diff(E, (r, z), (1, 0)), diff(E, (r, z), (0, 1)))
r0, z0 = findroot(lambda r, z: g(r, z), (mpf("0.95"), mpf("0.55")))
Err = diff(E, (r0, z0), (2, 0)); Ezz = diff(E, (r0, z0), (0, 2)); Erz = diff(E, (r0, z0), (1, 1))
k = (Ezz - Erz**2/Err)/4          # d2E/dR2, R = 2z
re = 2*z0; De = -1 - E(r0, z0)
mu = mpf("1836.15267343")/2
Ehcm = mpf("219474.6313632")
w = sqrt(k/mu)*Ehcm; B = Ehcm/(2*mu*re**2)
a0A = mpf("0.529177210903")
obs = dict(re=mpf("0.74144")/a0A, k=mu*(mpf("4401.213")/Ehcm)**2, omega=mpf("4401.213"), Be=mpf("60.8530"), De_eq=mpf("38297")/Ehcm)
cmp = lambda v, o: mp.nstr((v/o-1)*100, 4)
out = dict(rho_ring=mp.nstr(r0, 8), re_a0=mp.nstr(re, 8), re_vs_obs_pct=cmp(re, obs["re"]),
  De_Eh=mp.nstr(De, 8), De_vs_obs_pct=cmp(De, obs["De_eq"]), k_Eh_a0sq=mp.nstr(k, 8), k_vs_obs_pct=cmp(k, obs["k"]),
  omega_cm1=mp.nstr(w, 8), omega_vs_obs_pct=cmp(w, obs["omega"]), Be_cm1=mp.nstr(B, 8), Be_vs_obs_pct=cmp(B, obs["Be"]),
  obs_rho=mp.nstr(obs["re"], 6), obs_kappa=mp.nstr(obs["k"], 6),
  note="D_e(obs)=38297 cm^-1 recalled, NOT verified (not on supplied page)")
print(json.dumps(out, indent=1, default=_J))
