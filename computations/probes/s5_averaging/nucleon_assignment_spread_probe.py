"""Preregistered (written before the run). Scope (a). Selects nothing, wires nothing.

Engine = qbeta_delta_candidate_census_probe.nuc11_constructed / constructed_variants (the blocks' recipe:
B3=(s0(s1-h))^3, typed shifts uu->0, ud->-h/2, dd->-h, one Hopf link): 8 quark-generator assignments x 2 Hopf
orientations = 16 readings.  Quantity: net(Delta) = net(n) - net(p)-type epsilon of the delta element, at the proton q0.
Needed value: |eps| = Q_beta(CODATA 0.78233343 MeV)/E0 (tower-summed E0 = 4.54503176 MeV) = 0.17212 (flag-audit numbers).
P1  Report the full spread (min, max, distinct values) over the 16 readings; no reading is selected.
P2  Flag any quantity identical (to 30 digits) across all 16 readings (assignment-independent).
P3  Flag any reading within 1e-3 relative of 0.17212 (selection against the target if found; not a derivation).
P4  Report whether the spread exceeds the gap between the production readings (-0.1872 .. -0.2332).
Negative if: P1 spread is tiny and none of P2/P3 hold -> assignment does not matter / nothing found.
"""
import importlib.util, os, sys
from mpmath import mp, mpf, nstr
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, '..', '..'))
sys.path.insert(0, os.path.join(here, '..', '..', 'qbeta'))
sys.path.insert(0, os.path.join(here, '..', '..', '..', 'tools', 'qou-substrate', 'python'))
spec = importlib.util.spec_from_file_location("census", os.path.join(here, '..', '..', 'qbeta', 'qbeta_delta_candidate_census_probe.py'))
m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
from qou_substrate.precision import set_compute_dps
set_compute_dps()
need = mpf('0.78233343') / mpf('4.54503176')
rows = []
for label, d, nn in m.constructed_variants():
    rows.append((label, m.at_q0(d), m.at_q0(nn)))
    print(f"{label:28s} net(Delta)={nstr(rows[-1][1], 14):>18s}  net(n)={nstr(rows[-1][2], 14):>18s}")
ds = [r[1] for r in rows]; ns = [r[2] for r in rows]
print("needed |eps| =", nstr(need, 8))
print("net(Delta): min", nstr(min(ds), 12), "max", nstr(max(ds), 12), "distinct(30dps)", len({nstr(x, 30) for x in ds}))
print("net(n)    : min", nstr(min(ns), 12), "max", nstr(max(ns), 12), "distinct(30dps)", len({nstr(x, 30) for x in ns}))
print("P2 assignment-independent net(Delta):", len({nstr(x, 30) for x in ds}) == 1, " net(n):", len({nstr(x, 30) for x in ns}) == 1)
hits = [r[0] for r in rows if abs(abs(r[1]) - need)/need < mpf('1e-3')]
print("P3 readings within 1e-3 of needed:", hits or "none")
print("P4 production readings -0.1872 .. -0.2332; spread within/exceeds:", nstr(max(ds) - min(ds), 6))
