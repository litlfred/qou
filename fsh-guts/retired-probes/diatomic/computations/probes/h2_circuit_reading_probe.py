#!/usr/bin/env python3
"""H2 circuit-reading variants V0,V1,V2 (issue 13793). Prereg committed first:
docs/audits/diatomic/2026-12-12-circuit-reading-preregistration.md. Atomic units; mpmath."""
import json
_J = lambda x: __import__("mpmath").nstr(x, 15)
from mpmath import mp, mpf, sqrt, findroot, diff
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # sets mp.dps from the precision module
q = mpf("1.1099785827513808075916690956107688798744991218736")
two = q + 1/q
def solve(g2):          # g2 = Coulomb coupling e^2
    E = lambda r, z: 1/r**2 - g2*(4/sqrt(r**2+z**2) - 1/(2*z) - 1/(2*r))
    r0, z0 = findroot(lambda r, z: (diff(E, (r, z), (1, 0)), diff(E, (r, z), (0, 1))), (mpf("0.95"), mpf("0.55")))
    Err = diff(E, (r0, z0), (2, 0)); Ezz = diff(E, (r0, z0), (0, 2)); Erz = diff(E, (r0, z0), (1, 1))
    return 2*z0, (Ezz - Erz**2/Err)/4, E
rho_obs, kap_obs = mpf("1.40112"), mpf("0.369194")
res = {}
re0, k0, _ = solve(mpf(1)); res["V0"] = (re0, k0)
res["V1"] = (re0, k0/two**2)          # all energies / [2]^2, geometry fixed
# V2: coupling e^2 -> e^2/[2]^2 in units of the ORIGINAL a0 (a0_eff = [2]^2 a0, E_h_eff = E_h/[2]^2)
res["V2"] = (re0*two**2, k0/two**2/two**4*two**0)  # k in E_h/a0^2: (E_h/[2]^2)/([2]^2 a0)^2 * k0 = k0/[2]^6
res["V2"] = (re0*two**2, k0/two**6)
out = {n: dict(rho=mp.nstr(r, 6), rho_err_pct=mp.nstr((r/rho_obs-1)*100, 4), kappa=mp.nstr(k, 6),
               kappa_err_pct=mp.nstr((k/kap_obs-1)*100, 4)) for n, (r, k) in res.items()}
print(json.dumps(out, indent=1, default=_J))
