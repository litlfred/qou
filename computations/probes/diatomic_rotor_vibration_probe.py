#!/usr/bin/env python3
"""Diatomic rotor/vibration probe (issue 13793). Preregistration:
docs/audits/diatomic/2026-12-12-diatomic-preregistration.md.
Derived columns use only q0 (proton pin). Measured H2 constants (Huber-Herzberg,
recalled, unverified in session) appear only in comparison columns."""
import json, sys
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
from mpmath import mp, mpf, sinh, log
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # sets mp.dps from the precision module
q = mpf("1.1099785827513808075916690956107688798744991218736")
def br(n): return (q**n - q**-n)/(q - 1/q)
lam = log(q)
# measured comparison constants, cm^-1
B, D, we, wexe = mpf("60.853"), mpf("0.0471"), mpf("4401.21"), mpf("121.34")
EJ = lambda J: B*J*(J+1) - D*(J*(J+1))**2
rows, out = [], {}
for J in (2, 3, 4, 5):
    qr = br(J)*br(J+1)/(br(1)*br(2))
    cl = mpf(J*(J+1))/2
    ob = EJ(J)/EJ(1)
    rows.append(dict(J=J, q_rotor=mp.nstr(qr, 12), classical=mp.nstr(cl, 12), measured=mp.nstr(ob, 8),
                     q_vs_meas_pct=mp.nstr((qr/ob-1)*100, 5), classical_vs_meas_pct=mp.nstr((cl/ob-1)*100, 5)))
out["rotor_ratios_E_J_over_E_1"] = rows
# vibration: spacings of E_n = [n+1/2]_q (unit hbar omega=1 at n=0 spacing normalised)
Ev = lambda n: sinh((n+mpf(1)/2)*lam)/sinh(lam/2)
sp = [Ev(n+1)-Ev(n) for n in range(0, 6)]
out["q_ladder_spacings"] = [mp.nstr(s, 10) for s in sp]
out["q_ladder_spacing_increasing"] = all(sp[i+1] > sp[i] for i in range(5))
meas_sp = [we - 2*wexe*(n+1) for n in range(0, 6)]  # G(v+1)-G(v)
out["measured_spacings_cm1"] = [mp.nstr(s, 8) for s in meas_sp]
out["measured_spacing_decreasing"] = all(meas_sp[i+1] < meas_sp[i] for i in range(5))
out["free_data_needed"] = ["r_e (for B_e)", "k (for omega_e)"]
P1 = abs(br(3)/br(1) - 3) > 0 and rows[1]["q_rotor"] > rows[1]["classical"]
P2 = mpf(rows[1]["q_vs_meas_pct"]) > 4 and mpf(rows[1]["classical_vs_meas_pct"]) > 0
P3 = out["q_ladder_spacing_increasing"] and out["measured_spacing_decreasing"]
out["predictions"] = dict(P1=bool(P1), P2=bool(P2), P3=bool(P3))
out["q0"] = mp.nstr(q, 30)
print(json.dumps(out, indent=1, default=_J))
sys.exit(0)
