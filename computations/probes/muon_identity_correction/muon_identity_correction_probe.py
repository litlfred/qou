#!/usr/bin/env python3
"""Muon identity: sizes of every DERIVED correction the corpus produces for
m_mu/m_e = Vol(4_1)/hbar_q^2, against the relative gap the pin split needs.

Scope (a) measurement. Nothing is fitted, selected or wired. mpmath only.
Model register: "muon" names the construction M(q) = Vol(4_1)/hbar_q^2; physics
enters only at the comparison with CODATA 2022 (the 'needed' row).

Derived inputs only (no free coefficient):
  * Kashaev asymptotic of 4_1 (Andersen-Hansen; Zagier / Garoufalidis-Zagier):
      <4_1>_N = 3^(-1/4) N^(3/2) exp(Vol N/2pi) * Phi(x),  x = hbar/sqrt(3), hbar = 2pi/N,
      Phi = 1 + 11/72 x + 697/10368 x^2 + 724351/11197440 x^3 + ...
    (coefficients as certified in docs/audits/2026-11-28-all-orders-kashaev-saddle-and-generic-knot-cuts.md).
  * hbar_q = 1 - 1/q versus log q (the two hbar's of K4b).
Output ratios are orientation only; no term is chosen because it matches.
"""
import sys
from pathlib import Path
from mpmath import mp, mpf, log, sqrt, clsin, pi, diff, nstr

with mp.workdps(50):
    # Same self-contained inputs as computations/probes/mass_error_decomposition (PR 12445).
    # Proton pin from the identity witness; CODATA 2022 m_mu/m_e appears only in the comparison row.
    q = mpf("1.1099785827513808075916690956107688798744991218736")
    hq = 1 - 1 / q
    vol = 2 * clsin(2, pi / 3)
    M0 = vol / hq**2
    ratio_codata = mpf("206.7682827")
    needed = ratio_codata / M0 - 1  # relative correction the muon identity would need at this q

    D = [mpf(1), mpf(11) / 72, mpf(697) / 10368, mpf(724351) / 11197440]


    def logK(h, order):
        x = h / sqrt(3)
        phi = sum(D[k] * x**k for k in range(order + 1))
        return vol / h + mpf(3) / 2 * log(2 * pi / h) - log(3) / 4 + log(phi)


    def deriv_reading(h, order):
        # -d/dhbar log<4_1>, the only readout the corpus shows has order Vol/hbar^2
        return -diff(lambda t: logK(t, order), h)


    rows = []
    rows.append(("needed (CODATA 2022 / M0 - 1)", needed))
    for order in (0, 1, 2, 3):
        rel = deriv_reading(hq, order) / M0 - 1
        rows.append((f"hbar-derivative reading, loop order {order}, minus leading", rel))
    rows.append(("(log q / hbar_q)^2 - 1  (two hbar's, K4b)", (log(q) / hq) ** 2 - 1))
    rows.append(("log-reading Vol/hbar_q relative to M0 (order mismatch)", (vol / hq) / M0 - 1))

    print(f"q0 (proton pin) = {nstr(q, 25)}")
    print(f"M0 = Vol/hbar_q^2 = {nstr(M0, 20)}   CODATA 2022 = {ratio_codata}")
    print(f"{'candidate':68s} {'relative size':>16s}  |size/needed|")
    for name, v in rows:
        print(f"{name:68s} {nstr(v, 8):>16s}  {nstr(abs(v / needed), 6)}")
    # one-loop term in closed form, as a derived (not fitted) number
    one = mpf(3) / 2 * hq / vol
    print(f"closed form (3/2) hbar_q / Vol = {nstr(one, 10)}  (first derived correction, sign +)")
