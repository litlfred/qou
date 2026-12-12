#!/usr/bin/env python3
"""Follow-up 2 (issue 13793): force constant from V(c)=(q^c-q^-c)^2.
Preregistration: docs/audits/diatomic/2026-12-12-diatomic-followups-preregistration.md.
Measured omega_e (Huber-Herzberg, recalled, unverified) only in comparison."""
import json
from mpmath import mp, mpf, log, sqrt
mp.dps = 80
q = mpf("1.1099785827513808075916690956107688798744991218736")
mpe = mpf("1836.15267343")  # proton pin ratio m_p/m_e (input)
mu = mpe/2
lam = log(q)
k_tilde = 4*lam**2            # E_unit / a0^2 per unit c^2
E_h_cm = mpf("219474.6313632")  # hartree in cm^-1 (comparison conversion)
two = q + 1/q
res = {}
for name, e in (("E_h", mpf(1)), ("E_mol=E_h/[2]^2", 1/two**2)):
    k = k_tilde*e
    w = sqrt(k/mu)*E_h_cm
    res[name] = dict(k_over_Eh_a0sq=mp.nstr(k, 10), omega_cm1=mp.nstr(w, 8),
                     ratio_to_measured=mp.nstr(w/mpf("4401.21"), 6))
kmeas = mu*(mpf("4401.21")/E_h_cm)**2
res["k_measured_Eh_a0sq"] = mp.nstr(kmeas, 8)
res["F2a_holds"] = all(abs(res[n]["ratio_to_measured"] and mpf(res[n]["ratio_to_measured"])-1) > 0 and (mpf(res[n]["ratio_to_measured"]) < 0.5 or mpf(res[n]["ratio_to_measured"]) > 2) for n in ("E_h", "E_mol=E_h/[2]^2"))
print(json.dumps(res, indent=1))
